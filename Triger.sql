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
andmed TEXT,
kasutaja varchar (25)
);

--tabeli maakonnad
CREATE TABLE maakonnad(
maakondId int primary key identity(1,1),
maakondNimi varchar(25) UNIQUE);

--foreign key tabelis linnad
ALTER TABLE linnad ADD maakondId int;
SELECT * FROM linnad;
ALTER TABLE  linnad ADD CONSTRAINT fk_maakond
FOREIGN KEY (maakondId) REFERENCES maakonnad(maakondId);
INSERT INTO maakonnad
VALUES ('Harjuma'), ('Pärnumaa'), ('Virumaa');

Select * from maakonnad;
INSERT INTO linnad (Linnanimi, rahvaarv, maakondId)
VALUES ('Tallinn', 600000, 1),('Rakvere', 150000, 3);

Select * from linnad inner join maakonnad
ON linnad.maakondId=maakonnad.maakondId;

--Insert Triger, mis jalgib kaks seostatud tabelit
CREATE TRIGGER linnaLisamine
ON linnad
FOR INSERT
AS
INSERT INTO logi(kuupaev, andmed, kasutaja)
SELECT
getdate(),
CONCAT('lisatud linn: ',inserted.linnanimi, ', ', inserted.rahvaarv, ', ', m.maakondNimi),
SYSTEM_USER 
FROM inserted INNER JOIN maakonnad m
ON inserted.maakondId=m.maakondId;

--kontroll--
INSERT INTO linnad (Linnanimi, rahvaarv, maakondId)
VALUES ('Pärnu', 100000, 2);

select * from logi;
select * from linnad;

drop trigger linnaLisamine

--DELETE TRIGGER
CREATE TRIGGER linnaKustutamine
ON linnad
FOR INSERT
AS
INSERT INTO logi(kuupaev, andmed, kasutaja)
SELECT
getdate(),
CONCAT('kustutatud linn: ',deleted.linnanimi, ', ', deleted.rahvaarv, ', ', m.maakondNimi),
SYSTEM_USER 
FROM deleted INNER JOIN maakonnad m
ON deleted.maakondId=m.maakondId;

--kontroll--
DELETE FROM linnad Where linnId=2;
SELECT * FROM logi

DROP trigger linnaLisamine

DELETE FROM logi

--trigger, mis jälgib andmete uuendamine kahes tabelis--
CREATE TRIGGER linnaUuendamine
ON linnad
FOR UPDATE
AS
INSERT INTO logi(kuupaev, andmed, kasutaja)
SELECT
getdate(),
CONCAT(
'vana linna andmed: ',deleted.linnanimi, ', ', deleted.rahvaarv, ', ', m1.maakondNimi,
' || uue linna andmed: ',inserted.linnanimi, ', ', inserted.rahvaarv, ', ', m2.maakondNimi),
SYSTEM_USER 
FROM deleted 
INNER JOIN inserted ON deleted.linnId=inserted.linnId
INNER JOIN maakonnad m1 ON deleted.maakondId=m1.maakondId
INNER JOIN maakonnad m2 ON deleted.maakondId=m2.maakondId;

--kontroll
SELECT * FROM linnad
SELECT * FROM maakonnad
UPDATE linnad SET maakondId=1 WHERE linnId=5;

SELECT * FROM logi;
UPDATE linnad SET maakondId=1, Linnanimi='uus Paide' WHERE linnId=5;

DROP TRIGGER linnaUuendamine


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
