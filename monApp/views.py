from .app import app, db
from .models import Connexion
from sqlalchemy.exc import IntegrityError, DBAPIError
from .forms import LoginForm, RegisterForm, VilleForm, FestivalForm, JourneeForm, LieuForm, SupprimerForm, RoleForm, SupprUtilisateurForm, ReservationForm
from flask import render_template, redirect, url_for, request, abort, flash, jsonify
from flask_login import login_user, logout_user, login_required, current_user
from werkzeug.security import generate_password_hash
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError
from .supression import supprimer_festival
import uuid
from sqlalchemy.exc import IntegrityError, DBAPIError
from .algo.groupesFavoris import *

@app.route('/')
def index():
    edition = db.session.execute(text("""
                                    SELECT idFest, dateFest, duree, DATE_ADD(dateFest, INTERVAL (duree - 1) DAY) AS dateFin, nomVille, codePostal
                                    FROM FESTIVAL 
                                    NATURAL JOIN VILLE 
                                    WHERE dateFest >= CURDATE()
                                    ORDER BY dateFest ASC
                                    LIMIT 1
                                    """
    )).mappings().first()
    nb_groupes = 0
    if edition:
        nb_groupes = db.session.execute(text("""
                                            SELECT COUNT(DISTINCT p.idGroupe)
                                            FROM PARTICIPE p
                                            NATURAL JOIN SEDEROULE
                                            NATURAL JOIN ESTPROGRAMMEE
                                            WHERE idFest = :id_fest
                                            """
        ), {"id_fest": edition["idFest"]}).scalar()
    
    billets=None
    if edition:
        billets = db.session.execute(text("""
                SELECT tb.idTypeBillet,
                tb.nomType,
                MIN(b.prixBillet) AS prixMin,
                COUNT(CASE WHEN b.numBillet IS NOT NULL AND r.numBillet IS NULL THEN 1 END) AS nbDispo
                FROM TYPEBILLET tb
                LEFT JOIN BILLET b ON tb.idTypeBillet = b.idTypeBillet
                LEFT JOIN RESERVATION r ON b.numBillet = r.numBillet
                GROUP BY tb.idTypeBillet, tb.nomType
                ORDER BY prixMin ASC
            """)
        ).mappings().all()
    
    return render_template("index.html", edition=edition, nb_groupes=nb_groupes, billets=billets)

@app.route("/register/", methods=("GET", "POST"))
def register():
    unForm = RegisterForm()
    erreur = None

    if unForm.validate_on_submit():
        if db.session.get(Connexion, unForm.Login.data):
            erreur = "Cet identifiant est déjà utilisé."
        else:
            passwd = generate_password_hash(unForm.Password.data)
            unUser = Connexion(identifiant=unForm.Login.data,motDePasse=passwd,typeUtilisateur="client"
            )
            db.session.add(unUser)
            res = db.session.execute(
                text("""INSERT INTO PERSONNE (prenomPersonne, nomPersonne, dDN, adressePersonne, tel)VALUES (:prenom, :nom, :ddn, :adresse, :tel)"""),
                {
                    "prenom": unForm.Prenom.data.strip().title(),
                    "nom": unForm.Nom.data.strip().upper(),
                    "ddn": unForm.DateNaissance.data,
                    "adresse": unForm.Adresse.data.strip(),
                    "tel": unForm.Tel.data.strip(),
                }
            )
            id_personne = res.lastrowid
            db.session.execute(text("INSERT INTO CLIENT (idPersonne) VALUES (:id_p)"),
                {"id_p": id_personne}
            )
            db.session.execute(text("""INSERT INTO COMPTEAPPARTIENT (identifiantConnexion, identifiantPersonne)VALUES (:login, :id_p)"""),
                {"login": unForm.Login.data, "id_p": id_personne}
            )

            db.session.commit()
            login_user(unUser)
            return redirect(url_for("index"))

    return render_template("register.html", form=unForm, erreur=erreur)

