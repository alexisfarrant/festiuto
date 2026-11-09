from models import *

import sqlalchemy  
from sqlalchemy import create_engine
from sqlalchemy import text

import getpass

def get_groupes_par_genre(connexion, nom_genre: str):
    groupes = []
    
    # Requête SQL avec les jointures nécessaires et un paramètre sécurisé
    query = text("""
        SELECT DISTINCT g.idGroupe, g.descriptionGroupe, g.nomGroupe, g.urlPhoto
        FROM GROUPE g
        JOIN PARTICIPE p ON g.idGroupe = p.idGroupe
        JOIN APPARTIENT a ON p.idEvent = a.idConcert
        JOIN GENRE ge ON a.idGenre = ge.idGenre
        WHERE ge.nomGenre = :nom_genre
    """)
    
    result = connexion.execute(query, {"nom_genre": nom_genre})
    
    # On parcourt les résultats en récupérant toutes les colonnes du groupe
    for row in result:
        groupes.append(Groupe(
            idGroupe=row.idGroupe,
            descriptionGroupe=row.descriptionGroupe,
            nomGroupe=row.nomGroupe,
            urlPhoto=row.urlPhoto
        ))
        
    return groupes