--SQL Triigerid
CREATE DATABASE trigerZymak;
USE trigerZymak
--tabel linnad
CREATE TABLE linnad(
linnId int primary key identity(1,1),
Linnanimi varchar(50) unique,
rahvaarv int not null);
--tabel logi
CREATE TABLE logi(
Id int primary key identity(1,1),
kuupaev datetime,
andmed TEXT);

--Insert Triger
CREATE TRIGGER linnaLisamine
ON linnad
FOR INSERT
AS
INSERT INTO logi(kuupaev, andmed)
SELECT
getdate(), inserted.linnanimi
FROM inserted;
--kontrollimiseks tuleb lisada uus linn tabelisse linnad
INSERT INTO linnad (Linnanimi, rahvaarv)
VALUES ('Narva', 60000);
SELECT * FROM linnad;
SELECT * FROM logi;

--kustutame triger
drop trigger linnaLisamine;

CREATE TRIGGER linnaLisamine
ON linnad
FOR INSERT
AS
INSERT INTO logi(kuupaev, andmed)
SELECT
getdate(), 
CONCAT ('lisatud linn: ', inserted.Linnanimi,
' rahvaarv: ', inserted.rahvaarv, 'id: ', inserted.linnId)
FROM inserted;

--DELETE TRIGGER
CREATE TRIGGER linnaKustutamine
ON linnad
FOR DELETE
AS
INSERT INTO logi(kuupaev, andmed)
SELECT
getdate(), 
CONCAT ('kustutatud linn: ', deleted.Linnanimi,
' rahvaarv: ', deleted.rahvaarv, 'id: ', deleted.linnId)
FROM deleted;

delete from linnad WHERE linnId=1;
SELECT * FROM linnad;
SELECt * FROM logi;

-- UPDATE TRIGGER
CREATE TRIGGER linnaUuendamine
ON linnad
FOR UPDATE
AS
INSERT INTO logi(kuupaev, andmed)
SELECT
getdate(), 
CONCAT ('vana linna andmed: ', d.Linnanimi,
' : ', d.rahvaarv, 'id: ', d.linnId ,
 'uued linna andmed: ', i.Linnanimi,
' : ', d.rahvaarv, 'id: ', i.linnId)
FROM deleted d INNER JOIN inserted i
ON d.linnId=i.linnId

--kontrollimiseks uuendamine linna andmed
SELECT * FROM linnad
UPDATE linnad SET Linnanimi='Tapa uus', rahvaarv=25
WHERE linnId=2;
SELECT * FROM linnad;
SELECT * FROM logi;

--lisame kasutajaNimi logi tabelisse

ALTER TABLE logi ADD kasutaja varchar(40)