@app.route("/login/", methods=("GET", "POST"))
def login():
    unForm = LoginForm()
    erreur = None
    unUser = None
    if not unForm.is_submitted():
        unForm.next.data = request.args.get('next')
    elif unForm.validate_on_submit():
        unUser = unForm.get_authenticated_user()
        if unUser:
            login_user(unUser)
            next_page = unForm.next.data or url_for("index")
            return redirect(next_page)
        else:
            erreur = "Identifiant ou mot de passe incorrect."

    return render_template("login.html", form=unForm, erreur=erreur)

@app.route("/logout/")
def logout():
    logout_user()
    return redirect(url_for("index"))

@app.route("/favoris/ajouter/<int:id_groupe>", methods=["POST"])
def ajouter_favori(id_groupe):
    
    if not current_user.is_authenticated:
        return jsonify({"ok": False}), 401
    ajouteGroupeFavori(current_user.identifiant, id_groupe)
    return jsonify({"ok": True})

@app.route("/favoris/retirer/<int:id_groupe>", methods=["POST"])
def retirer_favori(id_groupe):
    if not current_user.is_authenticated:
        return jsonify({"ok": False}), 401
    supprimeGroupeFavori(current_user.identifiant, id_groupe)
    return jsonify({"ok": True})

@app.route("/groupes/")
def groupes():
    liste = getAllGroupes()
    favoris = []
    if current_user.is_authenticated:
        favoris = getFavorisBd(current_user.identifiant)
    return render_template("groupes.html", groupes=liste, favoris=favoris)
@app.route("/billetterie/")
def billetterie():
    q = request.args.get("q", "").strip()
    resultat = db.session.execute(text("""
        SELECT e.idEvent, e.nomE, e.estGratuit, j.debut, EXISTS (SELECT 1 FROM CONCERT c WHERE c.idEvent = e.idEvent) AS estConcert,
            (SELECT GROUP_CONCAT(nomGroupe SEPARATOR ', ')
                FROM GROUPE
                WHERE idGroupe IN (SELECT idGroupe FROM PARTICIPE WHERE idEvent = e.idEvent)) AS groupes
        FROM EVENEMENT e
        JOIN SEDEROULE s ON s.idEvent = e.idEvent
        JOIN JOURNEE j ON j.idJournee = s.idJournee
        WHERE e.nomE LIKE :q
        ORDER BY j.debut, e.heureE
    """), {"q": f"%{q}%"})
    evenements = []
    for (idEvent, nomE, estGratuit, debut, estConcert ,groupes) in resultat:
        evenements.append({"idEvent": idEvent, "nomE": nomE,
                        "estGratuit": estGratuit, "debut": debut, "estConcert":estConcert,
                        "groupes": groupes})
    print(len(evenements))
    return render_template("billetterie.html", title="Billetterie - Fest'IUT'O", q=q, evenements=evenements)


@app.route('/programmation/')
def programmation():
    offset = request.args.get("offset", default=0, type=int)
    if offset < 0:
        offset = 0

    edition = db.session.execute(text("""
        SELECT idFest, dateFest, duree, DATE_ADD(dateFest, INTERVAL (duree - 1) DAY) AS dateFin, nomVille, codePostal
        FROM FESTIVAL
        NATURAL JOIN VILLE
        WHERE dateFest >= CURDATE()
        ORDER BY dateFest ASC
        LIMIT 1
    """)).mappings().first()

    nb_groupes = 0
    jours_3 = []
    evenements = []
    has_prev = offset > 0
    has_next = False

    if edition:
        nb_groupes = db.session.execute(text("""
            SELECT COUNT(DISTINCT p.idGroupe)
            FROM PARTICIPE p
            NATURAL JOIN SEDEROULE
            NATURAL JOIN ESTPROGRAMMEE
            WHERE idFest = :id_fest
        """), {"id_fest": edition["idFest"]}).scalar()

        # Récupère 3 journées à partir de l'offset (+1 pour savoir s'il y a une suite)
        jours_rows = db.session.execute(text("""
            SELECT j.idJournee, j.debut, j.fin
            FROM JOURNEE j
            JOIN ESTPROGRAMMEE ep ON j.idJournee = ep.idJournee
            WHERE ep.idFest = :id_fest
            ORDER BY j.debut ASC
            LIMIT :limite OFFSET :offset
        """), {
            "id_fest": edition["idFest"],
            "limite": 4,
            "offset": offset * 3
        }).mappings().all()

        has_next = len(jours_rows) > 3
        jours_3 = jours_rows[:3]

        if jours_3:
            ids_jours = [j["idJournee"] for j in jours_3]
            placeholders = ", ".join(f":j{i}" for i in range(len(ids_jours)))
            params = {f"j{i}": jid for i, jid in enumerate(ids_jours)}

            evenements = db.session.execute(text(f"""
                SELECT
                    sd.idJournee,
                    e.idEvent,
                    e.nomE,
                    g.nomGroupe,
                    TIME_FORMAT(e.heureE, '%H:%i') AS heure_debut,
                    TIME_FORMAT(e.duree, '%H:%i:%s') AS duree_str,
                    TIME_FORMAT(ADDTIME(e.heureE, e.duree), '%H:%i') AS heure_fin
                FROM SEDEROULE sd
                JOIN EVENEMENT e ON sd.idEvent = e.idEvent
                LEFT JOIN PARTICIPE p ON e.idEvent = p.idEvent
                LEFT JOIN GROUPE g ON p.idGroupe = g.idGroupe
                WHERE sd.idJournee IN ({placeholders})
                ORDER BY sd.idJournee ASC, e.heureE ASC
            """), params).mappings().all()

    return render_template(
        "programmation.html",
        edition=edition,
        nb_groupes=nb_groupes,
        jours=jours_3,
        evenements=evenements,
        offset=offset,
        has_prev=has_prev,
        has_next=has_next
    )


