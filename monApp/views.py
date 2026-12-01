from .app import app, db
from .models import Connexion
from .forms import LoginForm, RegisterForm
from flask import render_template, redirect, url_for, request
from flask_login import login_user, logout_user, login_required, current_user
from werkzeug.security import generate_password_hash
from sqlalchemy import text

@app.route('/')
def index() :
    return render_template("index.html")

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
    unUser = None
    if not unForm.is_submitted():
        unForm.next.data = request.args.get('next')
    elif unForm.validate_on_submit():
        unUser = unForm.get_authenticated_user()
        if unUser:
            login_user(unUser)
            next_page = unForm.next.data or url_for("index")
            return redirect(next_page)
    return render_template("login.html", form=unForm)

@app.route("/logout/")
def logout():
    logout_user()
    return redirect(url_for("index"))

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



if __name__== "__main__" :
    app.run()