-- -- insertion fait par nous

-- INSERT INTO VILLE (idVille, nomVille, codePostal)
-- VALUES (1, 'Orléans', 45000);

-- INSERT INTO FESTIVAL (idFest, dateFest, duree, idVille) 
-- VALUES (1, '2027-09-04', 2, 1);

-- INSERT INTO GENRE(idGenre, nomGenre)
-- VALUES (1, 'pop'),
--        (2, 'k-pop'),
--        (3, 'rock'),
--        (4, 'classic rock'),
--        (5, 'hard rock');

-- INSERT INTO JOURNEE (idJournee, debut, fin)
-- VALUES (1, '2027-09-04 8:00:00', '2027-09-05 2:00:00');

-- INSERT INTO LIEUX (idLieu, idVille, adresse, capacite)
-- VALUES (1, 1, '16 rue d''Issoudun', 1000);

-- INSERT INTO EVENEMENT (idEvent, idLieu, nomE, heureE, duree, estGratuit, nbPersonneMax)
-- VALUES (1, 1, 'Fête d''ouverture du festival', '8:15:00', '1:00:00', true, 1000),
--     (2, 1, "activité pâte a modelé", '9:30:00', '1:30:00', false, 50);


-- INSERT INTO CONCERT (idEvent, tpsInstalle, tpsDemontage)
-- VALUES (1, '1:12:00', '0:30:00');

-- INSERT INTO ACTIVITE (idEvent)
-- VALUES (2);

-- INSERT INTO TYPEBILLET (idTypeBillet, nomType, defautPrix)
-- VALUES (1, 'journee', 40.00),
--     (2, 'evenement', 10.00),
--     (3, 'festival', 90.00);

-- INSERT INTO PERSONNE (idPersonne, prenomPersonne, nomPersonne, dDN, adressePersonne, tel)
-- VALUES (1, 'test', 'test', '2007-09-03', '3 rue de vendôme, 45000 Orléans', '+test'),
--     (2, 'Bob', 'lebricoleur', '2010-04-12', '23 rue d''Issoudun, 45067 Orléans', '+330615231795'),
--     (3, 'Mickael', 'Jackson', '1958-08-29', '40 rue d''Issoudun, 45067 Orléans', '+330701234534');

-- INSERT INTO CLIENT (idPersonne)
-- VALUES (1);

-- INSERT INTO PERSONNEL (idPersonne, poste)
-- VALUES (2, 'organisateur');

-- INSERT INTO MUSICIEN (idPersonne, instrument)
-- VALUES (3, 'voix');

-- INSERT INTO GROUPE (idGroupe, descriptionGroupe, nomGroupe, urlPhoto)
-- VALUES (1, 'groupe de mickael jackson', 'jackson', 'lien photo');

-- INSERT INTO LIEN (lien, idGroupe)
-- VALUES ('https://youtu.be/SDDC-QdOR14?si=oOBlNIafZHZfoQgE', 1);

-- INSERT INTO HEBERGEMENT (idHebergement, nomHebergement, nbPlaces)
-- VALUES (1, 'chambre de luxe', 2);

-- INSERT INTO PREINSCRIPTION (idEvent, idPersonne)
-- VALUES (1, 1);

-- INSERT INTO GROUPEFAVORI (idPersonne, idGroupe)
-- VALUES (1, 1);

-- INSERT INTO FAITPARTIE (idPersonne, idGroupe)
-- VALUES (3, 1);

-- INSERT INTO APPARTIENT (idConcert, idGenre)
-- VALUES (1, 1);

-- INSERT INTO HEBERGER (idGroupe, idHebergement, debutH, fin)
-- VALUES (1, 1, '2027-09-04 8:00:00', '2027-09-05 8:00:00');

-- INSERT INTO BILLET (numBillet, prixBillet, idTypeBillet, UUID)
-- VALUES (1, 100.00, 3, 'f47ac10b-58cc-4372-a567-0e02b2c3d479'),
--         (2, 50.00, 1, '6c71b5a2-94b2-4d7a-b5e1-8890cf2c35a6'),
--         (3, 10.00, 2, 'a8f3e5c1-2d4b-47e9-a1b8-6c3d5e2f7b40');

-- INSERT INTO RESERVATION (numBillet, idPersonne)
-- VALUES (1, 1);

-- INSERT INTO ACCES_JOUR (idJournee, numBillet)
-- VALUES (1, 2);

-- INSERT INTO ACCES_FEST (idFest, numBillet)
-- VALUES (1, 1);

-- INSERT INTO ACCES_EVENT (idEvent, numBillet)
-- VALUES (2, 3);

-- INSERT INTO PARTICIPE (idGroupe, idEvent)
-- VALUES (1, 1);

-- INSERT INTO SEDEROULE (idJournee, idEvent)
-- VALUES (1, 1),
--     (1, 2);

-- INSERT INTO ESTPROGRAMMEE (idJournee, idFest)
-- VALUES (1, 1);

-- INSERT INTO ESTSITUE (idHebergement, idFest)
-- VALUES (1, 1);

