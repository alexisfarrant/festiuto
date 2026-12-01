from sqlalchemy import text
from ..app import db
from .connexionPythonSQL import connexion

def ajouteGroupeFavori(idPersonne: int, idGroupe: int):
    resultat = db.session.execute(text("SELECT identifiantPersonne FROM COMPTEAPPARTIENT WHERE identifiantConnexion=:idPersonne"), {"idPersonne": idPersonne})
    ligne = resultat.fetchone()
    if ligne is None:
        return
    db.session.execute(
        text("INSERT IGNORE INTO GROUPEFAVORI (idPersonne, idGroupe) VALUES (:idPersonne, :idGroupe)"),
        {"idPersonne": ligne[0], "idGroupe": idGroupe}
    )
    db.session.commit()
    connexion.close()


def supprimeGroupeFavori(idPersonne: int, idGroupe:int):
    resultat = db.session.execute(text("SELECT identifiantPersonne FROM COMPTEAPPARTIENT WHERE identifiantConnexion=:idPersonne"), {"idPersonne": idPersonne})
    ligne = resultat.fetchone()
    if ligne is None:
        return
    db.session.execute(text("DELETE FROM GROUPEFAVORI where idPersonne=:idPersonne and idGroupe=:idGroupe"),
        {"idPersonne":ligne[0],"idGroupe":idGroupe}
        )
    db.session.commit()
    connexion.close()
    
def getFavorisBd(idPersonne: int):
    resultat = db.session.execute(text("SELECT identifiantPersonne FROM COMPTEAPPARTIENT WHERE identifiantConnexion=:idPersonne"), {"idPersonne": idPersonne})
    ligne = resultat.fetchone()
    if ligne is None:
        return

    resultat = db.session.execute(
        text("SELECT idGroupe FROM GROUPEFAVORI WHERE idPersonne = :idPersonne"),
        {"idPersonne": ligne[0]}
    )
    idGroupesFavoris = [ligne[0] for ligne in resultat.fetchall()]
    db.session.close()
    return idGroupesFavoris

def getAllGroupes():
    listeGroupes= []
    resultat = db.session.execute(
        text("SELECT idGroupe, descriptionGroupe, nomGroupe, urlPhoto FROM GROUPE")
    )
    listeGroupes = [{"id":ligne[0], "description":ligne[1], "nom":ligne[2], "photo":ligne[3]} for ligne in resultat.fetchall()]
    db.session.close()
    return listeGroupes