@app.route("/admin-festival", methods=["GET", "POST"])
@login_required
def admin_festival():
    if current_user.typeUtilisateur != "admin":
        abort(403)

    form_ville = VilleForm(prefix="ville")
    form_fest = FestivalForm(prefix="fest")
    form_journee = JourneeForm(prefix="journee")
    form_lieu = LieuForm(prefix="lieu")
    form_suppr = SupprimerForm(prefix="suppr")

    villes = db.session.execute(
        text("SELECT idVille, nomVille, codePostal FROM VILLE ORDER BY nomVille")
    ).mappings().all()
    choix_villes = [(v["idVille"], f"{v['nomVille']} ({v['codePostal']})") for v in villes]
    form_fest.IdVille.choices = choix_villes
    form_lieu.IdVille.choices = choix_villes

    festivals = db.session.execute(
        text("""
            SELECT f.idFest, f.dateFest, f.duree, v.nomVille
            FROM FESTIVAL f
            NATURAL JOIN VILLE v
            ORDER BY f.dateFest DESC
        """)
    ).mappings().all()
    form_journee.IdFest.choices = [
        (f["idFest"], f"{f['nomVille']} - {f['dateFest'].strftime('%d/%m/%Y')} ({f['duree']}j)")
        for f in festivals
    ]

    journees = db.session.execute(
        text("""
            SELECT j.idJournee, j.debut, j.fin, f.dateFest, v.nomVille
            FROM JOURNEE j
            NATURAL JOIN ESTPROGRAMMEE ep
            NATURAL JOIN FESTIVAL f
            NATURAL JOIN VILLE v
            ORDER BY j.debut DESC
        """)
    ).mappings().all()

    lieux = db.session.execute(
        text("""
            SELECT l.idLieu, l.adresse, l.capacite, v.nomVille
            FROM LIEUX l
            NATURAL JOIN VILLE v
            ORDER BY v.nomVille, l.adresse
        """)
    ).mappings().all()

    if form_ville.Submit.data and form_ville.validate_on_submit():
        try:
            db.session.execute(
                text("INSERT INTO VILLE (nomVille, codePostal) VALUES (:nom, :departement)"),
                {"nom": form_ville.NomVille.data.strip(), "departement": form_ville.CodePostal.data}
            )
            db.session.commit()
            flash("Ville ajoutée avec succès", "success")
        except IntegrityError:
            db.session.rollback()
            flash("La ville existe déjà", "warning")

        return redirect(url_for("admin_festival"))

    if form_fest.Submit.data and form_fest.validate_on_submit():
        try:
            db.session.execute(
                text("INSERT INTO FESTIVAL (dateFest, duree, idVille) VALUES (:date_f, :duree, :id_v)"),
                {"date_f": form_fest.DateFest.data, "duree": form_fest.Duree.data,"id_v": form_fest.IdVille.data}
            )
            db.session.commit()
            flash("Édition du festival créée", "success")
        except IntegrityError:
            db.session.rollback()
            flash("L'édition existe déjà", "warning")
        
        return redirect(url_for("admin_festival"))

    if form_journee.Submit.data and form_journee.validate_on_submit():
        if form_journee.Debut.data >= form_journee.Fin.data:
            flash("La date de fin doit être après la date de début", "danger")
        else:
            existe = db.session.execute(
                text("""
                    SELECT 1
                    FROM JOURNEE j
                    NATURAL JOIN ESTPROGRAMMEE e
                    WHERE e.idFest = :id_f
                      AND j.debut < :fin
                      AND j.fin > :debut
                """),
                {"id_f": form_journee.IdFest.data, "debut": form_journee.Debut.data, "fin": form_journee.Fin.data}
            ).first()

            if existe:
                flash("Une journée existe déjà ou chevauche ce créneau pour cette édition", "warning")
            else:
                res = db.session.execute(
                    text("INSERT INTO JOURNEE (debut, fin) VALUES (:debut, :fin)"),
                    {"debut": form_journee.Debut.data, "fin": form_journee.Fin.data}
                )
                db.session.execute(
                    text("INSERT INTO ESTPROGRAMMEE (idJournee, idFest) VALUES (:id_j, :id_f)"),
                    {"id_j": res.lastrowid, "id_f": form_journee.IdFest.data}
                )
                db.session.commit()
                flash("Journée ajoutée.", "success")
                return redirect(url_for("admin_festival"))

    if form_lieu.Submit.data and form_lieu.validate_on_submit():
        try:
            db.session.execute(
                text("INSERT INTO LIEUX (idVille, adresse, capacite) VALUES (:id_v, :adresse, :capacite)"),
                {
                    "id_v": form_lieu.IdVille.data,
                    "adresse": form_lieu.Adresse.data.strip(),
                    "capacite": form_lieu.Capacite.data
                }
            )
            db.session.commit()
            flash("Lieu ajouté avec succès", "success")
        except IntegrityError:
            db.session.rollback()
            flash("Le lieu existe déjà", "warning")
        return redirect(url_for("admin_festival"))

    if form_suppr.Submit.data and form_suppr.validate_on_submit():
        type_obj = form_suppr.TypeObjet.data
        id_obj = int(form_suppr.IdObjet.data)

        try:
            if type_obj == "ville":
                db.session.execute(text("DELETE FROM VILLE WHERE idVille = :id"), {"id": id_obj})
                db.session.commit()
                flash("Ville supprimée", "success")

            elif type_obj == "lieu":
                db.session.execute(text("DELETE FROM LIEUX WHERE idLieu = :id"), {"id": id_obj})
                db.session.commit()
                flash("Lieu supprimé", "success")

            elif type_obj == "journee":
                db.session.execute(text("DELETE FROM ESTPROGRAMMEE WHERE idJournee = :id"), {"id": id_obj})
                db.session.execute(text("DELETE FROM JOURNEE WHERE idJournee = :id"), {"id": id_obj})
                db.session.commit()
                flash("Journée supprimée.", "success")

            elif type_obj == "festival":
                supprimer_festival(id_obj)
                db.session.commit()
                flash("L'édition du festival à été supprimée", "success")

        except IntegrityError:
            db.session.rollback()
            flash("Impossible de supprimer l'élément", "danger")

        return redirect(url_for("admin_festival"))

    return render_template("adminFestival.html",form_ville=form_ville,form_fest=form_fest,form_journee=form_journee,form_lieu=form_lieu, form_suppr=form_suppr, villes=villes, festivals=festivals, journees=journees, lieux=lieux)

