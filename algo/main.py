from connexionPythonSQL import ouvrir_connexion
from fonctionsGroupes import listGenre, groupeParGenre, groupesRecommandes

if __name__ == "__main__":
    connexion = ouvrir_connexion("o22506000", "o22506000", "servinfo-maria", "DBo22506000")
    print(listGenre(connexion))
    print(groupeParGenre(connexion, "pop"))
    print(groupesRecommandes(connexion, "pop"))