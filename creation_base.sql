CREATE TABLE FESTIVAL(
    idFest INT PRIMARY KEY,
    dateFest DATE,
    duree INT, -- en nombre journee
    idVille INT
);

CREATE TABLE JOURNEE(
    idJournee INT,
    debut datetime,
    fin datetime,
    PRIMARY KEY (idJournee)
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
    PRIMARY KEY (idLieu),
    FOREIGN KEY (idVille) references VILLE(idVille)
);

CREATE TABLE EVENEMENT(
    idEvent INT,
    idLieu INT,
    nomE VARCHAR(50),
    heureE TIME, -- check que l'heure est < 24
    duree TIME,
    estGratuit BOOLEAN,
    nbPersonnneMax INT, -- trigger que le nb de personne max est inférieur ou égale à la capacité du lieux
    PRIMARY KEY (idEvent),  
    FOREIGN KEY (idLieu) REFERENCES LIEUX(idLieu)
);

CREATE TABLE CONCERT(
    idEvent INT,
    tpsInstalle TIME,
    tpsDemontage TIME,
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
    descriptionGroupe VARCHAR(200),
    nomGroupe VARCHAR(40),
    urlPhoto VARCHAR(60),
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
    nbPlaces INT,
    PRIMARY KEY(idHebergement)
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
    debutH datetime,
    fin datetime,
    PRIMARY KEY(idHebergement, idGroupe, debutH, fin),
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
    numBillet INT,
    PRIMARY KEY(idEvent,numBillet),
    FOREIGN KEY(idEvent) references EVENEMENT(idEvent),
    FOREIGN KEY(numBillet) references BILLET(numBillet)
);

CREATE TABLE PARTICIPE(
    idGroupe INT,
    idEvent INT,
    PRIMARY KEY(idGroupe, idEvent),
    FOREIGN KEY(idGroupe) references GROUPE(idGroupe),
    FOREIGN KEY(idEvent) references EVENEMENT(idEvent)
);

CREATE TABLE SEDEROULE(
    idJournee INT,
    idEvent INT,
    PRIMARY KEY(idJournee, idEvent),
    FOREIGN KEY(idJournee) references JOURNEE(idJournee),
    FOREIGN KEY(idEvent) references EVENEMENT(idEvent)
);

CREATE TABLE ESTPROGRAMMEE(
    idJournee INT,
    idFest INT,
    PRIMARY KEY(idJournee, idFest),
    FOREIGN KEY(idJournee) references JOURNEE(idJournee),
    FOREIGN KEY(idFest) references FESTIVAL(idFest)
);

CREATE TABLE ESTSITUE(
    idHebergement INT,
    idFest INT,
    PRIMARY KEY(idHebergement, idFest),
    FOREIGN KEY(idHebergement) references HEBERGEMENT(idHebergement),
    FOREIGN KEY(idFest) references FESTIVAL(idFest)
);

