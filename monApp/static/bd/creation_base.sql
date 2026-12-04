CREATE TABLE VILLE (
    idVille INT AUTO_INCREMENT,
    nomVille VARCHAR(50),
    codePostal INT,
    UNIQUE(nomVille, codePostal),
    PRIMARY KEY (idVille)
);

CREATE TABLE FESTIVAL(
    idFest INT PRIMARY KEY AUTO_INCREMENT,
    dateFest DATE UNIQUE,
    duree INT, -- en nombre journee
    idVille INT,
    FOREIGN KEY(idVille) REFERENCES VILLE(idVille)
);

CREATE TABLE JOURNEE(
    idJournee INT AUTO_INCREMENT,
    debut datetime,
    fin datetime,
    PRIMARY KEY (idJournee),
    CHECK (debut < fin)
);

CREATE TABLE LIEUX(
    idLieu INT AUTO_INCREMENT,
    idVille INT,
    adresse VARCHAR(40) UNIQUE,
    capacite INT,
    PRIMARY KEY (idLieu),
    FOREIGN KEY (idVille) references VILLE(idVille),
    CHECK (capacite > 0)
);

CREATE TABLE EVENEMENT(
    idEvent INT AUTO_INCREMENT,
    idLieu INT,
    nomE VARCHAR(50),
    heureE TIME,
    duree TIME,
    estGratuit BOOLEAN,
    nbPersonneMax INT,
    PRIMARY KEY (idEvent),  
    FOREIGN KEY (idLieu) REFERENCES LIEUX(idLieu),
    CHECK (heureE < '24:00:00' AND duree > '00:00:00')
);

CREATE TABLE CONCERT(
    idEvent INT,
    tpsInstalle TIME,
    tpsDemontage TIME,
    PRIMARY KEY (idEvent),
    FOREIGN KEY (idEvent) references EVENEMENT(idEvent) ON DELETE CASCADE
);

CREATE TABLE ACTIVITE(
    idEvent INT,
    PRIMARY KEY(idEvent),
    FOREIGN KEY (idEvent) REFERENCES EVENEMENT(idEvent) ON DELETE CASCADE
);

CREATE TABLE TYPEBILLET(
    idTypeBillet INT AUTO_INCREMENT,
    nomType VARCHAR(20),
    defautPrix DECIMAL(6,2) NOT NULL,
    PRIMARY KEY (idTypeBillet),
    CHECK (defautPrix >= 0)
);

CREATE TABLE PERSONNE(
    idPersonne INT AUTO_INCREMENT,
    prenomPersonne VARCHAR(20),
    nomPersonne VARCHAR(20),
    dDN DATE,
    adressePersonne VARCHAR(50),
    tel VARCHAR(13),
    PRIMARY KEY (idPersonne),
    CHECK (dDN < CURRENT_DATE())
);

CREATE TABLE CLIENT(
    idPersonne INT,
    PRIMARY KEY (idPersonne),
    FOREIGN KEY (idPersonne) REFERENCES PERSONNE(idPersonne) ON DELETE CASCADE
);

CREATE TABLE PERSONNEL(
    idPersonne INT,
    poste VARCHAR(30),
    PRIMARY KEY (idPersonne),
    FOREIGN KEY (idPersonne) REFERENCES PERSONNE(idPersonne) ON DELETE CASCADE
    
);

CREATE TABLE MUSICIEN(
    idPersonne INT,
    instrument VARCHAR(20),
    PRIMARY KEY (idPersonne),
    FOREIGN KEY (idPersonne) REFERENCES PERSONNE(idPersonne) ON DELETE CASCADE
    
);

CREATE TABLE GROUPE(
    idGroupe INT AUTO_INCREMENT,
    descriptionGroupe VARCHAR(500),
    nomGroupe VARCHAR(40),
    urlPhoto VARCHAR(200),
    PRIMARY KEY (idGroupe)
);

CREATE TABLE LIEN(
    lien VARCHAR(50),
    idGroupe INT,
    PRIMARY KEY(lien,idGroupe),
    FOREIGN KEY (idGroupe) references GROUPE(idGroupe) ON DELETE CASCADE
);

