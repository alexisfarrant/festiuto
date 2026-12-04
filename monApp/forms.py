from flask_wtf import FlaskForm
from wtforms import PasswordField, StringField, HiddenField, DateField, IntegerField, SubmitField, SelectField, DateTimeLocalField
from wtforms.validators import DataRequired, EqualTo, Length, NumberRange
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
    Tel = StringField('Téléphone (ex: +33612345678)', validators=[Length(max=13)], render_kw={"placeholder": "+33123456789"})

class VilleForm(FlaskForm):
    NomVille = StringField('Nom de la ville', validators=[DataRequired(), Length(max=50)], render_kw={"placeholder": "Orléans"})
    CodePostal = IntegerField('Code postal', validators=[DataRequired(), NumberRange(min=1000, max=99999)], render_kw={"placeholder": "45000"})
    Submit = SubmitField('Ajouter la ville')

class FestivalForm(FlaskForm):
    DateFest = DateField('Date de début', validators=[DataRequired()])
    Duree = IntegerField('Durée (en jours)', validators=[DataRequired(), NumberRange(min=1)], render_kw={"placeholder": "3"})
    IdVille = SelectField('Ville', coerce=int, validators=[DataRequired()])
    Submit = SubmitField("Créer l'édition")

class JourneeForm(FlaskForm):
    IdFest = SelectField('Édition du festival', coerce=int, validators=[DataRequired()])
    Debut = DateTimeLocalField('Début de la journée', format='%Y-%m-%dT%H:%M', validators=[DataRequired()])
    Fin = DateTimeLocalField('Fin de la journée', format='%Y-%m-%dT%H:%M', validators=[DataRequired()])
    Submit = SubmitField('Ajouter la journée')

class LieuForm(FlaskForm):
    IdVille = SelectField('Ville', coerce=int, validators=[DataRequired()])
    Adresse = StringField('Adresse', validators=[DataRequired(), Length(max=40)], render_kw={"placeholder": "3 rue de Vendôme"})
    Capacite = IntegerField('Capacité', validators=[DataRequired(), NumberRange(min=1)], render_kw={"placeholder": "500"})
    Submit = SubmitField('Ajouter le lieu')

class SupprimerForm(FlaskForm):
    TypeObjet = HiddenField(validators=[DataRequired()])
    IdObjet = HiddenField(validators=[DataRequired()])
    Submit = SubmitField('Supprimer')

class RoleForm(FlaskForm):
    Identifiant = HiddenField(validators=[DataRequired()])
    Type = SelectField(choices=[("client", "Client"), ("admin", "Admin")])
    Submit = SubmitField("Modifier")

class SupprUtilisateurForm(FlaskForm):
    Identifiant = HiddenField(validators=[DataRequired()])
    Submit = SubmitField("Supprimer")

class ReservationForm(FlaskForm):
    pass