@app.route("/admin-utilisateur", methods=["GET", "POST"])
@login_required
def admin_utilisateur():
    if current_user.typeUtilisateur != "admin":
        abort(403)

    form_role = RoleForm(prefix="role")
    form_suppr = SupprUtilisateurForm(prefix="suppr")

    if form_role.Submit.data and form_role.validate_on_submit():
        identifiant = form_role.Identifiant.data
        
        if (identifiant == current_user.identifiant):
            flash("Vous ne pouvez pas modifier votre rôle", "danger")
            return redirect(url_for("admin_utilisateur"))
        
        
        db.session.execute(text("UPDATE CONNEXION SET typeUtilisateur = :t WHERE identifiant = :i"), {"t": form_role.Type.data, "i": identifiant})
        db.session.commit()
        flash("Rôle modifié", "success")
        return redirect(url_for("admin_utilisateur"))

    if form_suppr.Submit.data and form_suppr.validate_on_submit():
        identifiant = form_suppr.Identifiant.data

        if (identifiant == current_user.identifiant):
            flash("Vous ne pouvez pas vous supprimer vous même", "danger")
            return redirect(url_for("admin_utilisateur"))

        try:
            id_personne = db.session.execute(text("SELECT identifiantPersonne FROM COMPTEAPPARTIENT WHERE identifiantConnexion = :i"),{"i": identifiant}).scalar()

            db.session.execute(text("DELETE FROM CONNEXION WHERE identifiant = :i"), {"i": identifiant})

            if id_personne:
                db.session.execute(text("DELETE FROM PERSONNE WHERE idPersonne = :p"), {"p": id_personne})


            db.session.commit()
            flash("Utilisateur supprimé", "success")
        except IntegrityError:
            db.session.rollback()
            flash("Impossible de supprimer", "danger")
        return redirect(url_for("admin_utilisateur"))

    utilisateurs = db.session.execute(text("""
        SELECT identifiant, typeUtilisateur, prenomPersonne, nomPersonne
        FROM CONNEXION c
        JOIN COMPTEAPPARTIENT ca ON ca.identifiantConnexion = c.identifiant
        JOIN PERSONNE p ON p.idPersonne = ca.identifiantPersonne
    """)).mappings().all()

    return render_template("adminUtilisateur.html",utilisateurs=utilisateurs,form_role=form_role,form_suppr=form_suppr)

