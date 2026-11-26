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

    def __repr__(self):
        return f"<Ville(idVille={self.idVille}, nomVille='{self.nomVille}', codePostal={self.codePostal})>"

class Festival(Base):
    __tablename__ = 'FESTIVAL'
    idFest = Column(Integer, primary_key=True, autoincrement=False)
    dateFest = Column(Date)
    duree = Column(Integer)  # en nombre de journées
    idVille = Column(Integer, ForeignKey('VILLE.idVille'))

    ville = relationship("Ville", back_populates="festivals")

    def __repr__(self):
        return f"<Festival(idFest={self.idFest}, dateFest={self.dateFest}, duree={self.duree}, idVille={self.idVille})>"

class Journee(Base):
    __tablename__ = 'JOURNEE'
    idJournee = Column(Integer, primary_key=True, autoincrement=False)
    debut = Column(DateTime)
    fin = Column(DateTime)
    
    def __repr__(self):
        return f"<Journee(idJournee={self.idJournee}, debut={self.debut}, fin={self.fin})>"


class Lieux(Base):
    __tablename__ = 'LIEUX'
    idLieu = Column(Integer, primary_key=True, autoincrement=False)
    idVille = Column(Integer, ForeignKey('VILLE.idVille'))
    adresse = Column(String(40))
    capacite = Column(Integer)

    ville = relationship("Ville", back_populates="lieux")
    evenements = relationship("Evenement", back_populates="lieu")

    def __repr__(self):
        return f"<Lieux(idLieu={self.idLieu}, idVille={self.idVille}, adresse='{self.adresse}', capacite={self.capacite})>"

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

    def __repr__(self):
        return f"<Evenement(idEvent={self.idEvent}, idLieu={self.idLieu}, nomE='{self.nomE}', heureE={self.heureE}, duree={self.duree}, estGratuit={self.estGratuit}, nbPersonneMax={self.nbPersonneMax})>"

class Concert(Evenement):
    __tablename__ = 'CONCERT'
    idEvent = Column(Integer, ForeignKey('EVENEMENT.idEvent'), primary_key=True)
    tpsInstalle = Column(Time)
    tpsDemontage = Column(Time)

    __mapper_args__ = {
            'polymorphic_identity': 'CONCERT',
        }

    def __repr__(self): 
        return f"<Concert(idEvent={self.idEvent}, tpsInstalle={self.tpsInstalle}, tpsDemontage={self.tpsDemontage})>"

class Activite(Evenement):
    __tablename__ = 'ACTIVITE'
    idEvent = Column(Integer, ForeignKey('EVENEMENT.idEvent'), primary_key=True)
    description = Column(String(200))
    
    __mapper_args__ = {
            'polymorphic_identity': 'ACTIVITE',
        }

    def __repr__(self):
        return f"<Activite(idEvent={self.idEvent})>"

class TypeBillet(Base):
    __tablename__ = 'TYPEBILLET'
    idTypeBillet = Column(Integer, primary_key=True, autoincrement=False)
    nomType = Column(String(20))

    billets = relationship("Billet", back_populates="type_billet")

    def __repr__(self):
        return f"<TypeBillet(idTypeBillet={self.idTypeBillet}, nomType='{self.nomType}')>"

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
    
    def __repr__(self):
        return f"<Personne(idPersonne={self.idPersonne}, prenomPersonne='{self.prenomPersonne}', nomPersonne='{self.nomPersonne}', dDN={self.dDN}, adressePersonne='{self.adressePersonne}', tel='{self.tel}')>"


class Client(Personne):
    __tablename__ = 'CLIENT'
    idPersonne = Column(Integer, ForeignKey('PERSONNE.idPersonne'), primary_key=True)

    __mapper_args__ = {
        'polymorphic_identity': 'CLIENT',
    }
    
    def __repr__(self):
        return f"<Client(idPersonne={self.idPersonne}, prenomPersonne='{self.prenomPersonne}', nomPersonne='{self.nomPersonne}', dDN={self.dDN}, adressePersonne='{self.adressePersonne}', tel='{self.tel}')>"

class Personnel(Personne):
    __tablename__ = 'PERSONNEL'
    idPersonne = Column(Integer, ForeignKey('PERSONNE.idPersonne'), primary_key=True)
    poste = Column(String(30))

    __mapper_args__ = {
        'polymorphic_identity': 'PERSONNEL',
    }
    
    def __repr__(self):
        return f"<Personnel(idPersonne={self.idPersonne}, prenomPersonne='{self.prenomPersonne}', nomPersonne='{self.nomPersonne}', dDN={self.dDN}, adressePersonne='{self.adressePersonne}', tel='{self.tel}', poste='{self.poste}')>"


