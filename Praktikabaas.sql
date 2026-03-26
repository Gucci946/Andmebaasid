CREATE DATABASE Antonio;
USE Antonio;

CREATE TABLE firma(
    firmaID INT NOT NULL PRIMARY KEY IDENTITY,
    firmanimi VARCHAR(50),
    aadress VARCHAR(100),
    telefon VARCHAR(20)
);

CREATE TABLE praktikajuhendaja(
    praktikajuhendajaID INT NOT NULL PRIMARY KEY IDENTITY,
    eesnimi VARCHAR(30),
    perekonnanimi VARCHAR(30),
    synniaeg DATE,
    telefon VARCHAR(20)
);

CREATE TABLE praktikabaas(
    praktikabaasID INT NOT NULL PRIMARY KEY IDENTITY,
    firmaID INT,
    praktikatingimused VARCHAR(50),
    arvutiprogramm VARCHAR(50),
    juhendajaID INT,
    FOREIGN KEY (firmaID) REFERENCES firma(firmaID),
    FOREIGN KEY (juhendajaID) REFERENCES praktikajuhendaja(praktikajuhendajaID)
);

INSERT INTO firma (firmanimi, aadress, telefon) VALUES
('AntonTech', 'Tallinn', '5550001'),
('LevaSoft', 'Tartu', '5550002'),
('ZhekaCode', 'Narva', '5550003'),
('KaruIT', 'Pärnu', '5550004'),
('NordIT', 'Tallinn', '5550005');

INSERT INTO praktikajuhendaja (eesnimi, perekonnanimi, synniaeg, telefon) VALUES
('Anton', 'Petrov', '2000-09-12', '5123001'),
('Leva', 'Ivanov', '1999-10-03', '5123002'),
('Zheka', 'Smirnov', '2001-11-25', '5123003'),
('Maks', 'Volkov', '1998-02-14', '5123004'),
('Oleg', 'Sidorov', '1997-07-19', '5123005');

INSERT INTO praktikabaas (firmaID, praktikatingimused, arvutiprogramm, juhendajaID) VALUES
(1, 'normaalne', 'Python', 1),
(2, 'hea', 'Java', 2),
(3, 'väga hea', 'C#', 3),
(1, 'raske', 'SQL', 2),
(4, 'hea', 'JavaScript', 4),
(5, 'väga hea', 'Python', 5);

-- SELECT päringud

-- Kuvab kõik firmad tabelist firma.
SELECT * FROM firma;

-- Kuvab kõik praktikajuhendajad tabelist praktikajuhendaja.
SELECT * FROM praktikajuhendaja;

-- Kuvab kõik praktikabaasi kirjed tabelist praktikabaas.
SELECT * FROM praktikabaas;

-- Otsib ja kuvab kõik firmad, mille nimes esineb täht "a".
SELECT * FROM firma
WHERE firmanimi LIKE '%a%';

-- Kuvab firmade nimed ja vastavad arvutiprogrammid, seotuna tabelitest praktikabaas ja firma, sorteeritult firmade nimede järgi.
SELECT firmanimi, arvutiprogramm
FROM praktikabaas
JOIN firma ON firma.firmaID = praktikabaas.firmaID
ORDER BY firmanimi;

-- Kuvab firmade nimed ja iga firma praktikakohtade arvu.
SELECT firmanimi, COUNT(praktikabaasID) AS kogus
FROM praktikabaas
JOIN firma ON firma.firmaID = praktikabaas.firmaID
GROUP BY firmanimi;

-- Kuvab kõik juhendajad, kes on sündinud sügiskuudel (september, oktoober, november).
SELECT *
FROM praktikajuhendaja
WHERE MONTH(synniaeg) IN (9,10,11);

-- Kuvab iga juhendaja ees- ja perekonnanime ning nende juhendatavate praktikakohtade arvu.
SELECT p.eesnimi, p.perekonnanimi, COUNT(pb.praktikabaasID) AS kogus
FROM praktikajuhendaja p
LEFT JOIN praktikabaas pb 
ON p.praktikajuhendajaID = pb.juhendajaID
GROUP BY p.eesnimi, p.perekonnanimi;

-- Lisab praktikajuhendaja tabelisse uue veeru palk, mis on kümnendmurd kahe kohta pärast koma.
ALTER TABLE praktikajuhendaja ADD palk DECIMAL(10,2);

-- Uuendab juhendajate palkade väärtused vastavalt eesnimele.
UPDATE praktikajuhendaja SET palk = 1200 WHERE eesnimi='Anton';
UPDATE praktikajuhendaja SET palk = 1400 WHERE eesnimi='Leva';
UPDATE praktikajuhendaja SET palk = 1500 WHERE eesnimi='Zheka';
UPDATE praktikajuhendaja SET palk = 1100 WHERE eesnimi='Maks';
UPDATE praktikajuhendaja SET palk = 1300 WHERE eesnimi='Oleg';

-- Kuvab praktikajuhendajate keskmise palga.
SELECT AVG(palk) AS keskmine_palk FROM praktikajuhendaja;

-- Kuvab praktikajuhendajate palkade kogusumma.
SELECT SUM(palk) AS kogu_palk FROM praktikajuhendaja;

-- Loomine vaates firma_praktika_kogus, mis kuvab firmade nimed ja praktikakohtade arvu.
CREATE VIEW firma_praktika_kogus AS
SELECT firmanimi, COUNT(*) AS kogus
FROM praktikabaas
JOIN firma ON firma.firmaID = praktikabaas.firmaID
GROUP BY firmanimi;

-- Loomine vaates sygisel_juhendajad, mis kuvab sügiskuudel sündinud juhendajad.
CREATE VIEW sygisel_juhendajad AS
SELECT *
FROM praktikajuhendaja
WHERE MONTH(synniaeg) IN (9,10,11);

-- Kuvab vaate firma_praktika_kogus sisu.
SELECT * FROM firma_praktika_kogus;

-- Kuvab vaate sygisel_juhendajad sisu.
SELECT * FROM sygisel_juhendajad;

-- Protseduur uue firma lisamiseks tabelisse firma.
CREATE PROCEDURE lisaFirma
    @nimi VARCHAR(50),
    @aadress VARCHAR(100),
    @telefon VARCHAR(20)
AS
BEGIN
    INSERT INTO firma (firmanimi, aadress, telefon)
    VALUES (@nimi, @aadress, @telefon);
END;

-- Protseduur, mis lisab praktikajuhendaja tabelisse uue veeru email.
CREATE PROCEDURE lisaVeergEmail
AS
BEGIN
    ALTER TABLE praktikajuhendaja
    ADD email VARCHAR(50);
END;

-- Protseduur, mis arvutab ja kuvab praktikajuhendajate keskmise palga.
CREATE PROCEDURE keskminePalk
AS
BEGIN
    SELECT AVG(palk) AS keskmine_palk
    FROM praktikajuhendaja;
END;

-- Protseduuri käivitamine uue firma lisamiseks.
EXEC lisaFirma 'TestFirma', 'Antonchik', '5558888';

-- Protseduuri käivitamine keskmise palga arvutamiseks.
EXEC keskminePalk;

-- Kuvab juhendajate ees- ja perekonnanime, sünniaja ning vanuse, arvutatuna funktsiooniga CalculateAge.
SELECT 
    eesnimi,
    perekonnanimi,
    synniaeg,
    dbo.CalculateAge(synniaeg) AS vanus
FROM praktikajuhendaja;

CALL lisaFirma('UusFirma', 'Tallinn', '5551234');
CALL lisaVeergEmail();
CALL keskminePalk();