CREATE TABLE GENRE(
    idGenre INT AUTO_INCREMENT,
    nomGenre VARCHAR(20),
    PRIMARY KEY(idGenre)
);

CREATE TABLE HEBERGEMENT(
    idHebergement INT AUTO_INCREMENT,
    nomHebergement VARCHAR(20),
    nbPlaces INT,
    CHECK (nbPlaces > 0),
    PRIMARY KEY(idHebergement)
);

CREATE TABLE PREINSCRIPTION(
    idEvent INT,
    idPersonne INT,
    PRIMARY KEY (idEvent,idPersonne),
    FOREIGN KEY (idEvent) REFERENCES EVENEMENT(idEvent) ON DELETE CASCADE,
    FOREIGN KEY (idPersonne) REFERENCES CLIENT(idPersonne) ON DELETE CASCADE
);


CREATE TABLE GROUPEFAVORI(
    idPersonne INT,
    idGroupe INT,
    PRIMARY KEY(idPersonne,idGroupe),
    FOREIGN KEY(idPersonne) references PERSONNE(idPersonne) ON DELETE CASCADE,
    FOREIGN KEY(idGroupe) references GROUPE(idGroupe) ON DELETE CASCADE
);

CREATE TABLE FAITPARTIE(
    idPersonne INT,
    idGroupe INT,
    PRIMARY KEY(idPersonne,idGroupe),
    FOREIGN KEY(idPersonne) references MUSICIEN(idPersonne) ON DELETE CASCADE,
    FOREIGN KEY(idGroupe) references GROUPE(idGroupe) ON DELETE CASCADE
);

CREATE TABLE APPARTIENT(
    idConcert INT,
    idGenre INT,
    PRIMARY KEY(idGenre,idConcert),
    FOREIGN KEY(idGenre) references GENRE(idGenre) ON DELETE CASCADE,
    FOREIGN KEY(idConcert) references CONCERT(idEvent) ON DELETE CASCADE
);

CREATE TABLE HEBERGER(
    idGroupe INT,
    idHebergement INT,
    debutH datetime,
    fin datetime,
    PRIMARY KEY(idHebergement, idGroupe, debutH),
    FOREIGN KEY(idHebergement) references HEBERGEMENT(idHebergement),
    FOREIGN KEY(idGroupe) references GROUPE(idGroupe),
    CHECK (debutH < fin)
);

CREATE TABLE BILLET(
    numBillet INT AUTO_INCREMENT,
    prixBillet DECIMAL(6,2),
    idTypeBillet INT,
    UUID VARCHAR(36) UNIQUE,
    estScannee BOOLEAN DEFAULT false,
    dateScan DATETIME DEFAULT NULL,
    statutBillet VARCHAR(10) DEFAULT NULL,
    dateAnnulation DATETIME DEFAULT NULL,
    PRIMARY KEY (numBillet),
    FOREIGN KEY (idTypeBillet) references TYPEBILLET(idTypeBillet),
    CHECK (prixBillet IS NULL OR prixBillet >= 0)
);

CREATE TABLE RESERVATION(
    numBillet INT,
    idPersonne INT,
    PRIMARY KEY (idPersonne, numBillet),
    FOREIGN KEY (idPersonne) references CLIENT(idPersonne) ON DELETE CASCADE,
    FOREIGN KEY (numBillet) references BILLET(numBillet) ON DELETE CASCADE
);

CREATE TABLE ACCES_JOUR(
    idJournee INT,
    numBillet INT,
    PRIMARY KEY(idJournee,numBillet),
    FOREIGN KEY(idJournee) references JOURNEE(idJournee) ON DELETE CASCADE,
    FOREIGN KEY(numBillet) references BILLET(numBillet) ON DELETE CASCADE
);

CREATE TABLE ACCES_FEST(
    idFest INT,
    numBillet INT,
    PRIMARY KEY(idFest,numBillet),
    FOREIGN KEY(idFest) references FESTIVAL(idFest) ON DELETE CASCADE,
    FOREIGN KEY(numBillet) references BILLET(numBillet) ON DELETE CASCADE
);

