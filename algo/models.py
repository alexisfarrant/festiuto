from sqlalchemy import (
    Column, Integer, String, Date, DateTime,
    Time, Boolean, Numeric, ForeignKey
)
from sqlalchemy.dialects.mysql import TINYINT
from sqlalchemy.orm import declarative_base, relationship
from sqlalchemy.sql import expression
from sqlalchemy import create_engine

Base = declarative_base()

class Ville(Base):
    __tablename__ = 'VILLE'
    idVille = Column(Integer, primary_key=True, autoincrement=False)
    nomVille = Column(String(50))
    codePostal = Column(Integer)

    festivals = relationship("Festival", back_populates="ville")
    lieux = relationship("Lieux", back_populates="ville")


class Festival(Base):
    __tablename__ = 'FESTIVAL'
    idFest = Column(Integer, primary_key=True, autoincrement=False)
    dateFest = Column(Date)
    duree = Column(Integer)  # en nombre de journées
    idVille = Column(Integer, ForeignKey('VILLE.idVille'))

    ville = relationship("Ville", back_populates="festivals")


class Journee(Base):
    __tablename__ = 'JOURNEE'
    idJournee = Column(Integer, primary_key=True, autoincrement=False)
    debut = Column(DateTime)
    fin = Column(DateTime)


class Lieux(Base):
    __tablename__ = 'LIEUX'
    idLieu = Column(Integer, primary_key=True, autoincrement=False)
    idVille = Column(Integer, ForeignKey('VILLE.idVille'))
    adresse = Column(String(40))
    capacite = Column(Integer)

    ville = relationship("Ville", back_populates="lieux")
    evenements = relationship("Evenement", back_populates="lieu")


class Evenement(Base):
    __tablename__ = 'EVENEMENT'
    idEvent = Column(Integer, primary_key=True, autoincrement=False)
    idLieu = Column(Integer, ForeignKey('LIEUX.idLieu'))
    nomE = Column(String(50))
    heureE = Column(Time)
    duree = Column(Time)
    estGratuit = Column(Boolean)
    nbPersonneMax = Column(Integer)

    lieu = relationship("Lieux", back_populates="evenements")

    type_event = Column(String(50))
    
    __mapper_args__ = {
            'polymorphic_identity': 'EVENEMENT',
            'polymorphic_on': type_event
        }


class Concert(Evenement):
    __tablename__ = 'CONCERT'
    idEvent = Column(Integer, ForeignKey('EVENEMENT.idEvent'), primary_key=True)
    tpsInstalle = Column(Time)
    tpsDemontage = Column(Time)

    __mapper_args__ = {
            'polymorphic_identity': 'CONCERT',
        }


class Activite(Evenement):
    __tablename__ = 'ACTIVITE'
    idEvent = Column(Integer, ForeignKey('EVENEMENT.idEvent'), primary_key=True)
    description = Column(String(200))
    
    __mapper_args__ = {
            'polymorphic_identity': 'ACTIVITE',
        }


class TypeBillet(Base):
    __tablename__ = 'TYPEBILLET'
    idTypeBillet = Column(Integer, primary_key=True, autoincrement=False)
    nomType = Column(String(20))

    billets = relationship("Billet", back_populates="type_billet")


class Personne(Base):
    __tablename__ = 'PERSONNE'
    idPersonne = Column(Integer, primary_key=True, autoincrement=False)
    prenomPersonne = Column(String(20))
    nomPersonne = Column(String(20))
    dDN = Column(Date)
    adressePersonne = Column(String(50))
    tel = Column(String(13))

    type_personne = Column(String(50))

    __mapper_args__ = {
        'polymorphic_identity': 'PERSONNE',
        'polymorphic_on': type_personne
    }


class Client(Personne):
    __tablename__ = 'CLIENT'
    idPersonne = Column(Integer, ForeignKey('PERSONNE.idPersonne'), primary_key=True)

    __mapper_args__ = {
        'polymorphic_identity': 'CLIENT',
    }

