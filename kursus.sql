--connect to db (localdb)\MSSQLLocalDB
use kordaminezymak26;
Create Table opilane(
opilaneId int Primary Key identity(1,1),
nimi varchar(50),
isikukood char(11) not null,
ryhmId int)

Create TABLE ryhm(
ryhmId int Primary Key identity(1,1),
ryhmNimi char(10) Unique,
opilasteArv int);

--tabeli kustutamine
DROP TABLE ...;

--välisvõti - FK
ALTER TABLE opilane ADD FOREIGN KEY (ryhmId) REFERENCES ryhm(ryhmId);

--õiguste määramine vare tehtud kasutajale 

GRANT SELECT TO anton26; --saab vaadata kõik tabeleid 
GRANT INSERT ON opilane TO anton26; --saab lisada ainult tabelisse opilane 

DENY DELETE TO anton26;
----
SELECT * FROM opilane, ryhm
WHERE opilane.ryhmId=opilane.ryhmId;

DELETE FROM opilane;

INSERT INTO opilane VALUES ('Nikita','12314445', 1);
