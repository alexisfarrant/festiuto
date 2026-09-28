DROP TABLE IF EXISTS ACCES_EVENT;
DROP TABLE IF EXISTS ACCES_FEST;
DROP TABLE IF EXISTS ACCES_JOUR;
DROP TABLE IF EXISTS RESERVATION;
DROP TABLE IF EXISTS BILLET;
DROP TABLE IF EXISTS TYPEBILLET;
DROP TABLE IF EXISTS HEBERGER;
DROP TABLE IF EXISTS HEBERGEMENT;
DROP TABLE IF EXISTS APPARTIENT;
DROP TABLE IF EXISTS FAITPARTIE;
DROP TABLE IF EXISTS GROUPEFAVORI;
DROP TABLE IF EXISTS PREINSCRIPTION;
DROP TABLE IF EXISTS CONCERT;
DROP TABLE IF EXISTS ACTIVITE;
DROP TABLE IF EXISTS EVENEMENT;
DROP TABLE IF EXISTS LIEUX;
DROP TABLE IF EXISTS JOURNEE;
DROP TABLE IF EXISTS LIEN;
DROP TABLE IF EXISTS GROUPE;
DROP TABLE IF EXISTS SOUS_GENRE;
DROP TABLE IF EXISTS GENRE_MUSICAL;
DROP TABLE IF EXISTS CLIENT;
DROP TABLE IF EXISTS MUSICIEN;
DROP TABLE IF EXISTS PERSONNEL;
DROP TABLE IF EXISTS PERSONNE;
DROP TABLE IF EXISTS FESTIVAL;

CREATE TABLE FESTIVAL(
    idFest INT PRIMARY KEY,
    dateFest DATE,
    duree INT, -- en nombre journee
    ville VARCHAR(50)
);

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
    adresse VARCHAR(40),
    capacite INT,
    PRIMARY KEY (idLieu)
);

CREATE TABLE EVENEMENT(
    idEvent INT,
    idJournee INT,
    idLieu INT,
    nomE VARCHAR(50),
    heureE TIME, -- check que l'heure est < 24
    duree TIME,
    estGratuit BOOLEAN,
    nbPersonnneMax INT, -- trigger que le nb de personne max est inférieur ou égale à la capacité du lieux
    PRIMARY KEY (idEvent),  
    FOREIGN KEY (idJournee) REFERENCES JOURNEE(idJournee),
    FOREIGN KEY (idLieu) REFERENCES LIEUX(idLieu)
);

CREATE TABLE CONCERT(
    idEvent INT,
    tpsInstalle TIME,
    PRIMARY KEY (idEvent),
    FOREIGN KEY (idEvent) references EVENEMENT(idEvent)
);

CREATE TABLE ACTIVITE(
    idEvent INT,
    PRIMARY KEY(idEvent),
    FOREIGN KEY (idEvent) REFERENCES EVENEMENT(idEvent)
);

CREATE TABLE TYPEBILLET(
    idTypeBillet INT,
    nomType VARCHAR(20),
    PRIMARY KEY (idTypeBillet)
);

CREATE TABLE PERSONNE(
    idPersonne INT,
    prenomPersonne VARCHAR(20),
    nomPersonne VARCHAR(20),
    dDN DATE, -- check la personne est bien née avant la date actuelle
    adressePersonne VARCHAR(50),
    tel VARCHAR(13), -- on stocke le pays du numero (+33 pour la france)
    PRIMARY KEY (idPersonne)
);

CREATE TABLE CLIENT(
    idPersonne INT,
    PRIMARY KEY (idPersonne),
    FOREIGN KEY (idPersonne) REFERENCES PERSONNE(idPersonne)
);

CREATE TABLE PERSONNEL(
    idPersonne INT,
    poste VARCHAR(30),
    PRIMARY KEY (idPersonne),
    FOREIGN KEY (idPersonne) REFERENCES PERSONNE(idPersonne)
    
);

CREATE TABLE MUSICIEN(
    idPersonne INT,
    instrument VARCHAR(20),
    PRIMARY KEY (idPersonne),
    FOREIGN KEY (idPersonne) REFERENCES PERSONNE(idPersonne)
    
);

CREATE TABLE GROUPE(
    idGroupe INT,
    descriptionGroupe VARCHAR(50),
    nomGroupe VARCHAR(40),
    PRIMARY KEY (idGroupe)
);

CREATE TABLE LIEN(
    lien VARCHAR(50),
    idGroupe INT,
    PRIMARY KEY(lien,idGroupe),
    FOREIGN KEY (idGroupe) references GROUPE(idGroupe)
);

CREATE TABLE GENRE_MUSICAL(
    idStyle INT,
    nomStyle VARCHAR(20),
    PRIMARY KEY(idStyle)
);

CREATE TABLE SOUS_GENRE(
    idSousGenre INT,
    nomSousGenre VARCHAR(20),
    idStyle INT,
    PRIMARY KEY(idSousGenre,idStyle),
    FOREIGN KEY (idStyle) references GENRE_MUSICAL(idStyle)
);

CREATE TABLE HEBERGEMENT(
    idHebergement INT,
    nomHebergement VARCHAR(20),
    idFest INT,
    nbPlaces INT,
    PRIMARY KEY(idHebergement,idFest),
    FOREIGN KEY (idFest) references FESTIVAL(idFest)
);

CREATE TABLE PREINSCRIPTION(
    idEvent INT,
    idPersonne INT,
    PRIMARY KEY (idEvent,idPersonne),
    FOREIGN KEY (idEvent) REFERENCES EVENEMENT(idEvent),
    FOREIGN KEY (idPersonne) REFERENCES CLIENT(idPersonne)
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
);

CREATE TABLE APPARTIENT(
    idGroupe INT,
    idStyle INT,
    PRIMARY KEY(idStyle,idGroupe),
    FOREIGN KEY(idStyle) references GENRE_MUSICAL(idStyle),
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
    FOREIGN KEY(idFestival) references FESTIVAL(idFest)
);

CREATE TABLE BILLET(
    numBillet INT,
    prixBillet DECIMAL(6,2),
    idTypeBillet INT,
    PRIMARY KEY (numBillet,idTypeBillet),
    FOREIGN KEY (idTypeBillet) references TYPEBILLET(idTypeBillet)
);

CREATE TABLE RESERVATION(
    numBillet INT,
    idPersonne INT,
    quantite INT,
    PRIMARY KEY (idPersonne, numBillet),
    FOREIGN KEY (idPersonne) references CLIENT(idPersonne),
    FOREIGN KEY (numBillet) references BILLET(numBillet)
);

CREATE TABLE ACCES_JOUR(
    idJournee INT,
    numBillet INT,
    PRIMARY KEY(idJournee,numBillet),
    FOREIGN KEY(idJournee) references JOURNEE(idJournee),
    FOREIGN KEY(numBillet) references BILLET(numBillet)
);

CREATE TABLE ACCES_FEST(
    idFest INT,
    numBillet INT,
    PRIMARY KEY(idFest,numBillet),
    FOREIGN KEY(idFest) references FESTIVAL(idFest),
    FOREIGN KEY(numBillet) references BILLET(numBillet)
);

CREATE TABLE ACCES_EVENT(
    idEvent INT,
    numBillet Int,
    PRIMARY KEY(idEvent,numBillet),
    FOREIGN KEY(idEvent) references EVENEMENT(idEvent),
    FOREIGN KEY(numBillet) references BILLET(numBillet)
);