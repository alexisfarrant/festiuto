# festiuto
Projet de:
Alexis Farrant (chef du groupe)
Lucas Loureiro Da Fonseca
Bilal Saïka
Alban Da Rocha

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