#test

def get_id_client():
    if not current_user.is_authenticated: #on vérifie que le client est connecté 
        return None
    return db.session.execute(text("""
        SELECT cl.idPersonne
        FROM COMPTEAPPARTIENT ca
        JOIN CLIENT cl ON cl.idPersonne = ca.identifiantPersonne
        WHERE ca.identifiantConnexion = :l
    """), {"l": current_user.identifiant}).scalar()


def creer_billet(id_client, nom_type, prix):
    """sert à créer un billet

    Args:
        id_client (int): identifiant du client (unique)
        nom_type (str): le nom du client
        prix (float): le prix du client

    Returns:
        _type_: _description_
    """    
    id_type = db.session.execute(
        text("SELECT idTypeBillet FROM TYPEBILLET WHERE nomType = :n"), {"n": nom_type}
    ).scalar()
    res = db.session.execute(
        text("INSERT INTO BILLET (prixBillet, idTypeBillet, UUID) VALUES (:p, :t, :u)"),
        {"p": prix, "t": id_type, "u": str(uuid.uuid4())}
    )
    num_billet = res.lastrowid
    db.session.execute(
        text("INSERT INTO RESERVATION (numBillet, idPersonne) VALUES (:b, :c)"),
        {"b": num_billet, "c": id_client}
    )
    return num_billet


