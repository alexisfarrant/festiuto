-- Ces insertions sont faites par Claude, elles sont provisoires le temps que je test

INSERT INTO VILLE (idVille, nomVille, codePostal)
VALUES (1, 'Orléans', 45000);

INSERT INTO FESTIVAL (idFest, dateFest, duree, idVille)
VALUES (1, '2027-09-04', 2, 1);

INSERT INTO JOURNEE (idJournee, debut, fin)
VALUES (1, '2027-09-04 08:00:00', '2027-09-05 02:00:00');

INSERT INTO LIEUX (idLieu, idVille, adresse, capacite)
VALUES (1, 1, '16 rue d''Issoudun', 1000);

INSERT INTO GENRE (idGenre, nomGenre)
VALUES (1, 'pop'),
       (2, 'k-pop'),
       (3, 'rock'),
       (4, 'classic rock'),
       (5, 'hard rock'),
       (6, 'heavy metal'),
       (7, 'synth-pop'),
       (8, 'dance k-pop'),
       (9, 'jazz'),
       (10, 'bebop'),
       (11, 'cool jazz');

INSERT INTO EST_SOUS_GENRE (idGenre, idGenre_parent)
VALUES (2, 1),
       (7, 1),
       (8, 2),
       (4, 3),
       (5, 3),
       (6, 5),
       (10, 9),
       (11, 9);

INSERT INTO EVENEMENT (idEvent, idLieu, nomE, heureE, duree, estGratuit, nbPersonneMax)
VALUES (1, 1, 'Fête d''ouverture du festival', '08:15:00', '01:00:00', TRUE, 1000),
       (2, 1, 'activité pâte a modelé', '09:30:00', '01:00:00', FALSE, 50),
       (3, 1, 'Concert k-pop', '10:45:00', '01:00:00', FALSE, 1000),
       (4, 1, 'Concert rock', '12:00:00', '01:00:00', FALSE, 1000),
       (5, 1, 'Concert classic rock', '14:30:00', '01:00:00', FALSE, 1000),
       (6, 1, 'Concert hard rock', '17:00:00', '01:00:00', FALSE, 1000),
       (7, 1, 'Concert heavy metal', '19:30:00', '01:00:00', FALSE, 1000),
       (8, 1, 'Concert synth-pop', '13:15:00', '01:00:00', FALSE, 1000),
       (9, 1, 'Concert dance k-pop', '15:45:00', '01:00:00', FALSE, 1000),
       (10, 1, 'Concert jazz', '15:45:00', '01:00:00', FALSE, 1000),
       (11, 1, 'Concert bebop', '18:15:00', '01:00:00', FALSE, 1000),
       (12, 1, 'Concert cool jazz', '20:45:00', '01:00:00', FALSE, 1000);

INSERT INTO CONCERT (idEvent, tpsInstalle, tpsDemontage)
VALUES (1, '01:12:00', '00:30:00'),
       (3, '01:00:00', '00:30:00'),
       (4, '01:00:00', '00:30:00'),
       (5, '01:00:00', '00:30:00'),
       (6, '01:00:00', '00:30:00'),
       (7, '01:00:00', '00:30:00'),
       (8, '01:00:00', '00:30:00'),
       (9, '01:00:00', '00:30:00'),
       (10, '01:00:00', '00:30:00'),
       (11, '01:00:00', '00:30:00'),
       (12, '01:00:00', '00:30:00');

INSERT INTO ACTIVITE (idEvent)
VALUES (2);

INSERT INTO SEDEROULE (idJournee, idEvent)
VALUES (1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6),
       (1, 7), (1, 8), (1, 9), (1, 10), (1, 11), (1, 12);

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
VALUES (1, 'groupe de mickael jackson', 'jackson', 'lien photo'),
       (2, 'groupe de k-pop très rythmé', 'Bananes Bondissantes', 'lien photo'),
       (3, 'groupe de rock énergique', 'Rhinos Rockeurs', 'lien photo'),
       (4, 'synth-pop rêveuse et colorée', 'Chats Cosmiques', 'lien photo'),
       (5, 'groupe de jazz décontracté', 'Poulpes Jazzy', 'lien photo');

INSERT INTO LIEN (lien, idGroupe)
VALUES ('https://youtu.be/SDDC-QdOR14?si=oOBlNIafZHZfoQgE', 1);

INSERT INTO FAITPARTIE (idPersonne, idGroupe)
VALUES (3, 1);

INSERT INTO GROUPEFAVORI (idPersonne, idGroupe)
VALUES (1, 1);

INSERT INTO APPARTIENT (idConcert, idGenre)
VALUES (1, 1),
       (3, 2),
       (4, 3),
       (5, 4),
       (6, 5),
       (7, 6),
       (8, 7),
       (9, 8),
       (10, 9),
       (11, 10),
       (12, 11);

INSERT INTO PARTICIPE (idGroupe, idEvent)
VALUES (1, 1),
       (2, 3),
       (2, 9),
       (3, 4),
       (3, 5),
       (3, 6),
       (3, 7),
       (4, 8),
       (5, 10),
       (5, 11),
       (5, 12);

INSERT INTO HEBERGEMENT (idHebergement, nomHebergement, nbPlaces)
VALUES (1, 'chambre de luxe', 2);

INSERT INTO HEBERGER (idGroupe, idHebergement, debutH, fin)
VALUES (1, 1, '2027-09-04 08:00:00', '2027-09-05 08:00:00');

INSERT INTO ESTSITUE (idHebergement, idFest)
VALUES (1, 1);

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

INSERT INTO PREINSCRIPTION (idEvent, idPersonne)
VALUES (1, 1);

INSERT INTO ESTPROGRAMMEE (idJournee, idFest)
VALUES (1, 1);

INSERT INTO PRESENCE (idGroupe, idJournee, arrivee, depart)
VALUES (1, 1, '08:00:00', '18:00:00');

INSERT INTO AIME (idPersonne, idGenre, note)
VALUES (1, 1, 8),
       (1, 7, 9);