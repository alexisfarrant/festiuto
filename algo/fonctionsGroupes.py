from models import *

import sqlalchemy  
from sqlalchemy import create_engine
from sqlalchemy import text

from sqlalchemy import text
from arbre_genres import Genre as GenreArbre
from models import Groupe

import recommendation
import getpass

from collections import defaultdict

def groupeParGenre(connexion, genre):
    """Renvoie la liste de groupes pratiquant un genre

    Args:
        connexion (connexion): la connexion/base

    Returns:
        list: La liste des genres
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
    """Renvoie la liste de genres existants sur 
    toute la base de données

    Args:
        connexion (connexion): la connexion/base

    Returns:
        list: La liste des genres
    """
    genres=[]
    result = connexion.execute(text("select idGenre, nomGenre from GENRE"))
    for(id,nom) in result:
        genres.append(Genre(idGenre=id,nomGenre=nom))
    return genres

def nbApparition(element, liste):
    """Renvoie le nombre d'appartition d'un élément
    dans une liste

    Args:
        element (any): l'élément recherché
        liste (list): la liste à consulter

    Returns:
        int: le nombre de fois qu'un élément apparaît
    """
    cpt = 0
    for ele in liste:
        if ele == element:
            cpt += 1
    return cpt

def dico_occurences(liste):
    """Fait un dictionnaire d'apparitions d'éléments à
    partir d'une liste

    Args:
        liste (list): La liste à examiner

    Returns:
        dict : le dictionnaire d'occurences.
    """
    dico = defaultdict(list)
    for ele in liste:
        nb = nbApparition(ele, liste)
        if ele not in dico[nb]:
            dico[nb].append(ele)
    return dict(dico)

def getId(connexion, genre):
    """Retourne l'identifiant d'un genre à partir de son nom
    Args:
        connexion (connexion): la connexion/base
        genre (str)          : Le nom du genre

    Returns:
        int : le numero du genre
    """
    query = text("""
        SELECT idGenre
        FROM GENRE
        WHERE nomGenre = :genre
    """)
    result = connexion.execute(query, {"genre": genre})
    row = result.fetchone()
    return row.idGenre if row is not None else None


def groupesRecommandes(connexion, unGenre):
    """Renvoie un dictionnaire de groupes recommandés
    en fonction d'un genre ciblé.
    Plus la clé associé au groupe est haut, plus il est 
    succeptible de plaire.

    Args:
        connexion (connexion): la connexion/base
        unGenre (str): le nom du genre recherché

    Returns:
        dict: Un dictionnaire de groupes recommandés
    """
    import recommendation

    print("\n RECOMMANDATIONS \n")
    id_genre = getId(connexion, unGenre)
    arbre_genre = recommendation.cree_arbre()
    modele = recommendation.getListRecommendationsGenre(id_genre, arbre_genre)
    
        
    top3 = modele[:3]
    print(top3)
        
    lesGroupes = []
    
    for genre in top3:
        nom = genre.get_nom()
        groupesAInserer = groupeParGenre(connexion,nom)
        for ele in groupesAInserer:
            lesGroupes.append(ele.nomGroupe)
                
    
    resultat = dico_occurences(lesGroupes)
        
    print("\n FIN \n")
    
    return resultat