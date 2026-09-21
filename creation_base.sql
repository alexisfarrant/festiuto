CREATE TABLE JOURNEE(
    idJournee INT,
    idFest INT,
    debut datetime,
    fin datetime,
    PRIMARY KEY (idJournee,idFest),
    FOREIGN KEY (idFest) references FESTIVAL(idFest)
)


CREATE TABLE LIEUX(
    idLieu INT,
    adresse VARCHAR(20),
    capacite INT
    PRIMARY KEY (idLieu)
)

CREATE TABLE CONCERT(
    idConcert INT,
    idEvent INT,
    estGratuit boolean,
    tpsInstalle INT,
    PRIMARY KEY (idConcert,idEvent),
    FOREIGN KEY (idEvent) references EVENEMENT(idEvent)
)

CREATE TABLE TYPEBILLET(
    idTypeBillet INT,
    nomType VARCHAR(20),
    PRIMARY KEY (idTypeBillet)
)

CREATE TABLE RESERVATION(
    idReservation INT,
    quantite INT,
    idPersonne INT,
    PRIMARY KEY (idReservation,idPersonne),
    FOREIGN KEY (idPersonne) references CLIENT(idPersonne)
)

CREATE TABLE BILLET(
    numBillet INT,
    prixBillet INT,
    idTypeBillet INT,
    idReservation INT,
    PRIMARY KEY (numBillet,idTypeBillet,idReservation),
    FOREIGN KEY (idTypeBillet) references TYPEBILLET(idTypeBillet),
    FOREIGN KEY (idReservation) references RESERVATION(idReservation)
)

CREATE TABLE GROUPE(
    idGroupe INT,
    descriptionGroupe VARCHAR(50),
    PRIMARY KEY (idGroupe)
)

CREATE TABLE LIEN(
    lien VARCHAR(50),
    idGroupe INT,
    PRIMARY KEY(lien,idGroupe),
    FOREIGN KEY (idGroupe) references GROUPE(idGroupe)
)

CREATE TABLE GENRE(
    idStyle INT,
    nomStyle VARCHAR(20),
    PRIMARY KEY(idStyle)
)

CREATE TABLE SOUS_GENRE(
    idSousGenre INT,
    nomSousGenre VARCHAR(20),
    idStyle INT,
    PRIMARY KEY(idSousGenre,idStyle),
    FOREIGN KEY (idStyle) references GENRE(idStyle)
)