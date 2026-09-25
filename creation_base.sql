CREATE TABLE FESTIVAL(
    idFest INT PRIMARY KEY,
    dateFest DATE,
    duree INT, -- en nombre journee
    idVille INT
);

CREATE TABLE JOURNEE(
    idJournee INT,
    idFest INT,
    debut datetime,
    fin datetime,
    PRIMARY KEY (idJournee,idFest),
    FOREIGN KEY (idFest) references FESTIVAL(idFest)
);

CREATE TABLE VILLE (
    idVille INT,
    nomVille VARCHAR(50),
    codePostal INT,
    PRIMARY KEY (idVille)
);

CREATE TABLE LIEUX(
    idLieu INT,
    idVille INT,
    adresse VARCHAR(40),
    capacite INT,
    PRIMARY KEY (idLieu, idVille),
    FOREIGN KEY (idVille) references VILLE(idVille)
);

CREATE TABLE EVENEMENT(
    idEvent INT,
    idJournee INT,
    idLieu INT,
    nomE VARCHAR(50),
    heureE TIME,
    duree TIME,
    estGratuit BOOLEAN,
    nbPersonnneMax INT,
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
    dDN DATE,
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
    descriptionGroupe VARCHAR(200),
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
    debut datetime,
    fin datetime,
    PRIMARY KEY(idHebergement, idGroupe),
    FOREIGN KEY(idHebergement) references HEBERGEMENT(idHebergement),
    FOREIGN KEY(idGroupe) references GROUPE(idGroupe)
);

CREATE TABLE BILLET(
    numBillet INT,
    prixBillet DECIMAL(6,2),
    idTypeBillet INT,
    UUID VARCHAR(36),
    estScannee BOOLEAN DEFAULT false,
    dateScan DATETIME DEFAULT NULL,
    statutBillet VARCHAR(10) DEFAULT NULL,
    dateAnnulation DATETIME DEFAULT NULL,
    PRIMARY KEY (numBillet),
    FOREIGN KEY (idTypeBillet) references TYPEBILLET(idTypeBillet)
);

CREATE TABLE RESERVATION(
    numBillet INT,
    idPersonne INT,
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

DELIMITER |

-- triggers pour verifier si un billet a deja un acces sinon on refuse
CREATE TRIGGER trigger_verif_acces_jour
BEFORE INSERT ON ACCES_JOUR
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM ACCES_FEST WHERE numBillet = NEW.numBillet)
    OR EXISTS (SELECT 1 FROM ACCES_EVENT WHERE numBillet = NEW.numBillet) THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'le billet a deja un acces';
    END IF;
END |

CREATE TRIGGER trigger_verif_acces_fest
BEFORE INSERT ON ACCES_FEST
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM ACCES_JOUR WHERE numBillet = NEW.numBillet)
    OR EXISTS (SELECT 1 FROM ACCES_EVENT WHERE numBillet = NEW.numBillet) THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'le billet a deja un acces';
    END IF;
END |

CREATE TRIGGER trigger_verif_acces_event
BEFORE INSERT ON ACCES_EVENT
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM ACCES_JOUR WHERE numBillet = NEW.numBillet)
    OR EXISTS (SELECT 1 FROM ACCES_FEST WHERE numBillet = NEW.numBillet) THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'le billet a deja un acces';
    END IF;
END |

--trigger pour verifier si la capacité du logement est suffisante pour le groupe

CREATE TRIGGER trigger_verif_capacite_hebergement
BEFORE INSERT ON HEBERGER
FOR EACH ROW
BEGIN
    IF (SELECT nbPlaces FROM HEBERGEMENT WHERE idHebergement = NEW.idHebergement) < (SELECT COUNT(*) FROM FAITPARTIE WHERE idGroupe = NEW.idGroupe) THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'l''hébergement n''a pas assez de capacité';
    END IF;
END |


-- trigger a faire pour la preinscription (limite)

-- trigger a faire pour l'emploi du temps d'un groupe (temps d'installation )

-- trigger a faire pour les horaires d'un evenement dans une journée (il ne dépasse pas)
DELIMITER ;

