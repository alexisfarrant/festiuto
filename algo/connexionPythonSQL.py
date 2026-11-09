import sqlalchemy  
from sqlalchemy import create_engine
from sqlalchemy import text

from fonctionsGroupes import *
# pour avoir sqlalchemy :
# sudo apt-get update 
# sudo apt-get install python3-sqlalchemy
# pip3 install mysql-connector-python

import getpass

from models import *

def ouvrir_connexion(user,passwd,host,database):
    """
    ouverture d'une connexion MySQL
    paramètres:
       user     (str) le login MySQL de l'utilsateur
       passwd   (str) le mot de passe MySQL de l'utilisateur
       host     (str) le nom ou l'adresse IP de la machine hébergeant le serveur MySQL
       database (str) le nom de la base de données à utiliser
    résultat: l'objet qui gère le connection MySQL si tout s'est bien passé
    """
    try:
        #creation de l'objet gérant les interactions avec le serveur de BD
        engine=sqlalchemy.create_engine('mysql://'+user+':'+passwd+'@'+host+'/'+database)
        #creation de la connexion
        cnx = engine.connect()
    except Exception as err:
        print(err)
        raise err
    print("connexion réussie")
    return cnx

connexion = ouvrir_connexion("o22506000","o22506000","servinfo-maria","DBo22506000")

def listGenre(connexion):
    genres=[]
    result = connexion.execute(text("select idGenre, nomGenre from GENRE"))
    for(id,nom) in result:
        genres.append(Genre(idGenre=id,nomGenre=nom))
    return genres

print(listGenre(connexion))

print(get_groupes_par_genre(connexion, "pop"))