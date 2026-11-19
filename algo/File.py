class Noeud:
    """Un élément de la file : une valeur et un pointeur vers le suivant."""

    def __init__(self, valeur):
        self.valeur = valeur
        self.suivant = None


class File:
    """File FIFO : on enfile à la fin, on défile au début."""

    def __init__(self):
        self.tete = None
        self.queue = None

    def est_vide(self):
        """renvoie True si la file ne contient aucun élément"""
        return self.tete is None

    def enfiler(self, valeur):
        """ajoute une valeur à la fin de la file"""
        noeud = Noeud(valeur)
        if self.est_vide():
            self.tete = noeud
        else:
            self.queue.suivant = noeud
        self.queue = noeud

    def defiler(self):
        """retire et renvoie la valeur au début de la file"""
        if self.est_vide():
            raise IndexError("la file est vide")
        valeur = self.tete.valeur
        self.tete = self.tete.suivant
        if self.tete is None:
            self.queue = None
        return valeur