from flask_login import UserMixin
from .app import db, login_manager

class Connexion(db.Model, UserMixin):
    __tablename__ = 'CONNEXION'

    identifiant = db.Column(db.String(30), primary_key=True)
    motDePasse = db.Column(db.String(255))
    typeUtilisateur = db.Column(db.String(10))

    def get_id(self):
        return self.identifiant

@login_manager.user_loader
def load_user(identifiant):
    return db.session.get(Connexion, identifiant)