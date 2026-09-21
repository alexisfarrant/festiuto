DROP TABLE EVENEMENT;
DROP TABLE FESTIVAL;

CREATE TABLE FESTIVAL(
    idFest INT PRIMARY KEY,
    dateFest DATE,
    duree INT,
    ville VARCHAR(50)
);

CREATE TABLE EVENEMENT(
    idEvent INT PRIMARY KEY,
    nomE VARCHAR(50),
    dateE DATE,
    duree INT,
    estGratuit BOOLEAN,
    nbPersonnneMax INT,
    idJournee INT FOREIGN KEY REFERENCES JOURNEE(idJournee),
    idLieu INT FOREIGN KEY REFERENCES LIEU(idLieu)
);