CREATE TABLE ACCES_EVENT(
    idEvent INT,
    numBillet INT,
    PRIMARY KEY(idEvent,numBillet),
    FOREIGN KEY(idEvent) references EVENEMENT(idEvent) ON DELETE CASCADE,
    FOREIGN KEY(numBillet) references BILLET(numBillet) ON DELETE CASCADE
);

CREATE TABLE PARTICIPE(
    idGroupe INT,
    idEvent INT,
    PRIMARY KEY(idGroupe, idEvent),
    FOREIGN KEY(idGroupe) references GROUPE(idGroupe) ON DELETE CASCADE,
    FOREIGN KEY(idEvent) references EVENEMENT(idEvent) ON DELETE CASCADE
);

CREATE TABLE SEDEROULE(
    idJournee INT,
    idEvent INT,
    PRIMARY KEY(idJournee, idEvent),
    FOREIGN KEY(idJournee) references JOURNEE(idJournee) ON DELETE CASCADE,
    FOREIGN KEY(idEvent) references EVENEMENT(idEvent) ON DELETE CASCADE
);

CREATE TABLE ESTPROGRAMMEE(
    idJournee INT,
    idFest INT,
    PRIMARY KEY(idJournee, idFest),
    FOREIGN KEY(idJournee) references JOURNEE(idJournee) ON DELETE CASCADE,
    FOREIGN KEY(idFest) references FESTIVAL(idFest) ON DELETE CASCADE
);

CREATE TABLE ESTSITUE(
    idHebergement INT,
    idFest INT,
    PRIMARY KEY(idHebergement, idFest),
    FOREIGN KEY(idHebergement) references HEBERGEMENT(idHebergement) ON DELETE CASCADE,
    FOREIGN KEY(idFest) references FESTIVAL(idFest) ON DELETE CASCADE
);

CREATE TABLE PRESENCE(
    idGroupe INT,
    idJournee INT,
    arrivee TIME,
    depart TIME,
    PRIMARY KEY(idGroupe, idJournee),
    FOREIGN KEY(idGroupe) references GROUPE(idGroupe) ON DELETE CASCADE,
    FOREIGN KEY(idJournee) references JOURNEE(idJournee) ON DELETE CASCADE
);

CREATE TABLE AIME(
    idPersonne INT,
    idGenre INT,
    note TINYINT NOT NULL,
    PRIMARY KEY(idPersonne, idGenre),
    FOREIGN KEY(idPersonne) references PERSONNE(idPersonne) ON DELETE CASCADE,
    FOREIGN KEY(idGenre) references GENRE(idGenre) ON DELETE CASCADE
);

CREATE TABLE EST_SOUS_GENRE(
    idGenre INT,
    idGenre_parent INT,
    PRIMARY KEY(idGenre, idGenre_parent),
    FOREIGN KEY(idGenre) references GENRE(idGenre) ON DELETE CASCADE,
    FOREIGN KEY(idGenre_parent) references GENRE(idGenre) ON DELETE CASCADE
);

CREATE TABLE CONNEXION(
    identifiant VARCHAR(30),
    motDePasse VARCHAR(255),
    typeUtilisateur VARCHAR(10),
    PRIMARY KEY(identifiant)
);

CREATE TABLE COMPTEAPPARTIENT(
    identifiantConnexion VARCHAR(30),
    identifiantPersonne INT,
    PRIMARY KEY(identifiantConnexion, identifiantPersonne),
    FOREIGN KEY(identifiantConnexion) references CONNEXION(identifiant) ON DELETE CASCADE,
    FOREIGN KEY(identifiantPersonne) references PERSONNE(idPersonne) ON DELETE CASCADE
);

ALTER TABLE TYPEBILLET ADD COLUMN defautPrix DECIMAL(6,2) NOT NULL DEFAULT 0;

UPDATE TYPEBILLET SET defautPrix = 40.00 WHERE nomType = 'journee';
UPDATE TYPEBILLET SET defautPrix = 10.00 WHERE nomType = 'evenement';
UPDATE TYPEBILLET SET defautPrix = 90.00 WHERE nomType = 'festival';