-- INSERT INTO PRESENCE (idGroupe, idJournee, arrivee, depart)
-- VALUES (1, 1, '8:00:00', '18:00:00');

-- INSERT INTO EST_SOUS_GENRE (idGenre, idGenre_parent)
-- VALUES (2, 1),
--        (4, 3),
--        (5, 3);

-- INSERT INTO AIME (idPersonne, idGenre, note)
-- VALUES (1, 1, 8);

-- -- fin des insertions fait par nous

--insertions par claude

SET NAMES utf8mb4;
-- Jeu de test Festiut'O : à exécuter une fois, sur une base vide (après le script de création)
INSERT INTO VILLE VALUES (1,'Orléans',45000),(2,'Olivet',45160),(3,'Blois',41000);

INSERT INTO FESTIVAL VALUES (1,'2027-06-18',2,1),(2,'2027-07-10',1,3);

INSERT INTO JOURNEE VALUES
(1,'2027-06-18 10:00:00','2027-06-18 23:59:00'),
(2,'2027-06-19 10:00:00','2027-06-19 23:59:00'),
(3,'2027-07-10 10:00:00','2027-07-10 23:59:00');

INSERT INTO ESTPROGRAMMEE VALUES (1,1),(2,1),(3,2);

INSERT INTO LIEUX VALUES
(1,1,'1 quai du Roi',5000),
(2,1,'12 rue de la Gare',800),
(3,3,'3 place du Château',1500);

INSERT INTO EVENEMENT VALUES
(1,1,'Soirée d''ouverture','18:00:00','01:00:00',FALSE,4000),
(2,1,'Nuit électro','21:00:00','01:30:00',FALSE,4000),
(3,2,'Scène jazz','17:00:00','01:15:00',TRUE,500),
(4,3,'Rock au château','20:00:00','01:30:00',FALSE,1200),
(5,2,'Atelier percussions','14:00:00','02:00:00',TRUE,30);

INSERT INTO CONCERT VALUES
(1,'00:30:00','00:20:00'),(2,'00:45:00','00:30:00'),
(3,'00:20:00','00:15:00'),(4,'00:40:00','00:30:00');
INSERT INTO ACTIVITE VALUES (5);

INSERT INTO SEDEROULE VALUES (1,1),(1,2),(2,3),(3,4),(2,5);

INSERT INTO GROUPE VALUES
(1,'Quatuor rock formé à Orléans. Guitares saturées, batterie énergique et refrains en français : leurs morceaux parlent de la Loire, des nuits étudiantes et des départs. Un set taillé pour faire chanter le public.','Les Ponts de Loire','https://picsum.photos/id/452/600/400'),
(2,'Duo électro mêlant synthétiseurs analogiques, rythmes house et voix samplées. Leur concert commence en douceur puis monte en intensité, avec un jeu de lumières synchronisé pensé pour les scènes de nuit.','Nuit Blanche','https://picsum.photos/id/453/600/400'),
(3,'Trio de jazz manouche inspiré par la tradition de Django Reinhardt. Violon virtuose, guitare rythmique et improvisations : un répertoire de standards swing et de compositions originales, à écouter ou à danser.','Swing du Val','https://picsum.photos/id/158/600/400'),
(4,'Groupe de folk acoustique aux arrangements dépouillés. Voix, cordes et harmonies racontent des histoires de voyages et de bords de rivière, dans une ambiance intimiste proche d''une veillée.','Les Rivages','https://picsum.photos/id/145/600/400');

INSERT INTO LIEN VALUES
('https://example.com/ponts-de-loire',1),('https://example.com/nuit-blanche',2),
('https://example.com/swing-du-val',3),('https://example.com/les-rivages',4);

INSERT INTO PARTICIPE VALUES (1,1),(2,2),(3,3),(1,4),(4,5);

INSERT INTO PRESENCE VALUES
(1,1,'16:00:00','20:00:00'),(2,1,'19:00:00','23:30:00'),
(3,2,'15:00:00','19:00:00'),(1,3,'18:00:00','22:30:00'),(4,2,'13:00:00','17:00:00');

INSERT INTO GENRE VALUES (1,'Rock'),(2,'Électro'),(3,'Jazz'),(4,'Folk'),(5,'Jazz manouche');
INSERT INTO EST_SOUS_GENRE VALUES (5,3);
INSERT INTO APPARTIENT VALUES (1,1),(2,2),(3,5),(4,1);

INSERT INTO PERSONNE VALUES
(1,'Lucas','Martin','1998-03-12','4 rue Jeanne d''Arc','0600000001'),
(2,'Emma','Bernard','2000-07-25','8 rue Royale','0600000002'),
(3,'Hugo','Petit','1995-11-02','15 rue Bannier','0600000003'),
(4,'Chloé','Durand','2001-01-19','2 rue des Carmes','0600000004'),
(5,'Nathan','Leroy','1999-05-30','7 rue de Bourgogne','0600000005'),
(6,'Inès','Moreau','1997-09-14','21 boulevard Alexandre Martin','0600000006'),
(7,'Julie','Simon','1990-02-08','5 place du Martroi','0600000007'),
(8,'Marc','Laurent','1985-12-21','9 rue d''Illiers','0600000008');

