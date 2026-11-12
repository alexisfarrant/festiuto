from models import *

import sqlalchemy  
from sqlalchemy import create_engine
from sqlalchemy import text

import getpass


def groupeParGenre(connexion, genre):
    """
    retourne la liste des groupes d'un genre donné
    """
    groupes = []
    
    # Requête propre avec jointures explicites et paramètre nommé :genre
    query = text("""
        SELECT DISTINCT g.idGroupe, g.descriptionGroupe, g.nomGroupe, g.urlPhoto
        FROM GROUPE g
        JOIN PARTICIPE p ON g.idGroupe = p.idGroupe
        JOIN APPARTIENT a ON p.idEvent = a.idConcert
        JOIN GENRE ge ON a.idGenre = ge.idGenre
        WHERE ge.nomGenre = :genre
    """)
    
    # On passe le dictionnaire dont la clé 'genre' correspond exactement au :genre de la requête
    result = connexion.execute(query, {"genre": genre})
    
    for row in result:
        groupes.append(Groupe(
            idGroupe=row.idGroupe,
            descriptionGroupe=row.descriptionGroupe,
            nomGroupe=row.nomGroupe,
            urlPhoto=row.urlPhoto
        ))
        
    return groupes

def listGenre(connexion):
    genres=[]
    result = connexion.execute(text("select idGenre, nomGenre from GENRE"))
    for(id,nom) in result:
        genres.append(Genre(idGenre=id,nomGenre=nom))
    return genres