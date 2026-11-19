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
    
    query = text("""
        SELECT DISTINCT g.idGroupe, g.nomGroupe, 
        g.descriptionGroupe, g.urlPhoto
        FROM GROUPE g
        NATURAL JOIN PARTICIPE
        NATURAL JOIN CONCERT
        NATURAL JOIN APPARTIENT
        NATURAL JOIN GENRE
        WHERE nomGenre = :genre
    """)
    
    result = connexion.execute(query,{"genre":genre})
    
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


def groupeRecommandes (unGenre):
    pass