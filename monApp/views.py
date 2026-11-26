from .app import app, db
from .models import Connexion
from .forms import LoginForm, RegisterForm
from flask import render_template, redirect, url_for, request, abort
from flask_login import login_user, logout_user, login_required, current_user
from werkzeug.security import generate_password_hash
from sqlalchemy import text

@app.route('/')
def index() :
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

@app.route("/admin")
@login_required
def admin():
    if current_user.typeUtilisateur != "admin":
        abort(403)
    return render_template("admin.html")

if __name__== "__main__" :
    app.run()