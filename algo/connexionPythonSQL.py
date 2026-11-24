import sqlalchemy
from sqlalchemy import create_engine, text

def ouvrir_connexion(user, passwd, host, database):
    """
    ouverture d'une connexion MySQL
    paramètres:
       user     (str) le login MySQL de l'utilisateur
       passwd   (str) le mot de passe MySQL de l'utilisateur
       host     (str) le nom ou l'adresse IP de la machine hébergeant le serveur MySQL
       database (str) le nom de la base de données à utiliser
    résultat: l'objet qui gère la connexion MySQL si tout s'est bien passé
    """
    try:
        engine = sqlalchemy.create_engine('mysql://'+user+':'+passwd+'@'+host+'/'+database)
        cnx = engine.connect()
    except Exception as err:
        print(err)
        raise err
    print("connexion réussie")
    return cnx