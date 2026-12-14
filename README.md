
# Festiuto
## * Alexis FARRANT (Chef du groupe), Alban DA ROCHA, Lucas LOUREIRO DA FONSECA, Bilal SAIKA*

## Comment lancer le projet ?
Premièrement vous avez besoin de télécharger l’archive du projet disponible sur ce dépôt GitHub ensuite vous avez besoin de créer un environnement virtuel (Venv) via VSCode pour ce faire ouvrez le terminal VSCode et écrivez et appuyez sur entrée ceci afin de créer l’environnement virtuel : virtualenv -p python3 venv ensuite écrivez ceci afin d’activer l’environnement virtuel : source venv/bin/activate et pour finir faites : pip install -r requirements.txt afin d’installer toute les dépendances nécessaires puis : flask run pour lancer le serveur Flask, une fois que tout ceci est fait rendez vous sur l’adresse [localhost](http://127.0.0.1:5000) afin d’ouvrir le site.

Remarque: Vous avez besoin d’être connecté au réseau internet de l’IUT afin d'accéder à la base de donnée déjà créé, sinon un fichier de création et d’insertion SQL sont disponible dans le dossier bd/ sous static/ , veuillez ensuite adapter la ligne :
app.config['SQLALCHEMY_DATABASE_URI'] = 'mysql+pymysql://o22501394:o22501394@servinfo-maria/DBo22501394'
en fonction de votre base de donnée

Note: pour transformer votre compte utilisateur en compte admin faites : UPDATE CONNEXION SET typeUtilisateur="admin" WHERE identifiant=<votreIdentifiant>;


## Commandes flask

### Pour créer un environnement virtuel
virtualenv -p python3 venv

### Pour activer l'environnement virtuel
source venv/bin/activate

### Pour sauvegarder les installations
pip freeze>requirements.txt

### Pour installer les plugin
pip install -r requirements.txt

### Pour lancer le programme
flask run

### Pour lancer les tests
coverage run -m pytest
