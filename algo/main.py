from connexionPythonSQL import ouvrir_connexion
from fonctionsGroupes import listGenre, groupeParGenre, groupesRecommandes

if __name__ == "__main__":
    connexion = ouvrir_connexion("o22501394", "o22501394", "servinfo-maria", "DBo22501394")
    print(listGenre(connexion))
    print(groupeParGenre(connexion, "pop"))
    print(groupesRecommandes(connexion, "pop"))
    print(groupesRecommandes(connexion, "rock"))