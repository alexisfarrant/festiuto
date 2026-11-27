-- 1. Ajout des 2 nouvelles journées (en respectant les horaires et la limite de fin de journée)
INSERT INTO JOURNEE (idJournee, debut, fin)
VALUES
    (2, '2027-09-05 08:00:00', '2027-09-06 02:00:00'),
    (3, '2027-09-06 08:00:00', '2027-09-07 02:00:00');

-- 2. Rattachement des journées au festival 1
INSERT INTO ESTPROGRAMMEE (idJournee, idFest)
VALUES
    (2, 1),
    (3, 1);

-- 3. Ajout d'événements sur ces 2 journées (capacité <= 1000 et horaire + durée <= fin de journée)
INSERT INTO EVENEMENT (idEvent, idLieu, nomE, heureE, duree, estGratuit, nbPersonneMax)
VALUES
    (13, 1, 'Atelier percussions', '10:00:00', '01:30:00', true, 100),
    (14, 1, 'Concert électro', '18:00:00', '02:00:00', false, 800),
    (15, 1, 'Scène ouverte', '14:00:00', '01:00:00', true, 200),
    (16, 1, 'Clôture du festival', '20:00:00', '02:00:00', false, 1000);

-- 4. Association des événements aux journées 2 et 3
INSERT INTO SEDEROULE (idJournee, idEvent)
VALUES
    (2, 13),
    (2, 14),
    (3, 15),
    (3, 16);