INSERT INTO MUSICIEN VALUES (1,'Guitare'),(2,'Synthé'),(3,'Violon'),(4,'Chant'),(5,'Batterie');
INSERT INTO CLIENT VALUES (6),(7);
INSERT INTO PERSONNEL VALUES (8,'Régisseur');
INSERT INTO FAITPARTIE VALUES (1,1),(5,1),(2,2),(3,3),(4,4);

INSERT INTO HEBERGEMENT VALUES (1,'Hôtel du Val',10),(2,'Auberge de Loire',4);
INSERT INTO ESTSITUE VALUES (1,1),(2,2);
INSERT INTO HEBERGER VALUES
(1,1,'2027-06-18 14:00:00','2027-06-19 11:00:00'),
(2,1,'2027-06-18 15:00:00','2027-06-19 11:00:00'),
(1,2,'2027-07-10 14:00:00','2027-07-11 11:00:00');

INSERT INTO TYPEBILLET (idTypeBillet,nomType,defautPrix) VALUES
(1,'journee',40.00),(2,'evenement',10.00),(3,'festival',90.00);

INSERT INTO BILLET (numBillet,prixBillet,idTypeBillet,UUID) VALUES
(1,40.00,1,UUID()),(2,10.00,2,UUID()),(3,90.00,3,UUID());
INSERT INTO RESERVATION VALUES (1,6),(2,7),(3,6);
INSERT INTO ACCES_JOUR VALUES (1,1);
INSERT INTO ACCES_EVENT VALUES (4,2);
INSERT INTO ACCES_FEST VALUES (1,3);

INSERT INTO PREINSCRIPTION VALUES (5,6),(5,7);
INSERT INTO GROUPEFAVORI VALUES (6,1),(7,3);
INSERT INTO AIME VALUES (6,1,5),(7,3,4);

-- Festival d'été à Beaugency
INSERT INTO VILLE (nomVille, codePostal) VALUES ('Beaugency', 45190);
SET @ville = LAST_INSERT_ID();
INSERT INTO FESTIVAL (dateFest, duree, idVille) VALUES ('2027-08-20', 2, @ville);
SET @fest = LAST_INSERT_ID();
INSERT INTO LIEUX (idVille, adresse, capacite) VALUES (@ville, '1 place du Martroi, Beaugency', 2000);
SET @lieu = LAST_INSERT_ID();

INSERT INTO JOURNEE (debut, fin) VALUES ('2027-08-20 10:00:00', '2027-08-20 23:59:00');
SET @j1 = LAST_INSERT_ID();
INSERT INTO JOURNEE (debut, fin) VALUES ('2027-08-21 10:00:00', '2027-08-21 23:59:00');
SET @j2 = LAST_INSERT_ID();
INSERT INTO ESTPROGRAMMEE VALUES (@j1, @fest), (@j2, @fest);

INSERT INTO EVENEMENT (idLieu, nomE, heureE, duree, estGratuit, nbPersonneMax)
VALUES (@lieu, 'Grand concert d''été', '20:00:00', '01:30:00', FALSE, 2000);
SET @e1 = LAST_INSERT_ID();
INSERT INTO EVENEMENT (idLieu, nomE, heureE, duree, estGratuit, nbPersonneMax)
VALUES (@lieu, 'Soirée acoustique', '19:00:00', '01:00:00', FALSE, 500);
SET @e2 = LAST_INSERT_ID();
INSERT INTO EVENEMENT (idLieu, nomE, heureE, duree, estGratuit, nbPersonneMax)
VALUES (@lieu, 'Atelier chant', '14:00:00', '02:00:00', TRUE, 40);
SET @e3 = LAST_INSERT_ID();

INSERT INTO CONCERT VALUES (@e1, '00:30:00', '00:20:00'), (@e2, '00:20:00', '00:15:00');
INSERT INTO ACTIVITE VALUES (@e3);
INSERT INTO SEDEROULE VALUES (@j1, @e1), (@j2, @e2), (@j2, @e3);

INSERT INTO GROUPE (descriptionGroupe, nomGroupe, urlPhoto)
VALUES ('Groupe pop rock estival aux mélodies lumineuses. Refrains faciles à retenir, guitares claires et bonne humeur : leur scène alterne titres dansants et ballades, avec de nombreux échanges avec le public.', 'Les Estivants', 'https://picsum.photos/id/452/600/400');
SET @g = LAST_INSERT_ID();
INSERT INTO PARTICIPE VALUES (@g, @e1), (@g, @e2);

INSERT INTO BILLET (prixBillet, idTypeBillet, UUID)
SELECT tb.defautPrix, tb.idTypeBillet, UUID()
FROM TYPEBILLET tb
CROSS JOIN (SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4) a
CROSS JOIN (SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3
            UNION ALL SELECT 4 UNION ALL SELECT 5) b;