class Personnel(Personne):
    __tablename__ = 'PERSONNEL'
    idPersonne = Column(Integer, ForeignKey('PERSONNE.idPersonne'), primary_key=True)
    poste = Column(String(30))

    __mapper_args__ = {
        'polymorphic_identity': 'PERSONNEL',
    }


class Musicien(Personne):
    __tablename__ = 'MUSICIEN'
    idPersonne = Column(Integer, ForeignKey('PERSONNE.idPersonne'), primary_key=True)
    instrument = Column(String(20))

    __mapper_args__ = {
        'polymorphic_identity': 'MUSICIEN',
    }


class Groupe(Base):
    __tablename__ = 'GROUPE'
    idGroupe = Column(Integer, primary_key=True, autoincrement=False)
    descriptionGroupe = Column(String(200))
    nomGroupe = Column(String(40))
    urlPhoto = Column(String(60))

    liens = relationship("Lien", back_populates="groupe")


class Lien(Base):
    __tablename__ = 'LIEN'
    lien = Column(String(50), primary_key=True)
    idGroupe = Column(Integer, ForeignKey('GROUPE.idGroupe'), primary_key=True)

    groupe = relationship("Groupe", back_populates="liens")


class Genre(Base):
    __tablename__ = 'GENRE'
    idGenre = Column(Integer, primary_key=True, autoincrement=False)
    nomGenre = Column(String(20))

    sous_genres = relationship(
        'Genre',
        secondary='EST_SOUS_GENRE',
        primaryjoin='Genre.idGenre == EST_SOUS_GENRE.c.idGenre_parent',
        secondaryjoin='Genre.idGenre == EST_SOUS_GENRE.c.idGenre',
        backref='genres_parents' 
    )


class Hebergement(Base):
    __tablename__ = 'HEBERGEMENT'
    idHebergement = Column(Integer, primary_key=True, autoincrement=False)
    nomHebergement = Column(String(20))
    nbPlaces = Column(Integer)


class Billet(Base):
    __tablename__ = 'BILLET'
    numBillet = Column(Integer, primary_key=True, autoincrement=False)
    prixBillet = Column(Numeric(6, 2))
    idTypeBillet = Column(Integer, ForeignKey('TYPEBILLET.idTypeBillet'))
    UUID = Column(String(36), unique=True)
    estScannee = Column(Boolean, default=False, server_default=expression.false())
    dateScan = Column(DateTime, default=None, nullable=True)
    statutBillet = Column(String(10), default=None, nullable=True)
    dateAnnulation = Column(DateTime, default=None, nullable=True)

    type_billet = relationship("TypeBillet", back_populates="billets")


class Preinscription(Base):
    __tablename__ = 'PREINSCRIPTION'
    idEvent = Column(Integer, ForeignKey('EVENEMENT.idEvent'), primary_key=True)
    idPersonne = Column(Integer, ForeignKey('CLIENT.idPersonne'), primary_key=True)


class GroupeFavori(Base):
    __tablename__ = 'GROUPEFAVORI'
    idPersonne = Column(Integer, ForeignKey('PERSONNE.idPersonne'), primary_key=True)
    idGroupe = Column(Integer, ForeignKey('GROUPE.idGroupe'), primary_key=True)


class FaitPartie(Base):
    __tablename__ = 'FAITPARTIE'
    idPersonne = Column(Integer, ForeignKey('MUSICIEN.idPersonne'), primary_key=True)
    idGroupe = Column(Integer, ForeignKey('GROUPE.idGroupe'), primary_key=True)


class Appartient(Base):
    __tablename__ = 'APPARTIENT'
    idConcert = Column(Integer, ForeignKey('CONCERT.idEvent'), primary_key=True)
    idGenre = Column(Integer, ForeignKey('GENRE.idGenre'), primary_key=True)


