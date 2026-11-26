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

    types_billets = db.session.execute(text("""
        SELECT idTypeBillet, nomType, prix
        FROM TYPEBILLET
        ORDER BY idTypeBillet
    """)).mappings().all()

    journees = db.session.execute(text("""
        SELECT idJournee, debut, fin
        FROM JOURNEE
        ORDER BY debut
    """)).mappings().all()

    if q:
        evenements_gratuits = db.session.execute(text("""
            SELECT idEvent, nomEvent, nbPersonneMax
            FROM EVENEMENT
            WHERE estGratuit = true AND LOWER(nomEvent) LIKE :q
            ORDER BY nomEvent
        """), {"q": f"%{q.lower()}%"}).mappings().all()
    else:
        evenements_gratuits = db.session.execute(text("""
            SELECT idEvent, nomEvent, nbPersonneMax
            FROM EVENEMENT
            WHERE estGratuit = true
            ORDER BY nomEvent
        """)).mappings().all()

    return render_template("billetterieAccueil.html", title="Billetterie - Fest'IUT'O", q=q, types_billets=types_billets, journees=journees, evenements_gratuits=evenements_gratuits, utilisateur=current_user,
    )

if __name__== "__main__" :
    app.run()