SELECT * FROM TYPEBILLET;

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

-- trigger pour verifier si la capacité du logement est suffisante pour le groupe

CREATE TRIGGER trigger_verif_capacite_hebergement
BEFORE INSERT ON HEBERGER
FOR EACH ROW
BEGIN
    DECLARE placesPrises INT;
    DECLARE placeNouveauGroupe INT;
    DECLARE placeHebergement INT;

    -- recupere les places prises pendant la periode
    SELECT IFNULL(COUNT(idPersonne), 0) INTO placesPrises FROM HEBERGER 
    NATURAL JOIN FAITPARTIE 
    WHERE idHebergement = NEW.idHebergement 
    AND ((NEW.debutH BETWEEN debutH AND fin) 
    OR (NEW.fin BETWEEN debutH AND fin) 
    OR (debutH BETWEEN NEW.debutH AND NEW.fin));
    
    -- recupere la place que prendrai le nouveau groupe
    SELECT COUNT(*) INTO placeNouveauGroupe FROM FAITPARTIE 
    WHERE idGroupe = NEW.idGroupe;

    -- recupere la place totale du logement
    SELECT nbPlaces INTO placeHebergement FROM HEBERGEMENT 
    WHERE idHebergement = NEW.idHebergement;

    -- verifie si la capacité totale du logement suffit pour le groupe
    IF placeHebergement < placeNouveauGroupe THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'l''hébergement n''a pas assez de capacité pour le groupe';
    END IF;

    -- verifie si il y a assez de place dans le logement pour le nouveau groupe en comptant les anciens
    IF placesPrises + placeNouveauGroupe > placeHebergement THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'l''hébergement n''a pas assez de capacité pour le groupe';
    END IF;
END |


-- trigger pour la preinscription (limite)

CREATE TRIGGER trigger_verif_capacite_event
BEFORE INSERT ON PREINSCRIPTION
FOR EACH ROW
BEGIN
    DECLARE quantiteInscrite INT;
    DECLARE quantiteMaxEvent INT;

    -- recupere la quantite de personne inscrite a l'evenement
    SELECT IFNULL(count(idPersonne), 0) INTO quantiteInscrite FROM PREINSCRIPTION 
    WHERE idEvent = NEW.idEvent;

    -- recupere la capacité max de l'evenement
    SELECT nbPersonneMax INTO quantiteMaxEvent FROM EVENEMENT 
    WHERE idEvent = NEW.idEvent;

    IF quantiteInscrite + 1 > quantiteMaxEvent THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'l''evenement est déjà complet';
    END IF;

END |

