from flask_wtf import FlaskForm
from wtforms import PasswordField, StringField, HiddenField, DateField
from wtforms.validators import DataRequired, EqualTo, Length
from werkzeug.security import check_password_hash
from .app import db
from .models import Connexion

class LoginForm(FlaskForm):
    Login = StringField('Identifiant')
    Password = PasswordField('Mot de passe')
    next = HiddenField()

    def get_authenticated_user(self):
        unUser = db.session.get(Connexion, self.Login.data)
        if unUser is None:
            return None
        return unUser if check_password_hash(unUser.motDePasse, self.Password.data) else None

class RegisterForm(FlaskForm):
    Login = StringField('Identifiant', validators=[DataRequired(), Length(max=30)])
    Password = PasswordField('Mot de passe', validators=[DataRequired()])
    ConfirmPassword = PasswordField(
        'Confirmer le mot de passe',
        validators=[DataRequired(), EqualTo('Password', message='Les mots de passe doivent correspondre.')]
    )
    Prenom = StringField('Prénom', validators=[DataRequired(), Length(max=20)])
    Nom = StringField('Nom', validators=[DataRequired(), Length(max=20)])
    DateNaissance = DateField('Date de naissance', validators=[DataRequired()])
    Adresse = StringField('Adresse', validators=[Length(max=50)])
    Tel = StringField('Téléphone (ex: +33612345678)', validators=[Length(max=13)])