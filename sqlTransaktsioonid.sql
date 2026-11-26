CREATE DATABASE sqlTransaktsioonid

USE sqlTransaktsioonid

CREATE TABLE tblMailingAddress (
    AddressId INT PRIMARY KEY NOT NULL,
    EmployeeNumber INT,
    HouseNumber NVARCHAR(50),
    StreetAddress NVARCHAR(50),
    City NVARCHAR(10),
    PostalCode NVARCHAR(50)
);

CREATE TABLE tblPhysicalAddress (
    AddressId INT PRIMARY KEY NOT NULL,
    EmployeeNumber INT,
    HouseNumber NVARCHAR(50),
    StreetAddress NVARCHAR(50),
    City NVARCHAR(10),
    PostalCode NVARCHAR(50)
);

INSERT INTO tblMailingAddress
VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

INSERT INTO tblPhysicalAddress
VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

CREATE PROCEDURE spUpdateAddress
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblMailingAddress
        SET City = 'LONDON'
        WHERE EmployeeNumber = 101;

        UPDATE tblPhysicalAddress
        SET City = 'LONDON'
        WHERE EmployeeNumber = 101;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
    END CATCH
END;

EXEC spUpdateAddress;

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

ALTER PROCEDURE spUpdateAddress
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblMailingAddress
        SET City = 'LONDON12'
        WHERE EmployeeNumber = 101;

        UPDATE tblPhysicalAddress
        SET City = 'LONDON LONDON'
        WHERE EmployeeNumber = 101;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
    END CATCH
END;

EXEC spUpdateAddress;

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

UPDATE tblMailingAddress
SET City = 'LONDON12'
WHERE EmployeeNumber = 101;

UPDATE tblPhysicalAddress
SET City = 'LONDON LONDON'
WHERE EmployeeNumber = 101;

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

CREATE TABLE tblArveldusarve (
    KontoId INT PRIMARY KEY NOT NULL,
    KliendiNr INT,
    Omanik NVARCHAR(30),
    Saldo DECIMAL(10,2) CHECK (Saldo >= 0)
);

CREATE TABLE tblHoiusarve (
    KontoId INT PRIMARY KEY NOT NULL,
    KliendiNr INT,
    Omanik NVARCHAR(30),
    Saldo DECIMAL(10,2) CHECK (Saldo >= 0)
);

INSERT INTO tblArveldusarve
VALUES (1, 201, 'Mari Maasikas', 500.00);

INSERT INTO tblHoiusarve
VALUES (1, 201, 'Mari Maasikas', 1000.00);

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

CREATE PROCEDURE spUlekanne
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblHoiusarve
        SET Saldo = Saldo + 200
        WHERE KliendiNr = 201;

        UPDATE tblArveldusarve
        SET Saldo = Saldo - 200
        WHERE KliendiNr = 201;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
    END CATCH
END;

EXEC spUlekanne;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

ALTER PROCEDURE spUlekanne
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblHoiusarve
        SET Saldo = Saldo + 1000
        WHERE KliendiNr = 201;

        UPDATE tblArveldusarve
        SET Saldo = Saldo - 1000
        WHERE KliendiNr = 201;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
    END CATCH
END;

EXEC spUlekanne;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

UPDATE tblHoiusarve
SET Saldo = Saldo + 1000
WHERE KliendiNr = 201;

UPDATE tblArveldusarve
SET Saldo = Saldo - 1000
WHERE KliendiNr = 201;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

ALTER PROCEDURE spUlekanne
    @Summa DECIMAL(10,2)
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblHoiusarve
        SET Saldo = Saldo + @Summa
        WHERE KliendiNr = 201;

        UPDATE tblArveldusarve
        SET Saldo = Saldo - @Summa
        WHERE KliendiNr = 201;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
        SELECT ERROR_MESSAGE() AS Veateade;
    END CATCH
END;

EXEC spUlekanne @Summa = 50;

CREATE TABLE tblLadu (
    ToodeId INT PRIMARY KEY,
    Toode NVARCHAR(30),
    Kogus INT CHECK (Kogus >= 0),
    Hind DECIMAL(10,2)
);

CREATE TABLE tblTellimus (
    TellimusId INT PRIMARY KEY,
    ToodeId INT,
    Toode NVARCHAR(30),
    Kogus INT
);

INSERT INTO tblLadu VALUES
(1, 'Laptop', 10, 800.00),
(2, 'Mouse', 20, 20.00),
(3, 'Keyboard', 15, 50.00);

INSERT INTO tblTellimus VALUES
(1, 1, 'Laptop', 1),
(2, 2, 'Mouse', 2),
(3, 3, 'Keyboard', 1);

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;

CREATE PROCEDURE spUusTellimus
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblLadu
        SET Kogus = Kogus - 2
        WHERE ToodeId = 1;

        UPDATE tblTellimus
        SET Kogus = Kogus + 2
        WHERE TellimusId = 1;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
        SELECT ERROR_MESSAGE() AS Veateade;
    END CATCH
END;

EXEC spUusTellimus;

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;

ALTER PROCEDURE spUusTellimus
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblLadu
        SET Kogus = Kogus - 100
        WHERE ToodeId = 1;

        UPDATE tblTellimus
        SET Kogus = Kogus + 100
        WHERE TellimusId = 1;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
        SELECT ERROR_MESSAGE() AS Veateade;
    END CATCH
END;

EXEC spUusTellimus;

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;