class Heberger(Base):
    __tablename__ = 'HEBERGER'
    idGroupe = Column(Integer, ForeignKey('GROUPE.idGroupe'), primary_key=True)
    idHebergement = Column(Integer, ForeignKey('HEBERGEMENT.idHebergement'), primary_key=True)
    debutH = Column(DateTime, primary_key=True)
    fin = Column(DateTime)


class Reservation(Base):
    __tablename__ = 'RESERVATION'
    numBillet = Column(Integer, ForeignKey('BILLET.numBillet'), primary_key=True)
    idPersonne = Column(Integer, ForeignKey('CLIENT.idPersonne'), primary_key=True)


class AccesJour(Base):
    __tablename__ = 'ACCES_JOUR'
    idJournee = Column(Integer, ForeignKey('JOURNEE.idJournee'), primary_key=True)
    numBillet = Column(Integer, ForeignKey('BILLET.numBillet'), primary_key=True)


class AccesFest(Base):
    __tablename__ = 'ACCES_FEST'
    idFest = Column(Integer, ForeignKey('FESTIVAL.idFest'), primary_key=True)
    numBillet = Column(Integer, ForeignKey('BILLET.numBillet'), primary_key=True)


class AccesEvent(Base):
    __tablename__ = 'ACCES_EVENT'
    idEvent = Column(Integer, ForeignKey('EVENEMENT.idEvent'), primary_key=True)
    numBillet = Column(Integer, ForeignKey('BILLET.numBillet'), primary_key=True)


class Participe(Base):
    __tablename__ = 'PARTICIPE'
    idGroupe = Column(Integer, ForeignKey('GROUPE.idGroupe'), primary_key=True)
    idEvent = Column(Integer, ForeignKey('EVENEMENT.idEvent'), primary_key=True)


class SeDeroule(Base):
    __tablename__ = 'SEDEROULE'
    idJournee = Column(Integer, ForeignKey('JOURNEE.idJournee'), primary_key=True)
    idEvent = Column(Integer, ForeignKey('EVENEMENT.idEvent'), primary_key=True)


class EstProgrammee(Base):
    __tablename__ = 'ESTPROGRAMMEE'
    idJournee = Column(Integer, ForeignKey('JOURNEE.idJournee'), primary_key=True)
    idFest = Column(Integer, ForeignKey('FESTIVAL.idFest'), primary_key=True)


class EstSitue(Base):
    __tablename__ = 'ESTSITUE'
    idHebergement = Column(Integer, ForeignKey('HEBERGEMENT.idHebergement'), primary_key=True)
    idFest = Column(Integer, ForeignKey('FESTIVAL.idFest'), primary_key=True)


class Presence(Base):
    __tablename__ = 'PRESENCE'
    idGroupe = Column(Integer, ForeignKey('GROUPE.idGroupe'), primary_key=True)
    idJournee = Column(Integer, ForeignKey('JOURNEE.idJournee'), primary_key=True)
    arrivee = Column(Time)
    depart = Column(Time)


class Aime(Base):
    __tablename__ = 'AIME'
    idPersonne = Column(Integer, ForeignKey('PERSONNE.idPersonne'), primary_key=True)
    idGenre = Column(Integer, ForeignKey('GENRE.idGenre'), primary_key=True)
    note = Column(TINYINT)


class EstSousGenre(Base):
    __tablename__ = 'EST_SOUS_GENRE'
    idGenre = Column(Integer, ForeignKey('GENRE.idGenre'), primary_key=True)
    idGenre_parent = Column(Integer, ForeignKey('GENRE.idGenre'), primary_key=True)

if __name__ == "__main__":
    engine=create_engine('mysql://o22501394:o22501394@servinfo-maria/DBo22501394')
    Base.metadata.drop_all(bind=engine)
    Base.metadata.create_all(engine)
    print("Toutes les tables ont été créées avec succès !")