-- insertion fait par nous

INSERT INTO VILLE (idVille, nomVille, codePostal)
VALUES (1, 'Orléans', 45000);

INSERT INTO FESTIVAL (idFest, dateFest, duree, idVille) 
VALUES (1, '2027-09-04', 2, 1);

INSERT INTO GENRE(idGenre, nomGenre)
VALUES (1, 'pop'),
       (2, 'k-pop'),
       (3, 'rock'),
       (4, 'classic rock'),
       (5, 'hard rock');

INSERT INTO JOURNEE (idJournee, debut, fin)
VALUES (1, '2027-09-04 8:00:00', '2027-09-05 2:00:00');

INSERT INTO LIEUX (idLieu, idVille, adresse, capacite)
VALUES (1, 1, '16 rue d''Issoudun', 1000);

INSERT INTO EVENEMENT (idEvent, idLieu, nomE, heureE, duree, estGratuit, nbPersonneMax)
VALUES (1, 1, 'Fête d''ouverture du festival', '8:15:00', '1:00:00', true, 1000),
    (2, 1, "activité pâte a modelé", '9:30:00', '1:30:00', false, 50);


INSERT INTO CONCERT (idEvent, tpsInstalle, tpsDemontage)
VALUES (1, '1:12:00', '0:30:00');

INSERT INTO ACTIVITE (idEvent)
VALUES (2);

INSERT INTO TYPEBILLET (idTypeBillet, nomType, defautPrix)
VALUES (1, 'journee', 40.00),
    (2, 'evenement', 10.00),
    (3, 'festival', 90.00);

INSERT INTO PERSONNE (idPersonne, prenomPersonne, nomPersonne, dDN, adressePersonne, tel)
VALUES (1, 'test', 'test', '2007-09-03', '3 rue de vendôme, 45000 Orléans', '+test'),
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

INSERT INTO HEBERGEMENT (idHebergement, nomHebergement, nbPlaces)
VALUES (1, 'chambre de luxe', 2);

INSERT INTO PREINSCRIPTION (idEvent, idPersonne)
VALUES (1, 1);

INSERT INTO GROUPEFAVORI (idPersonne, idGroupe)
VALUES (1, 1);

INSERT INTO FAITPARTIE (idPersonne, idGroupe)
VALUES (3, 1);

INSERT INTO APPARTIENT (idConcert, idGenre)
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

INSERT INTO EST_SOUS_GENRE (idGenre, idGenre_parent)
VALUES (2, 1),
       (4, 3),
       (5, 3);

INSERT INTO AIME (idPersonne, idGenre, note)
VALUES (1, 1, 8);

-- fin des insertions fait par nous

--insertions par claude

-- genres supplémentaires (3 niveaux, frères, 2e racine)
INSERT INTO GENRE (idGenre, nomGenre)
VALUES (6, 'heavy metal'),
       (7, 'synth-pop'),
       (8, 'dance k-pop'),
       (9, 'jazz'),
       (10, 'bebop'),
       (11, 'cool jazz');

INSERT INTO EST_SOUS_GENRE (idGenre, idGenre_parent)
VALUES (6, 5),   -- heavy metal < hard rock < rock
       (7, 1),   -- synth-pop < pop
       (8, 2),   -- dance k-pop < k-pop < pop
       (10, 9),  -- bebop < jazz
       (11, 9);  -- cool jazz < jazz

INSERT INTO AIME (idPersonne, idGenre, note)
VALUES (1, 7, 9);

INSERT INTO GROUPE (idGroupe, descriptionGroupe, nomGroupe, urlPhoto)
VALUES (2, 'trio synth-pop aux sonorités des années 80', 'Neon Pulse', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrKr2oV0mATtNhdawpOG6t41NkvHJfVQH_TI5-KDnDuQ&s'),
       (3, 'quatuor de hard rock et heavy metal', 'Iron Hawks', 'https://img.test/ironhawks.jpg'),
       (4, 'groupe de k-pop à 4 membres, chorégraphies énergiques', 'Seoul Starlight', 'https://img.test/starlight.jpg'),
       (5, 'quartet de jazz, bebop et cool jazz', 'Blue Corner Quartet', 'https://img.test/bluecorner.jpg'),
       (6, 'groupe de classic rock inspiré des années 70', 'Les Vagabonds', 'https://img.test/vagabonds.jpg');