from connexionPythonSQL import *

la_connexion = ouvrir_connexion("o22501394", "o22501394", "servinfo-maria", "DBo22501394")

bd = la_connexion.engine.connect()

class Genre:

    def __init__(self, id, nom, id_parent):
        self.id = id
        self.nom = nom
        self.score = 0
        self.id_parent = id_parent
        self.les_sous_genres = []
            
    def get_id(self):
        return self.id
    
    def get_nom(self):
        return self.nom
    
    def get_score(self):
        return self.score

    def get_id_parent(self):
        return self.id_parent

    def get_genre(self, id: int):
        if self.get_id() == id:
            return self
        for genre in self.les_sous_genres:
            resultat = genre.get_genre(id)
            if resultat is not None:
                return resultat
        return None

    def get_genre_str(self, nom: str):
        if self.get_nom() == nom:
            return self
        for genre in self.les_sous_genres:
            resultat = genre.get_genre_str(nom)
            if resultat is not None:
                return resultat
        return None

    def reset_scores(self):
        self.score = 0
        for genre in self.les_sous_genres:
            genre.reset_scores()
    
    def set_score(self, score):
        self.score = score

    def add_score(self, score):
            self.score += score
        
    def ajoute_enfant(self, sous_genre):
        self.les_sous_genres.append(sous_genre)
    
    def ajoute_enfants_bd(self):
        result = bd.execute(text("select idGenre, nomGenre, idGenre_parent from GENRE natural left join EST_SOUS_GENRE where idGenre_parent="+str(self.get_id())))
        lignes = result.fetchall()
        for (idGenre, nomGenre, idGenre_parent) in lignes:
            enfant = Genre(idGenre, nomGenre, idGenre_parent)
            self.les_sous_genres.append(enfant)
            enfant.ajoute_enfants_bd()
    
    def get_sous_genres(self):
        return self.les_sous_genres
    
    def arbre(self, prefixe="", est_dernier=True, est_racine=True):
        texte = str(self.id) + ", " + self.nom + ", " + str(self.id_parent) + " " + str(self.score)

        if est_racine:
            lignes = [texte]
            prefixe_enfants = ""
        else:
            connecteur = "└── " if est_dernier else "├── "
            lignes = [prefixe + connecteur + texte]
            prefixe_enfants = prefixe + ("    " if est_dernier else "│   ")

        enfants = self.get_sous_genres()
        for i, enfant in enumerate(enfants):
            dernier = (i == len(enfants) - 1)
            lignes.append(enfant.arbre(prefixe_enfants, dernier, False))

        return "\n".join(lignes)

    def __str__(self):
        return self.arbre()

    def __repr__(self):
        return str(self)

def genereArbre():
    musique = Genre(0, "musique", None)
    result = bd.execute(text("select idGenre, nomGenre, idGenre_parent from GENRE natural left join EST_SOUS_GENRE where idGenre_parent is NULL"))
    for(id, nom, id_parent) in result:
        if id_parent is None:
            id_parent = 0
        genre = Genre(id, nom, id_parent)
        genre.ajoute_enfants_bd()
        musique.ajoute_enfant(genre)
    return musique

    