class Musicien(Personne):
    __tablename__ = 'MUSICIEN'
    idPersonne = Column(Integer, ForeignKey('PERSONNE.idPersonne'), primary_key=True)
    instrument = Column(String(20))

    __mapper_args__ = {
        'polymorphic_identity': 'MUSICIEN',
    }
    
    def __repr__(self):
        return f"<Musicien(idPersonne={self.idPersonne}, prenomPersonne='{self.prenomPersonne}', nomPersonne='{self.nomPersonne}', dDN={self.dDN}, adressePersonne='{self.adressePersonne}', tel='{self.tel}', instrument='{self.instrument}')>"


class Groupe(Base):
    __tablename__ = 'GROUPE'
    idGroupe = Column(Integer, primary_key=True, autoincrement=False)
    descriptionGroupe = Column(String(200))
    nomGroupe = Column(String(40))
    urlPhoto = Column(String(60))

    liens = relationship("Lien", back_populates="groupe")

    def __repr__(self):
        return f"<Groupe(idGroupe={self.idGroupe}, descriptionGroupe='{self.descriptionGroupe}', nomGroupe='{self.nomGroupe}', urlPhoto='{self.urlPhoto}')>"

class Lien(Base):
    __tablename__ = 'LIEN'
    lien = Column(String(50), primary_key=True)
    idGroupe = Column(Integer, ForeignKey('GROUPE.idGroupe'), primary_key=True)

    groupe = relationship("Groupe", back_populates="liens")

    def __repr__(self):
        return f"<Lien(lien='{self.lien}', idGroupe={self.idGroupe})>"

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
    
    def __repr__(self):
        return f"<Genre(idGenre={self.idGenre}, nomGenre='{self.nomGenre}')>"


class Hebergement(Base):
    __tablename__ = 'HEBERGEMENT'
    idHebergement = Column(Integer, primary_key=True, autoincrement=False)
    nomHebergement = Column(String(20))
    nbPlaces = Column(Integer)
    
    def __repr__(self):
        return f"<Hebergement(idHebergement={self.idHebergement}, nomHebergement='{self.nomHebergement}', nbPlaces={self.nbPlaces})>"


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

    def __repr__(self):
        return f"<Billet(numBillet={self.numBillet}, prixBillet={self.prixBillet}, idTypeBillet={self.idTypeBillet}, UUID='{self.UUID}', estScannee={self.estScannee}, dateScan={self.dateScan}, statutBillet='{self.statutBillet}', dateAnnulation={self.dateAnnulation})>"

class Preinscription(Base):
    __tablename__ = 'PREINSCRIPTION'
    idEvent = Column(Integer, ForeignKey('EVENEMENT.idEvent'), primary_key=True)
    idPersonne = Column(Integer, ForeignKey('CLIENT.idPersonne'), primary_key=True)

    def __repr__(self):
        return f"<Preinscription(idEvent={self.idEvent}, idPersonne={self.idPersonne})>"

class GroupeFavori(Base):
    __tablename__ = 'GROUPEFAVORI'
    idPersonne = Column(Integer, ForeignKey('PERSONNE.idPersonne'), primary_key=True)
    idGroupe = Column(Integer, ForeignKey('GROUPE.idGroupe'), primary_key=True)

    def __repr__(self):
        return f"<GroupeFavori(idPersonne={self.idPersonne}, idGroupe={self.idGroupe})>"

class FaitPartie(Base):
    __tablename__ = 'FAITPARTIE'
    idPersonne = Column(Integer, ForeignKey('MUSICIEN.idPersonne'), primary_key=True)
    idGroupe = Column(Integer, ForeignKey('GROUPE.idGroupe'), primary_key=True)

    def __repr__(self):
        return f"<FaitPartie(idPersonne={self.idPersonne}, idGroupe={self.idGroupe})>"

class Appartient(Base):
    __tablename__ = 'APPARTIENT'
    idConcert = Column(Integer, ForeignKey('CONCERT.idEvent'), primary_key=True)
    idGenre = Column(Integer, ForeignKey('GENRE.idGenre'), primary_key=True)

    def __repr__(self):
        return f"<Appartient(idConcert={self.idConcert}, idGenre={self.idGenre})>"

class Heberger(Base):
    __tablename__ = 'HEBERGER'
    idGroupe = Column(Integer, ForeignKey('GROUPE.idGroupe'), primary_key=True)
    idHebergement = Column(Integer, ForeignKey('HEBERGEMENT.idHebergement'), primary_key=True)
    debutH = Column(DateTime, primary_key=True)
    fin = Column(DateTime)
    
    def __repr__(self):
        return f"<Heberger(idGroupe={self.idGroupe}, idHebergement={self.idHebergement}, debutH={self.debutH}, fin={self.fin})>"