@app.route("/billetterie/evenement/<int:id_event>/", methods=["GET", "POST"])
def reservation(id_event):
    evenement = db.session.execute(text("""
        SELECT e.idEvent, e.nomE, e.estGratuit, e.nbPersonneMax, l.capacite, l.adresse,
               TIME_FORMAT(e.heureE, '%H:%i') AS heure,
               TIME_FORMAT(ADDTIME(e.heureE, e.duree), '%H:%i') AS heureFin,
               EXISTS (SELECT 1 FROM CONCERT c WHERE c.idEvent = e.idEvent) AS estConcert
        FROM EVENEMENT e
        JOIN LIEUX l ON l.idLieu = e.idLieu
        WHERE e.idEvent = :id
    """), {"id": id_event}).mappings().first()
    if evenement is None:
        abort(404)

    journees = db.session.execute(text("""
        SELECT j.idJournee, j.debut, ep.idFest
        FROM SEDEROULE s
        JOIN JOURNEE j ON j.idJournee = s.idJournee
        JOIN ESTPROGRAMMEE ep ON ep.idJournee = j.idJournee
        WHERE s.idEvent = :id
        ORDER BY j.debut
    """), {"id": id_event}).mappings().all()

    groupes = ", ".join(r[0] for r in db.session.execute(text(
        "SELECT nomGroupe FROM GROUPE NATURAL JOIN PARTICIPE WHERE idEvent = :id"
    ), {"id": id_event}))

    prix = {r[0]: r[1] for r in db.session.execute(
        text("SELECT nomType, defautPrix FROM TYPEBILLET"))}

    # gratuit + jauge inférieure à la capacité du lieu => pré-inscription
    preinscription_requise = bool(evenement["estGratuit"]) and evenement["nbPersonneMax"] < evenement["capacite"]

    if evenement["estGratuit"]:
        pris = db.session.execute(text("SELECT COUNT(*) FROM PREINSCRIPTION WHERE idEvent = :id"), {"id": id_event}).scalar()
    else:
        pris = db.session.execute(text("SELECT COUNT(*) FROM ACCES_EVENT WHERE idEvent = :id"), {"id": id_event}).scalar()
    places_restantes = evenement["nbPersonneMax"] - pris

    id_client = get_id_client()
    deja_preinscrit = False
    if id_client is not None:
        deja_preinscrit = db.session.execute(
            text("SELECT 1 FROM PREINSCRIPTION WHERE idEvent = :e AND idPersonne = :p"),
            {"e": id_event, "p": id_client}).first() is not None

    form = ReservationForm()
    if form.validate_on_submit():
        if not current_user.is_authenticated:
            return redirect(url_for("login", next=request.path))
        if id_client is None:
            flash("Seuls les comptes clients peuvent réserver.", "danger")
            return redirect(url_for("reservation", id_event=id_event))

        choix = request.form.get("choix", "")
        try:
            if choix == "preinscription" and preinscription_requise:
                if deja_preinscrit:
                    flash("Vous êtes déjà pré-inscrit.", "warning")
                    return redirect(url_for("reservation", id_event=id_event))
                db.session.execute(
                    text("INSERT INTO PREINSCRIPTION (idEvent, idPersonne) VALUES (:e, :p)"),
                    {"e": id_event, "p": id_client})
                message = "Pré-inscription enregistrée."

            elif choix == "evenement" and not evenement["estGratuit"]:
                if places_restantes <= 0:
                    flash("Cet événement est complet.", "danger")
                    return redirect(url_for("reservation", id_event=id_event))
                num = creer_billet(id_client, "evenement", prix["evenement"])
                db.session.execute(
                    text("INSERT INTO ACCES_EVENT (idEvent, numBillet) VALUES (:e, :b)"),
                    {"e": id_event, "b": num})
                message = "Billet événement réservé."

            elif choix.startswith("journee-"):
                reste = choix.split("-")[1]
                if not reste.isdigit() or int(reste) not in [j["idJournee"] for j in journees]:
                    abort(400)
                num = creer_billet(id_client, "journee", prix["journee"])
                db.session.execute(
                    text("INSERT INTO ACCES_JOUR (idJournee, numBillet) VALUES (:j, :b)"),
                    {"j": int(reste), "b": num})
                message = "Billet journée réservé."

            elif choix == "festival":
                num = creer_billet(id_client, "festival", prix["festival"])
                db.session.execute(
                    text("INSERT INTO ACCES_FEST (idFest, numBillet) VALUES (:f, :b)"),
                    {"f": journees[0]["idFest"], "b": num})
                message = "Pass festival réservé."

            else:
                abort(400)

            db.session.commit()
            flash(message, "success")
        except DBAPIError as erreur:
            db.session.rollback()
            flash("Réservation impossible : " + str(erreur.orig.args[-1]), "danger")
        return redirect(url_for("reservation", id_event=id_event))

    return render_template("reservation.html", evenement=evenement, journees=journees,
                           groupes=groupes, prix=prix, preinscription_requise=preinscription_requise,
                           places_restantes=places_restantes, deja_preinscrit=deja_preinscrit,
                           id_client=id_client, form=form)