-- trigger de verification pour l'emploi du temps d'un groupe (temps d'installation )
CREATE TRIGGER trigger_verif_temps_concert
BEFORE INSERT ON PARTICIPE 
FOR EACH ROW
BEGIN
    DECLARE tempsInstallation TIME;
    DECLARE tempsDemontage TIME;
    DECLARE finDernierConcertGroupe DATETIME;
    DECLARE debutConcertPrevu DATETIME;

    -- recupere le temps d'installation d'un concert si la requete ne renvoie pas de temps d'installation, par exemple pour une activité alors il est a 00:00 (on utilise max() pour optenir un NULL au lieu d'un empty set)
    SELECT IFNULL(max(tpsInstalle), '00:00:00') INTO tempsInstallation FROM CONCERT 
    WHERE idEvent = NEW.idEvent;

    -- recupere le temps de démontage d'un concert si la requete ne renvoie pas de temps de démontage, par exemple pour une activité alors il est a 00:00 (on utilise max() pour optenir un NULL au lieu d'un empty set)
    SELECT IFNULL(max(tpsDemontage), '00:00:00') INTO tempsDemontage FROM CONCERT 
    WHERE idEvent = NEW.idEvent;

    -- recupere l'heure du concert prévu
    SELECT ADDTIME(DATE(debut), heureE) INTO debutConcertPrevu FROM EVENEMENT NATURAL JOIN SEDEROULE NATURAL JOIN JOURNEE 
    WHERE idEvent = NEW.idEvent; 


    -- recupere l'heure et le jour du dernier concert du groupe qui a lieu avant le concert prévu
    SELECT max(ADDTIME(DATE(debut), ADDTIME(heureE, duree))) INTO finDernierConcertGroupe 
    FROM EVENEMENT NATURAL JOIN PARTICIPE NATURAL JOIN SEDEROULE NATURAL JOIN JOURNEE
    WHERE idGroupe = NEW.idGroupe AND ADDTIME(DATE(debut), ADDTIME(heureE, duree)) < debutConcertPrevu;
    
    -- on verifie si ils ont assez de temps (si finDernierConcertGroupe est NULL alors le groupe n'a pas eu de concert recements donc ils auront forcement le temps)
    IF ADDTIME(ADDTIME(finDernierConcertGroupe, tempsDemontage), tempsInstallation) > debutConcertPrevu AND finDernierConcertGroupe IS NOT NULL THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'les artistes n''auront pas assez de temps pour s''installer';
    END IF;


END |

--verifie que la capacité d'un lieu est supérieur ou égal au nombre de personne inscris à un évenement dans le lieux dit.
CREATE TRIGGER trigger_verif_capacite_max_lieu
BEFORE INSERT ON EVENEMENT
FOR EACH ROW
BEGIN
    DECLARE capLieu INT;
    SELECT capacite INTO capLieu FROM LIEUX WHERE idLieu = NEW.idLieu;
    IF NEW.nbPersonneMax > capLieu THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'nbPersonneMax depasse la capacite du lieu';
    END IF;
END |

-- trigger pour les horaires d'un evenement dans une journée (il ne dépasse pas)
CREATE TRIGGER trigger_verif_chevauchement_evenement
BEFORE INSERT ON SEDEROULE
FOR EACH ROW
BEGIN
    DECLARE lieuNouveau INT;
    DECLARE debutPrevuNouveau DATETIME;
    DECLARE dureeNouveau TIME;
    DECLARE installeNouveau TIME;
    DECLARE demontageNouveau TIME;
    DECLARE debutReelNouveau DATETIME;
    DECLARE finReelleNouvelle DATETIME;
    DECLARE nbChevauchements INT;

    SELECT e.idLieu,
           ADDTIME(DATE(j.debut), e.heureE),
           e.duree,
           IFNULL(c.tpsInstalle, '00:00:00'),
           IFNULL(c.tpsDemontage, '00:00:00')
    INTO lieuNouveau, debutPrevuNouveau, dureeNouveau, installeNouveau, demontageNouveau
    FROM EVENEMENT e
    JOIN JOURNEE j ON j.idJournee = NEW.idJournee
    LEFT JOIN CONCERT c ON c.idEvent = e.idEvent
    WHERE e.idEvent = NEW.idEvent;

    SET debutReelNouveau = SUBTIME(debutPrevuNouveau, installeNouveau);
    SET finReelleNouvelle = ADDTIME(ADDTIME(debutPrevuNouveau, dureeNouveau), demontageNouveau);

    SELECT COUNT(*)
    INTO nbChevauchements
    FROM SEDEROULE s
    JOIN EVENEMENT e ON e.idEvent = s.idEvent
    JOIN JOURNEE j ON j.idJournee = s.idJournee
    LEFT JOIN CONCERT c ON c.idEvent = e.idEvent
    WHERE s.idJournee = NEW.idJournee
      AND s.idEvent <> NEW.idEvent
      AND e.idLieu = lieuNouveau
      AND debutReelNouveau < ADDTIME(ADDTIME(ADDTIME(DATE(j.debut), e.heureE), e.duree), IFNULL(c.tpsDemontage, '00:00:00'))
      AND finReelleNouvelle > SUBTIME(ADDTIME(DATE(j.debut), e.heureE), IFNULL(c.tpsInstalle, '00:00:00'));

    IF nbChevauchements > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Chevauchement détecté au même lieu (horaires, installation ou démontage)';
    END IF;
END |

DELIMITER ;