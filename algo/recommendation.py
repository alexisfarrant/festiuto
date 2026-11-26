from File import *
from connexionPythonSQL import *
from arbre_genres import Genre, cree_arbre

la_connexion = ouvrir_connexion("o22501394", "o22501394", "servinfo-maria", "DBo22501394")

bd = la_connexion.engine.connect()


def _aimeGenreBas(arbreGenre: Genre, coef):
    for genre in arbreGenre.get_sous_genres():
        genre.add_score(coef)
        if len(genre.get_sous_genres()) > 0:
            _aimeGenreBas(genre, coef/2)

def _aimerGenreHaut(arbreGlobal: Genre, arbreGenre: Genre, genreAEviter: Genre, coef):
    if arbreGenre.get_id() != 0:
        arbreGenre.add_score(coef)
    if len(arbreGenre.get_sous_genres())>0:
        for genre in arbreGenre.get_sous_genres():
            if genre.get_id() != genreAEviter.get_id():
                genre.add_score(coef/2)
                _aimeGenreBas(genre, coef/4)
    if arbreGenre.get_id() != 0:
        parent = arbreGenre.get_id_parent()
        parent = arbreGlobal.get_genre(parent)
        _aimerGenreHaut(arbreGlobal, parent, arbreGenre, coef/2)

def _aimeGenre(arbreGenre: Genre, idGenre: int, note):
    arbre_genre_aimee = arbreGenre.get_genre(idGenre)
    if arbre_genre_aimee is not None:
        arbre_genre_aimee.add_score(note)
        parent_genre_aimee = arbreGenre.get_genre(arbre_genre_aimee.get_id_parent())
        _aimeGenreBas(arbre_genre_aimee, note/2)
        if parent_genre_aimee is not None:
            _aimerGenreHaut(arbreGenre, parent_genre_aimee, arbre_genre_aimee, note/2)

def getGenreAimee(idPersonne: int, arbreGenre: Genre):
    """permet d'obtenir l'arbre des genres avec les scores de recommendation pour un utilisateur

    Args:
        idPersonne (int): identifiant de la personne concerné
        arbreGenre (Genre): arbre de tout les genres de l'application

    Returns:
        Genre: arbre des genres avec les scores de recommendation
    """
    arbreGenre.reset_scores()
    result = bd.execute(text("select idGenre, note FROM AIME WHERE idPersonne= :p"), {"p": idPersonne})
    for idGenre, note in result:
        _aimeGenre(arbreGenre, idGenre, note/10)
    return arbreGenre

def _utilisateurAimeGenre(idPersonne: int, idGenre: int, note:int):
    result = bd.execute(text("SELECT * FROM AIME WHERE idPersonne= :p AND idGenre= :g"), {"p": idPersonne, "g": idGenre})
    if result.fetchone() is not None:
        _changeNote(idPersonne, idGenre, note)
    else:
        bd.execute(text("INSERT INTO AIME(idPersonne, idGenre, note) VALUES( :p, :g, :n)"), {"p": idPersonne, "g": idGenre, "n": note})
        bd.commit()

def _changeNote(idPersonne: int, idGenre: int, note: int):
    bd.execute(text("UPDATE AIME SET note = :n WHERE idPersonne = :p AND idGenre= :g"), {"n": note, "p": idPersonne, "g": idGenre})
    bd.commit()

def aime(arbreGenre: Genre, idPersonne: int, idGenre: int, note: int):
    """si un utilisateur aime un genre ou change sa note sur le genre

    Args:
        arbreGenre (Genre): arbre des genres
        idPersonne (int): identifiant de la personne qui aime le genre
        idGenre (int): identifiant du genre aimé
        note (int): note a quel point l'utilisateur aime un genre

    Raises:
        ValueError: verifie si la note est comprise entre 0 et 10
    """
    if (0 <= note <= 10):
        _utilisateurAimeGenre(idPersonne, idGenre, note)
        getGenreAimee(idPersonne, arbreGenre)
    else:
        raise ValueError("la note doit etre entre 0 et 10")


def naimePlus(arbreGenre: Genre, idPersonne: int, idGenre: int):
    """si un utilisateur n'aime plus un genre

    Args:
        arbreGenre (Genre): arbre des genres
        idPersonne (int): identifiant de la personne qui n'aime plus
        idGenre (int): identifiant du genre qui n'est plus aimé
    """
    bd.execute(text("DELETE FROM AIME WHERE idPersonne= :p AND idGenre= :g"), {"p": idPersonne, "g": idGenre})
    bd.commit()
    getGenreAimee(idPersonne, arbreGenre)

def getListRecommendationsGenre(idPersonne:int, arbreGenre:Genre):
    arbreGenre = getGenreAimee(idPersonne,arbreGenre)
    listeRecommendations = []
    file = File()
    file.enfiler(arbreGenre)
    while not file.est_vide():
        genre = file.defiler()
        if genre.get_id() != 0 and genre.get_score() > 0:
            listeRecommendations.append(genre)
        for enfant in genre.get_sous_genres():
            file.enfiler(enfant)
    listeRecommendations.sort(key=lambda g: g.get_score(), reverse=True)
    return listeRecommendations



if __name__ == "__main__":
    
    
    
    arbreGenre = cree_arbre()

    # arbreGenre = getGenreAimee(1, arbreGenre)

    print(getListRecommendationsGenre(1,arbreGenre))
    print(getListRecommendationsGenre(2,arbreGenre))

    # print(arbreGenre)
