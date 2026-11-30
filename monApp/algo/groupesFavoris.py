from connexionPythonSQL import connexion;
from sqlalchemy import text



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
    
def get_favoris_bd(id_personne):
    bd = connexion.engine.connect()
    bd.execute(
        "SELECT idGroupe FROM GROUPEFAVORI WHERE idPersonne = %s",
        (id_personne)
    )
    idGroupesFavoris = [ligne[0] for ligne in bd.fetchall()]
    bd.close()
    return idGroupesFavoris