class Reservation(Base):
    __tablename__ = 'RESERVATION'
    numBillet = Column(Integer, ForeignKey('BILLET.numBillet'), primary_key=True)
    idPersonne = Column(Integer, ForeignKey('CLIENT.idPersonne'), primary_key=True)

    def __repr__(self):
        return f"<Reservation(numBillet={self.numBillet}, idPersonne={self.idPersonne})>"

class AccesJour(Base):
    __tablename__ = 'ACCES_JOUR'
    idJournee = Column(Integer, ForeignKey('JOURNEE.idJournee'), primary_key=True)
    numBillet = Column(Integer, ForeignKey('BILLET.numBillet'), primary_key=True)

    def __repr__(self):
        return f"<AccesJour(idJournee={self.idJournee}, numBillet={self.numBillet})>"

class AccesFest(Base):
    __tablename__ = 'ACCES_FEST'
    idFest = Column(Integer, ForeignKey('FESTIVAL.idFest'), primary_key=True)
    numBillet = Column(Integer, ForeignKey('BILLET.numBillet'), primary_key=True)

    def __repr__(self):
        return f"<AccesFest(idFest={self.idFest}, numBillet={self.numBillet})>"

class AccesEvent(Base):
    __tablename__ = 'ACCES_EVENT'
    idEvent = Column(Integer, ForeignKey('EVENEMENT.idEvent'), primary_key=True)
    numBillet = Column(Integer, ForeignKey('BILLET.numBillet'), primary_key=True)

    def __repr__(self):
        return f"<AccesEvent(idEvent={self.idEvent}, numBillet={self.numBillet})>"

class Participe(Base):
    __tablename__ = 'PARTICIPE'
    idGroupe = Column(Integer, ForeignKey('GROUPE.idGroupe'), primary_key=True)
    idEvent = Column(Integer, ForeignKey('EVENEMENT.idEvent'), primary_key=True)

    def __repr__(self):
            return f"<Participe(idGroupe={self.idGroupe}, idEvent={self.idEvent})>"

class SeDeroule(Base):
    __tablename__ = 'SEDEROULE'
    idJournee = Column(Integer, ForeignKey('JOURNEE.idJournee'), primary_key=True)
    idEvent = Column(Integer, ForeignKey('EVENEMENT.idEvent'), primary_key=True)

    def __repr__(self):
        return f"<SeDeroule(idJournee={self.idJournee}, idEvent={self.idEvent})>"

class EstProgrammee(Base):
    __tablename__ = 'ESTPROGRAMMEE'
    idJournee = Column(Integer, ForeignKey('JOURNEE.idJournee'), primary_key=True)
    idFest = Column(Integer, ForeignKey('FESTIVAL.idFest'), primary_key=True)

    def __repr__(self):
        return f"<EstProgrammee(idJournee={self.idJournee}, idFest={self.idFest})>"

class EstSitue(Base):
    __tablename__ = 'ESTSITUE'
    idHebergement = Column(Integer, ForeignKey('HEBERGEMENT.idHebergement'), primary_key=True)
    idFest = Column(Integer, ForeignKey('FESTIVAL.idFest'), primary_key=True)

    def __repr__(self):
        return f"<EstSitue(idHebergement={self.idHebergement}, idFest={self.idFest})>"

class Presence(Base):
    __tablename__ = 'PRESENCE'
    idGroupe = Column(Integer, ForeignKey('GROUPE.idGroupe'), primary_key=True)
    idJournee = Column(Integer, ForeignKey('JOURNEE.idJournee'), primary_key=True)
    arrivee = Column(Time)
    depart = Column(Time)

    def __repr__(self):
        return f"<Presence(idGroupe={self.idGroupe}, idJournee={self.idJournee}, arrivee={self.arrivee}, depart={self.depart})>"

class Aime(Base):
    __tablename__ = 'AIME'
    idPersonne = Column(Integer, ForeignKey('PERSONNE.idPersonne'), primary_key=True)
    idGenre = Column(Integer, ForeignKey('GENRE.idGenre'), primary_key=True)
    note = Column(TINYINT)

    def __repr__(self):
        return f"<Aime(idPersonne={self.idPersonne}, idGenre={self.idGenre}, note={self.note})>"

class EstSousGenre(Base):
    __tablename__ = 'EST_SOUS_GENRE'
    idGenre = Column(Integer, ForeignKey('GENRE.idGenre'), primary_key=True)
    idGenre_parent = Column(Integer, ForeignKey('GENRE.idGenre'), primary_key=True)

    def __repr__(self):
        return f"<EstSousGenre(idGenre={self.idGenre}, idGenre_parent={self.idGenre_parent})>"

if __name__ == "__main__":
    engine=create_engine('mysql://o22501394:o22501394@servinfo-maria/DBo22501394')
    Base.metadata.drop_all(bind=engine)
    Base.metadata.create_all(engine)
    print("Toutes les tables ont été créées avec succès !")
    
