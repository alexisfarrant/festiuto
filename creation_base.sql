<<<<<<< HEAD
IF EXISTS DROP TABLE FAIT_PARTIE;
IF EXISTS DROP TABLE ACCES;
IF EXISTS DROP TABLE GROUPE_FAVORI;
IF EXISTS DROP TABLE APPARTIENT;
IF EXISTS DROP TABLE HEBERGER;
IF EXISTS DROP TABLE MUSICIEN;
IF EXISTS DROP TABLE HEBERGEMENT;
IF EXISTS DROP TABLE SOUS_GENRE;
IF EXISTS DROP TABLE GENRE_MUSICAL;
IF EXISTS DROP TABLE PERSONNEL;
IF EXISTS DROP TABLE CLIENT;
IF EXISTS DROP TABLE PERSONNE;
IF EXISTS DROP TABLE ACTIVITE;
IF EXISTS DROP TABLE EVENEMENT;
IF EXISTS DROP TABLE FESTIVAL;

CREATE TABLE FESTIVAL(
    idFest INT PRIMARY KEY,
    dateFest DATE,
    duree INT,
    ville VARCHAR(50)
);

CREATE TABLE EVENEMENT(
    idEvent INT PRIMARY KEY,
    nomE VARCHAR(50),
    dateE DATE,
    duree INT,
    estGratuit BOOLEAN,
    nbPersonnneMax INT,
    idJournee INT FOREIGN KEY REFERENCES JOURNEE(idJournee),
    idLieu INT FOREIGN KEY REFERENCES LIEU(idLieu)
);

CREATE TABLE ACTIVITE(
    idActivite INT PRIMARY KEY,
    idEvent INT FOREIGN KEY REFERENCES EVENEMENT(idEvent)
);

CREATE TABLE PERSONNE(
    idPersonne INT PRIMARY KEY,
    prenomPersonne VARCHAR(20),
    dDN DATE,
    adressePersonne VARCHAR(50),
    tel VARCHAR(12)
);

CREATE TABLE CLIENT(
    idPersonne INT PRIMARY KEY FOREIGN KEY REFERENCES PERSONNE(idPersonne)
);

CREATE TABLE PERSONNEL(
    idPersonne INT PRIMARY KEY FOREIGN KEY REFERENCES PERSONNE(idPersonne),
    poste VARCHAR(30)
);

CREATE TABLE MUSICIEN(
    idPersonne INT PRIMARY KEY FOREIGN KEY REFERENCES PERSONNE(idPersonne),
    instrument VARCHAR(20)
);

CREATE TABLE PREINSCRIPTION(
    idEvent INT FOREIGN KEY REFERENCES EVENEMENT(idEvent),
    idPersonne INT FOREIGN KEY REFERENCES CLIENT(idPersonne),
    PRIMARY KEY (idEvent,idPersonne)
);

=======
CREATE TABLE JOURNEE(
    idJournee INT,
    idFest INT,
    debut datetime,
    fin datetime,
    PRIMARY KEY (idJournee,idFest),
    FOREIGN KEY (idFest) references FESTIVAL(idFest)
);


CREATE TABLE LIEUX(
    idLieu INT,
    adresse VARCHAR(20),
    capacite INT
    PRIMARY KEY (idLieu)
);

CREATE TABLE CONCERT(
    idConcert INT,
    idEvent INT,
    estGratuit boolean,
    tpsInstalle INT,
    PRIMARY KEY (idConcert,idEvent),
    FOREIGN KEY (idEvent) references EVENEMENT(idEvent)
);

CREATE TABLE TYPEBILLET(
    idTypeBillet INT,
    nomType VARCHAR(20),
    PRIMARY KEY (idTypeBillet)
);

CREATE TABLE RESERVATION(
    idReservation INT,
    quantite INT,
    idPersonne INT,
    PRIMARY KEY (idReservation,idPersonne),
    FOREIGN KEY (idPersonne) references CLIENT(idPersonne)
);

CREATE TABLE BILLET(
    numBillet INT,
    prixBillet INT,
    idTypeBillet INT,
    idReservation INT,
    PRIMARY KEY (numBillet,idTypeBillet,idReservation),
    FOREIGN KEY (idTypeBillet) references TYPEBILLET(idTypeBillet),
    FOREIGN KEY (idReservation) references RESERVATION(idReservation)
);

CREATE TABLE GROUPE(
    idGroupe INT,
    descriptionGroupe VARCHAR(50),
    PRIMARY KEY (idGroupe)
);

CREATE TABLE LIEN(
    lien VARCHAR(50),
    idGroupe INT,
    PRIMARY KEY(lien,idGroupe),
    FOREIGN KEY (idGroupe) references GROUPE(idGroupe)
);

CREATE TABLE GENRE(
    idStyle INT,
    nomStyle VARCHAR(20),
    PRIMARY KEY(idStyle)
);

CREATE TABLE SOUS_GENRE(
    idSousGenre INT,
    nomSousGenre VARCHAR(20),
    idStyle INT,
    PRIMARY KEY(idSousGenre,idStyle),
    FOREIGN KEY (idStyle) references GENRE(idStyle)
<<<<<<< HEAD
)
>>>>>>> 781a15b (création de 10 table)
=======
);

CREATE TABLE HEBERGEMENT(
    idHebergement INT,
    nomHebergement VARCHAR(20),
    idFestival INT,
    nbPlaces INT,
    PRIMARY KEY(idHebergement,idFestival),
    FOREIGN KEY (idFestival) references FESTIVAL(idFestival)
);

CREATE TABLE ACCES(
    idJournee INT,
    numBillet INT,
    PRIMARY KEY(idJournee,numBillet),
    FOREIGN KEY(idJournee) references JOURNEE(idJournee),
    FOREIGN KEY(numBillet) references BILLET(numBillet)
);

CREATE TABLE GROUPEFAVORI(
    idPersonne INT,
    idGroupe INT,
    PRIMARY KEY(idPersonne,idGroupe),
    FOREIGN KEY(idPersonne) references PERSONNE(idPersonne),
    FOREIGN KEY(idGroupe) references GROUPE(idGroupe)
);

CREATE TABLE FAITPARTIE(
    idPersonne INT,
    idGroupe INT,
    PRIMARY KEY(idPersonne,idGroupe),
    FOREIGN KEY(idPersonne) references MUSICIEN(idPersonne),
    FOREIGN KEY(idGroupe) references GROUPE(idGroupe)
<<<<<<< HEAD
)
>>>>>>> c83b1f8 (creation des tables HEBERGEMENT, ACCES,GROUPEFAVORI,FAITPARTIE)
=======
);

CREATE TABLE APPARTIENT(
    idGroupe INT,
    idStyle INT,
    PRIMARY KEY(idStyle,idGroupe),
    FOREIGN KEY(idStyle) references GENRE(idStyle),
    FOREIGN KEY(idGroupe) references GROUPE(idGroupe)
);

CREATE TABLE HEBERGER(
    idGroupe INT,
    idHebergement INT,
    idFestival INT,
    debut datetime,
    fin datetime,
    PRIMARY KEY(idHebergement,idGroupe,idFestival),
    FOREIGN KEY(idHebergement) references HEBERGEMENT(idHebergement),
    FOREIGN KEY(idGroupe) references GROUPE(idGroupe),
    FOREIGN KEY(idFestival) references FESTIVAL(idFestival)
);
>>>>>>> af5582d (creation appartient, et heberger)
