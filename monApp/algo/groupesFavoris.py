from sqlalchemy import text
from .connexionPythonSQL import connexion

def ajouteGroupeFavori(idPersonne: int, idGroupe: int):
    bd = connexion.engine.connect()
    bd.execute(text("INSERT IGNORE INTO GROUPEFAVORI (idPersonne, idGroupe) VALUES (%s, %s)",
            (idPersonne, idGroupe)
            ))
    bd.commit()
    connexion.close()


def supprimeGroupeFavori(idPersonne: int, idGroupe:int):
    bd = connexion.engine.connect()
    bd.execute(text("DELETE FROM GROUPEFAVORI where idPersonne=%s and idGroupe=%s"),
        (idPersonne,idGroupe)
        )
    bd.commit()
    connexion.close()
    
def getFavorisBd(idPersonne: int):
    bd = connexion.engine.connect()
    resultat = bd.execute(
        text("SELECT idGroupe FROM GROUPEFAVORI WHERE idPersonne = :idPersonne"),
        {"idPersonne": idPersonne}
    )
    idGroupesFavoris = [ligne[0] for ligne in resultat.fetchall()]
    bd.close()
    return idGroupesFavoris

def getAllGroupes():
    bd = connexion.engine.connect()
    resultat = bd.execute(
        text("SELECT idGroupe FROM GROUPE")
    )
    idGroupesFavoris = [ligne[0] for ligne in resultat.fetchall()]
    bd.close()
    return idGroupesFavoris