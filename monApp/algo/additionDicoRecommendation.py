from collections import Counter

def ajouteDico(dico1, dico2):
    """ additionne deux dictionnaires ensemble

    Args:
        dico1 (dict): dictionnaire {Groupe: score de recommendation}
        dico2 (dict): dictionnaire {Groupe: score de recommendation}

    Returns:
        dict: dictionnaire {Groupe: score de recommendation}
    """
    return dict(Counter(dico1) + Counter(dico2))
