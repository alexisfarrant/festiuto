INSERT INTO FESTIVAL (idFest, dateFest, duree, ville) 
VALUES (1, '2027-09-04', 2, 'Orléans');

INSERT INTO JOURNEE (idJournee, idFest, debut, fin)
VALUES (-- question si l'id de la journée se fait sur le jour du festival (id 2 : jour 2 d'un festival ?)
    1, 1, '2027-09-04 8:00:00', '2027-09-05 2:00:00');

INSERT INTO LIEUX (idLieu, adresse, capacite)
VALUES (1, '16 rue d''Issoudun, 45067 Orléans', 1000);
VALUES (1, '16 rue d''Issoudun, 45067 Orléans', 1000);

INSERT INTO EVENEMENT (idEvent, idJournee, idLieu, nomE, heureE, duree, estGratuit, nbPersonnneMax)
VALUES (1, 1, 1, 'Fête d''ouverture du festival', '8:15:00', '1:00:00', true, 1000),
    (2, 1, 1, "activité pâte a modelé", '9:30:00', '1:30:00', false, 50);
VALUES (1, 1, 1, 'Fête d''ouverture du festival', '8:15:00', '1:00:00', true, 1000),
    (2, 1, 1, "activité pâte a modelé", '9:30:00', '1:30:00', false, 50);


INSERT INTO CONCERT (idEvent, tpsInstalle)
VALUES (1, '1:12:00');
VALUES (1, '1:12:00');

INSERT INTO ACTIVITE (idEvent)
VALUES (2);

INSERT INTO TYPEBILLET (idTypeBillet, nomType)
VALUES (1, 'journee'),
    (2, 'evenement'),
    (3, 'festival');
VALUES (1, 'journee'),
    (2, 'evenement'),
    (3, 'festival');

INSERT INTO PERSONNE (idPersonne, prenomPersonne, nomPersonne, dDN, adressePersonne, tel)
VALUES (1, 'Alexis', 'Farrant', '2007-09-03', '3 rue de vendôme, 45000 Orléans', '+330645527247'),
    (2, 'Bob', 'lebricoleur', '2010-04-12', '23 rue d''Issoudun, 45067 Orléans', '+330615231795'),
    (3, 'Mickael', 'Jackson', '1958-08-29', '40 rue d''Issoudun, 45067 Orléans', '+330701234534');

VALUES (1, 'Alexis', 'Farrant', '2007-09-03', '3 rue de vendôme, 45000 Orléans', '+330645527247'),
    (2, 'Bob', 'lebricoleur', '2010-04-12', '23 rue d''Issoudun, 45067 Orléans', '+330615231795'),
    (3, 'Mickael', 'Jackson', '1958-08-29', '40 rue d''Issoudun, 45067 Orléans', '+330701234534');

INSERT INTO CLIENT (idPersonne)
VALUES (1);

INSERT INTO PERSONNEL (idPersonne, poste)
VALUES (2, 'organisateur');
VALUES (2, 'organisateur');

INSERT INTO MUSICIEN (idPersonne, instrument)
VALUES (3, 'voix');

INSERT INTO GROUPE (idGroupe, descriptionGroupe, nomGroupe)
VALUES (1, 'groupe de mickael jackson', 'jackson');
VALUES (1, 'groupe de mickael jackson', 'jackson');

INSERT INTO LIEN (lien, idGroupe)
VALUES ('https://youtu.be/SDDC-QdOR14?si=oOBlNIafZHZfoQgE', 1);
VALUES ('https://youtu.be/SDDC-QdOR14?si=oOBlNIafZHZfoQgE', 1);

INSERT INTO GENRE_MUSICAL (idStyle, nomStyle)
VALUES (1, 'pop');
VALUES (1, 'pop');

INSERT INTO SOUS_GENRE (idSousGenre, nomSousGenre, idStyle)
VALUES (1, 'synthpop', 1);

INSERT INTO HEBERGEMENT (idHebergement, nomHebergement, idFest, nbPlaces)
VALUES (1, 'chambre de luxe', 1, 2);
INSERT INTO HEBERGEMENT (idHebergement, nomHebergement, idFest, nbPlaces)
VALUES (1, 'chambre de luxe', 1, 2);

INSERT INTO PREINSCRIPTION (idEvent, idPersonne)
VALUES (1, 1);

INSERT INTO GROUPEFAVORI (idPersonne, idGroupe)
VALUES (1, 1);

INSERT INTO FAITPARTIE (idPersonne, idGroupe)
VALUES (3, 1);

INSERT INTO APPARTIENT (idGroupe, idStyle)
VALUES (1, 1);

INSERT INTO HEBERGER (idGroupe, idHebergement, idFestival, debut, fin)
VALUES (1, 1, 1, '2027-09-04 8:00:00', '2027-09-05 8:00:00');

INSERT INTO BILLET (numBillet, prixBillet, idTypeBillet)
VALUES (1, 100.00, 3),
        (2, 50.00, 1),
        (3, 10.00, 2);

INSERT INTO RESERVATION (numBillet, idPersonne, quantite)
VALUES (1, 1, 1);

INSERT INTO ACCES_JOUR (idJournee, numBillet)
VALUES (1, 2);

INSERT INTO ACCES_FEST (idFest, numBillet)
VALUES (1, 1);

INSERT INTO ACCES_EVENT (idEvent, numBillet)
VALUES (2, 3);

INSERT INTO GROUPE VALUES (2,'un groupe rock britannique originaire de Londres, en Angleterre','The Rolling Stones');