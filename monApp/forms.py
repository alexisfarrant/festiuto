from flask_wtf import FlaskForm
from wtforms import PasswordField, StringField, HiddenField, DateField
from wtforms.validators import DataRequired, EqualTo, Length
from werkzeug.security import check_password_hash
from .app import db
from .models import Connexion

class LoginForm(FlaskForm):
    Login = StringField('Identifiant', render_kw={"placeholder": "Identifiant"})
    Password = PasswordField('Mot de passe', render_kw={"placeholder": "Mot de passe"})
    next = HiddenField()

    def get_authenticated_user(self):
        unUser = db.session.get(Connexion, self.Login.data)
        if unUser is None:
            return None
        return unUser if check_password_hash(unUser.motDePasse, self.Password.data) else None

class RegisterForm(FlaskForm):
    Login = StringField('Identifiant', validators=[DataRequired(), Length(max=30)], render_kw={"placeholder": "Identifiant"})
    Password = PasswordField('Mot de passe', validators=[DataRequired()], render_kw={"placeholder": "Mot de passe"})
    ConfirmPassword = PasswordField(
        'Confirmer le mot de passe',
        validators=[DataRequired(), EqualTo('Password', message='Les mots de passe doivent correspondre.')],
        render_kw={"placeholder": "Confirmez le mot de passe"}
    )
    Prenom = StringField('Prénom', validators=[DataRequired(), Length(max=20)], render_kw={"placeholder": "Prénom"})
    Nom = StringField('Nom', validators=[DataRequired(), Length(max=20)], render_kw={"placeholder": "Nom"})
    DateNaissance = DateField('Date de naissance', validators=[DataRequired()])
    Adresse = StringField('Adresse', validators=[Length(max=50)], render_kw={"placeholder": "Adresse"})
    Tel = StringField('Téléphone (ex: +33612345678)', validators=[Length(max=13)], render_kw={"placeholder": "Numéro de téléphone"})