CREATE TABLE PRESENCE(
    idGroupe INT,
    idJournee INT,
    arrivee TIME,
    depart TIME,
    PRIMARY KEY(idGroupe, idJournee),
    FOREIGN KEY(idGroupe) references GROUPE(idGroupe),
    FOREIGN KEY(idJournee) references JOURNEE(idJournee)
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
    SELECT nbPersonnneMax INTO quantiteMaxEvent FROM EVENEMENT 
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
    DECLARE finDernierConcer-- insertion fait par nous

INSERT INTO VILLE (idVille, nomVille, codePostal)
VALUES (1, 'Orléans', 45000);

INSERT INTO FESTIVAL (idFest, dateFest, duree, idVille) 
VALUES (1, '2027-09-04', 2, 1);



INSERT INTO JOURNEE (idJournee, debut, fin)
VALUES (1, '2027-09-04 8:00:00', '2027-09-05 2:00:00');

INSERT INTO LIEUX (idLieu, idVille, adresse, capacite)
VALUES (1, 1, '16 rue d''Issoudun', 1000);

INSERT INTO EVENEMENT (idEvent, idLieu, nomE, heureE, duree, estGratuit, nbPersonnneMax)
VALUES (1, 1, 'Fête d''ouverture du festival', '8:15:00', '1:00:00', true, 1000),
    (2, 1, "activité pâte a modelé", '9:30:00', '1:30:00', false, 50);


INSERT INTO CONCERT (idEvent, tpsInstalle, tpsDemontage)
VALUES (1, '1:12:00', '0:30:00');

INSERT INTO ACTIVITE (idEvent)
VALUES (2);

INSERT INTO TYPEBILLET (idTypeBillet, nomType)
VALUES (1, 'journee'),
    (2, 'evenement'),
    (3, 'festival');

INSERT INTO PERSONNE (idPersonne, prenomPersonne, nomPersonne, dDN, adressePersonne, tel)
VALUES (1, 'Alexis', 'Farrant', '2007-09-03', '3 rue de vendôme, 45000 Orléans', '+330645527247'),
    (2, 'Bob', 'lebricoleur', '2010-04-12', '23 rue d''Issoudun, 45067 Orléans', '+330615231795'),
    (3, 'Mickael', 'Jackson', '1958-08-29', '40 rue d''Issoudun, 45067 Orléans', '+330701234534');

INSERT INTO CLIENT (idPersonne)
VALUES (1);

INSERT INTO PERSONNEL (idPersonne, poste)
VALUES (2, 'organisateur');

INSERT INTO MUSICIEN (idPersonne, instrument)
VALUES (3, 'voix');

INSERT INTO GROUPE (idGroupe, descriptionGroupe, nomGroupe, urlPhoto)
VALUES (1, 'groupe de mickael jackson', 'jackson', 'lien photo');

INSERT INTO LIEN (lien, idGroupe)
VALUES ('https://youtu.be/SDDC-QdOR14?si=oOBlNIafZHZfoQgE', 1);

INSERT INTO GENRE_MUSICAL (idStyle, nomStyle)
VALUES (1, 'pop');

INSERT INTO SOUS_GENRE (idSousGenre, nomSousGenre, idStyle)
VALUES (1, 'synthpop', 1);

INSERT INTO HEBERGEMENT (idHebergement, nomHebergement, nbPlaces)
VALUES (1, 'chambre de luxe', 2);

INSERT INTO PREINSCRIPTION (idEvent, idPersonne)
VALUES (1, 1);

INSERT INTO GROUPEFAVORI (idPersonne, idGroupe)
VALUES (1, 1);

INSERT INTO FAITPARTIE (idPersonne, idGroupe)
VALUES (3, 1);

INSERT INTO APPARTIENT (idGroupe, idStyle)
VALUES (1, 1);

INSERT INTO HEBERGER (idGroupe, idHebergement, debutH, fin)
VALUES (1, 1, '2027-09-04 8:00:00', '2027-09-05 8:00:00');

INSERT INTO BILLET (numBillet, prixBillet, idTypeBillet, UUID)
VALUES (1, 100.00, 3, 'f47ac10b-58cc-4372-a567-0e02b2c3d479'),
        (2, 50.00, 1, '6c71b5a2-94b2-4d7a-b5e1-8890cf2c35a6'),
        (3, 10.00, 2, 'a8f3e5c1-2d4b-47e9-a1b8-6c3d5e2f7b40');

INSERT INTO RESERVATION (numBillet, idPersonne)
VALUES (1, 1);

INSERT INTO ACCES_JOUR (idJournee, numBillet)
VALUES (1, 2);

INSERT INTO ACCES_FEST (idFest, numBillet)
VALUES (1, 1);

INSERT INTO ACCES_EVENT (idEvent, numBillet)
VALUES (2, 3);

INSERT INTO PARTICIPE (idGroupe, idEvent)
VALUES (1, 1);

INSERT INTO SEDEROULE (idJournee, idEvent)
VALUES (1, 1),
    (1, 2);

INSERT INTO ESTPROGRAMMEE (idJournee, idFest)
VALUES (1, 1);

INSERT INTO ESTSITUE (idHebergement, idFest)
VALUES (1, 1);

INSERT INTO PRESENCE (idGroupe, idJournee, arrivee, depart)
VALUES (1, 1, '8:00:00', '18:00:00');

-- fin des insertions fait par nous

-- =================================================================
-- 1. DONNÉES COMPLÉMENTAIRES (Scénarios nominaux)
-- =================================================================

-- Ajout d'une seconde ville et d'un lieu
INSERT INTO VILLE (idVille, nomVille, codePostal)
VALUES (2, 'Tours', 37000);

INSERT INTO LIEUX (idLieu, idVille, adresse, capacite)
VALUES (2, 1, 'Scène extérieure, Parc Pasteur', 5000);

-- Ajout d'une 2ème journée au festival
INSERT INTO JOURNEE (idJournee, debut, fin)
VALUES (2, '2027-09-05 08:00:00', '2027-09-06 02:00:00');

INSERT INTO ESTPROGRAMMEE (idJournee, idFest)
VALUES (2, 1);

-- Ajout de personnes, clients et musiciens
INSERT INTO PERSONNE (idPersonne, prenomPersonne, nomPersonne, dDN, adressePersonne, tel)
VALUES 
    (4, 'Alice', 'Martin', '1995-12-15', '10 rue Jeanne d''Arc, 45000 Orléans', '+330611223344'),
    (5, 'Charlie', 'Dupont', '1988-03-22', '5 avenue de Paris, 45000 Orléans', '+330655667788'),
    (6, 'David', 'Gilmour', '1946-03-06', 'London Street, UK', '+441234567890');

INSERT INTO CLIENT (idPersonne)
VALUES (4), (5);

INSERT INTO MUSICIEN (idPersonne, instrument)
VALUES (6, 'Guitare');

-- Ajout d'un groupe (2 membres)
INSERT INTO GROUPE (idGroupe, descriptionGroupe, nomGroupe, urlPhoto)
VALUES (2, 'Groupe de rock légendaire', 'Pink Floyd', 'http://example.com/pf.jpg');

INSERT INTO FAITPARTIE (idPersonne, idGroupe)
VALUES (6, 2), (3, 2); -- Mickael et David font partie de Pink Floyd (2 membres)

-- Ajout d'hébergements
INSERT INTO HEBERGEMENT (idHebergement, nomHebergement, nbPlaces)
VALUES 
    (2, 'Hôtel du Centre', 1), -- Petit hébergement (1 place max)
    (3, 'Camping Festival', 10);

INSERT INTO ESTSITUE (idHebergement, idFest)
VALUES (2, 1), (3, 1);

-- Hebergement valide pour Pink Floyd (2 places occupées sur 10)
INSERT INTO HEBERGER (idGroupe, idHebergement, debutH, fin)
VALUES (2, 3, '2027-09-04 12:00:00', '2027-09-06 12:00:00');

-- Événement VIP très restreint (max 2 personnes)
INSERT INTO EVENEMENT (idEvent, idLieu, nomE, heureE, duree, estGratuit, nbPersonnneMax)
VALUES (3, 2, 'Masterclass Guitare VIP', '14:00:00', '02:00:00', false, 2);

INSERT INTO ACTIVITE (idEvent) VALUES (3);

INSERT INTO SEDEROULE (idJournee, idEvent)
VALUES (2, 3); -- Le jour 2 de 14h à 16h (valide)

-- Billets supplémentaires
INSERT INTO BILLET (numBillet, prixBillet, idTypeBillet, UUID)
VALUES 
    (4, 30.00, 1, 'b2c3d4e5-6f7a-8b9c-0d1e-2f3a4b5c6d7e'),
    (5, 30.00, 1, 'c3d4e5f6-7a8b-9c0d-1e2f-3a4b5c6d7e8f');

INSERT INTO RESERVATION (numBillet, idPersonne)
VALUES (4, 4), (5, 5);


-- =================================================================
-- 2. TESTS DES TRIGGERS (Requêtes qui DOIVENT échouer)
-- =================================================================

-- TEST TRIGGER 1 : Billet déjà attribué
-- Le billet 1 possède déjà un ACCES_FEST, cette insertion doit renvoyer une erreur.
-- INSERT INTO ACCES_JOUR (idJournee, numBillet) VALUES (1, 1);


-- TEST TRIGGER 2 : Capacité d'hébergement insuffisante
-- Le groupe 2 compte 2 musiciens. L'hébergement 2 n'a qu'une seule place disponible.
-- INSERT INTO HEBERGER (idGroupe, idHebergement, debutH, fin) 
-- VALUES (2, 2, '2027-09-04 12:00:00', '2027-09-05 12:00:00');


-- TEST TRIGGER 3 : Préinscription au-delà de la capacité max de l'événement
-- L'événement 3 est limité à 2 personnes.
INSERT INTO PREINSCRIPTION (idEvent, idPersonne) VALUES (3, 1); -- 1/2
INSERT INTO PREINSCRIPTION (idEvent, idPersonne) VALUES (3, 4); -- 2/2 (Complet)
-- La 3ème préinscription ci-dessous doit déclencher l'erreur 'l''evenement est déjà complet' :
-- INSERT INTO PREINSCRIPTION (idEvent, idPersonne) VALUES (3, 5);


-- TEST TRIGGER 4 : Événement qui déborde des horaires de la journée
-- La journée 1 finit à 02:00:00 (le 05/09). Créons un événement qui dépasse cette fin.
INSERT INTO EVENEMENT (idEvent, idLieu, nomE, heureE, duree, estGratuit, nbPersonnneMax)
VALUES (4, 1, 'After Late Night', '23:00:00', '04:00:00', true, 100); -- Finit à 03:00 (soit +1h après la journée)

-- Cette association doit échouer avec l'erreur 'l''evenement dure plus longtemps que la journée' :
-- INSERT INTO SEDEROULE (idJournee, idEvent) VALUES (1, 4);

-- =================================================================
-- 1. EXTENSION DES DONNÉES DE BASE (Données valides)
-- =================================================================

-- Villes & Lieux supplémentaires
INSERT INTO VILLE (idVille, nomVille, codePostal) VALUES 
(2, 'Tours', 37000),
(3, 'Blois', 41000);

INSERT INTO LIEUX (idLieu, idVille, adresse, capacite) VALUES 
(2, 1, 'Scène Pasteur, Parc Pasteur', 5000),
(3, 2, 'Le Lezard, Rue de la Paix', 200);

-- Deuxième journée du festival 1
INSERT INTO JOURNEE (idJournee, debut, fin) VALUES 
(2, '2027-09-05 08:00:00', '2027-09-06 02:00:00');

INSERT INTO ESTPROGRAMMEE (idJournee, idFest) VALUES (2, 1);

-- Genres & Sous-genres
INSERT INTO GENRE_MUSICAL (idStyle, nomStyle) VALUES 
(2, 'Rock'),
(3, 'Electro');

INSERT INTO SOUS_GENRE (idSousGenre, nomSousGenre, idStyle) VALUES 
(2, 'Hard Rock', 2),
(3, 'House', 3);

-- Personnes, Clients, Personnels, Musiciens
INSERT INTO PERSONNE (idPersonne, prenomPersonne, nomPersonne, dDN, adressePersonne, tel) VALUES 
(4, 'Alice', 'Dupont', '1998-05-12', '10 rue Jeanne d''Arc, 45000 Orléans', '+330611223344'),
(5, 'Charlie', 'Martin', '1992-11-20', '15 avenue de Paris, 45000 Orléans', '+330622334455'),
(6, 'David', 'Gilmour', '1946-03-06', 'London Street, UK', '+441234567890'),
(7, 'Eva', 'Queen', '2001-08-31', '22 boulevard Royal, 75000 Paris', '+330699887766');

INSERT INTO CLIENT (idPersonne) VALUES (4), (5);

INSERT INTO PERSONNEL (idPersonne, poste) VALUES 
(4, 'Sécurité'),
(5, 'Technicien son');

INSERT INTO MUSICIEN (idPersonne, instrument) VALUES 
(6, 'Guitare'),
(7, 'Voix');

-- Groupes & Médias
INSERT INTO GROUPE (idGroupe, descriptionGroupe, nomGroupe, urlPhoto) VALUES 
(2, 'Légendes du rock britannique', 'Pink Floyd', 'https://example.com/pf.jpg'),
(3, 'Artiste pop urbaine', 'Eva', 'https://example.com/eva.jpg');

INSERT INTO LIEN (lien, idGroupe) VALUES 
('https://spotify.com/pinkfloyd', 2),
('https://instagram.com/eva', 3);

INSERT INTO FAITPARTIE (idPersonne, idGroupe) VALUES 
(6, 2), -- David Gilmour dans Pink Floyd
(7, 3); -- Eva dans son groupe solo

INSERT INTO APPARTIENT (idGroupe, idStyle) VALUES 
(2, 2), -- Pink Floyd -> Rock
(3, 1); -- Eva -> Pop

INSERT INTO GROUPEFAVORI (idPersonne, idGroupe) VALUES 
(4, 2),
(5, 3);

-- Hébergements
INSERT INTO HEBERGEMENT (idHebergement, nomHebergement, nbPlaces) VALUES 
(2, 'Hôtel du Centre (Chambre Solo)', 1),
(3, 'Camping du Festival', 50);

INSERT INTO ESTSITUE (idHebergement, idFest) VALUES 
(2, 1),
(3, 1);

-- Pink Floyd (1 membre) réservé dans le camping (valide)
INSERT INTO HEBERGER (idGroupe, idHebergement, debutH, fin) VALUES 
(2, 3, '2027-09-04 12:00:00', '2027-09-06 12:00:00');

-- Événements & Concerts
INSERT INTO EVENEMENT (idEvent, idLieu, nomE, heureE, duree, estGratuit, nbPersonnneMax) VALUES 
(3, 2, 'Concert Pink Floyd', '20:00:00', '02:00:00', false, 5000),
(4, 2, 'Masterclass Guitare VIP', '14:00:00', '01:30:00', false, 2); -- Limité à 2 personnes

INSERT INTO CONCERT (idEvent, tpsInstalle, tpsDemontage) VALUES 
(3, '02:00:00', '01:00:00');

INSERT INTO ACTIVITE (idEvent) VALUES (4);

INSERT INTO SEDEROULE (idJournee, idEvent) VALUES 
(1, 3), -- Journée 1
(2, 4); -- Journée 2

INSERT INTO PARTICIPE (idGroupe, idEvent) VALUES 
(2, 3);

INSERT INTO PRESENCE (idGroupe, idJournee, arrivee, depart) VALUES 
(2, 1, '16:00:00', '23:59:00');

-- Billets & Réservations
INSERT INTO BILLET (numBillet, prixBillet, idTypeBillet, UUID) VALUES 
(4, 80.00, 1, '11111111-2222-3333-4444-555555555555'),
(5, 20.00, 2, '66666666-7777-8888-9999-000000000000'),
(6, 120.00, 3, 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee');

INSERT INTO RESERVATION (numBillet, idPersonne) VALUES 
(4, 4),
(5, 5),
(6, 4);

-- Accès valides (chaque billet a un seul type d'accès)
INSERT INTO ACCES_JOUR (idJournee, numBillet) VALUES (2, 4);
INSERT INTO ACCES_EVENT (idEvent, numBillet) VALUES (3, 5);
INSERT INTO ACCES_FEST (idFest, numBillet) VALUES (1, 6);


-- =================================================================
-- 2. JEU DE TEST POUR LES TRIGGERS (A exécuter un par un pour vérifier)
-- =================================================================

-- -----------------------------------------------------------------
-- TEST TRIGGERS ACCÈS : Billet déjà attribué
-- Le billet 1 a déjà un ACCES_FEST (dans ton script).
-- Doit renvoyer : "le billet a deja un acces"
-- -----------------------------------------------------------------
INSERT INTO ACCES_JOUR (idJournee, numBillet) VALUES (1, 1);
INSERT INTO ACCES_EVENT (idEvent, numBillet) VALUES (1, 1);


-- -----------------------------------------------------------------
-- TEST TRIGGER HEBERGEMENT : Capacité dépassée
-- On ajoute 2 autres musiciens au groupe 3 (total = 3 personnes).
-- L'hébergement 2 n'a que 1 place.
-- Doit renvoyer : "l'hébergement n'a pas assez de capacité pour le groupe"
-- -----------------------------------------------------------------
INSERT INTO FAITPARTIE (idPersonne, idGroupe) VALUES (4, 3), (5, 3);
INSERT INTO HEBERGER (idGroupe, idHebergement, debutH, fin) VALUES (3, 2, '2027-09-04 12:00:00', '2027-09-05 12:00:00');


-- -----------------------------------------------------------------
-- TEST TRIGGER PREINSCRIPTION : Événement complet
-- L'événement 4 (Masterclass) est limité à 2 personnes max.
-- -----------------------------------------------------------------
INSERT INTO PREINSCRIPTION (idEvent, idPersonne) VALUES (4, 4); -- 1ère inscription (OK)
INSERT INTO PREINSCRIPTION (idEvent, idPersonne) VALUES (4, 5); -- 2ème inscription (OK)
-- La 3ème doit échouer :
INSERT INTO PREINSCRIPTION (idEvent, idPersonne) VALUES (4, 1);


-- -----------------------------------------------------------------
-- TEST TRIGGER HORAIRES ÉVÉNEMENT : Débordement de la journée
-- La journée 1 finit à 02:00 le lendemain (durée totale couverte).
-- Création d'un événement tardif durant 4h à partir de 23:30 (finit à 03:30).
-- -----------------------------------------------------------------
INSERT INTO EVENEMENT (idEvent, idLieu, nomE, heureE, duree, estGratuit, nbPersonnneMax) VALUES 
(5, 1, 'Night Session', '23:30:00', '04:00:00', true, 100);

-- Doit renvoyer : "l'evenement dure plus longtemps que la journée"
INSERT INTO SEDEROULE (idJournee, idEvent) VALUES (1, 5);


-- -----------------------------------------------------------------
-- TEST TRIGGER TEMPS CONCERT : Temps de démontage/montage insuffisant
-- Concert 1 (idEvent=1) : heure='08:15:00', duree='01:00:00' (finit à 09:15), tpsDemontage='00:30:00'.
-- Nouveau Concert (idEvent=6) : commence à 09:30:00, tpsInstalle='00:30:00'.
-- Fin du concert 1 + démontage (09:15 + 30m = 09:45) > Début concert 6 (09:30) => Échec.
-- -----------------------------------------------------------------
INSERT INTO EVENEMENT (idEvent, idLieu, nomE, heureE, duree, estGratuit, nbPersonnneMax) VALUES 
(6, 1, 'Deuxième concert enchaîné', '09:30:00', '01:00:00', false, 500);

INSERT INTO CONCERT (idEvent, tpsInstalle, tpsDemontage) VALUES 
(6, '00:30:00', '00:15:00');

INSERT INTO SEDEROULE (idJournee, idEvent) VALUES (1, 6);

-- Le groupe 1 joue déjà sur l'événement 1. L'associer au concert 6 doit échouer :
-- Doit renvoyer : "les artistes n'auront pas assez de temps pour s'installer"
INSERT INTO PARTICIPE (idGroupe, idEvent) VALUES (1, 6);tGroupe DATETIME;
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

-- trigger pour les horaires d'un evenement dans une journée (il ne dépasse pas)
CREATE TRIGGER trigger_verif_horaires_evenement
BEFORE INSERT ON SEDEROULE
FOR EACH ROW
BEGIN
    DECLARE finJournee DATETIME;
    DECLARE debutJournee DATETIME;
    DECLARE finEvenement DATETIME;

    -- recupere la fin de la journée et le début de la journée
    SELECT fin, debut INTO finJournee, debutJournee FROM JOURNEE
    WHERE idJournee = NEW.idJournee;

    -- recupere la fin de l'evenement
    SELECT ADDTIME(DATE(debutJournee), ADDTIME(heureE, duree)) INTO finEvenement
    FROM EVENEMENT
    WHERE idEvent = NEW.idEvent;

    IF finEvenement > finJournee THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'l''evenement dure plus longtemps que la journée';
    END IF;

END |

DELIMITER ;

CREATE TRIGGER trigger_verif_evenement_chevauche
BEFORE INSERT ON EVENEMENT
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM EVENEMENT NATURAL JOIN JOURNEE where idLieu=NEW.idLieu and idJournee=NEW.idJournee) THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = "le créneau est déjà utilisé par un autre évenement"
    END IF;
END |