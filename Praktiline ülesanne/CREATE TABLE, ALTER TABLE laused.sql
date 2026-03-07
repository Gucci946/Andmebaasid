-- Таблица Liik
CREATE TABLE Liik(
    liigi_kood INT PRIMARY KEY,
    nimetus VARCHAR(50) NOT NULL
);

-- Таблица Category
CREATE TABLE Category(
    idCategory INT PRIMARY KEY,
    Category_Name VARCHAR(50) NOT NULL
);

-- Таблица Kaup
CREATE TABLE Kaup(
    kauba_kood INT PRIMARY KEY,
    nimetus VARCHAR(50) NOT NULL,
    liigi_kood INT,
    hind DECIMAL(8,2) CHECK (hind > 0),

    FOREIGN KEY (liigi_kood) REFERENCES Liik(liigi_kood)
);

-- Таблица Product
CREATE TABLE Product(
    idProduct INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    idCategory INT,
    Price DECIMAL(8,2),

    FOREIGN KEY (idCategory) REFERENCES Category(idCategory)
);

-- Таблица Customer
CREATE TABLE Customer(
    idCustomer INT PRIMARY KEY,
    Name VARCHAR(50),
    contact VARCHAR(100)
);

-- Таблица Müük
CREATE TABLE Muuk(
    muugi_kood INT PRIMARY KEY,
    kauba_kood INT,
    ostja_kood INT,
    arv INT CHECK(arv > 0),
    kuupaev DATE DEFAULT GETDATE(),

    FOREIGN KEY (kauba_kood) REFERENCES Kaup(kauba_kood)
);

-- Таблица Sale
CREATE TABLE Sale(
    idSale INT PRIMARY KEY,
    idProduct INT,
    idCustomer INT,
    Count_pr INT,
    Date_of_sale DATE,

    FOREIGN KEY (idProduct) REFERENCES Product(idProduct),
    FOREIGN KEY (idCustomer) REFERENCES Customer(idCustomer)
);

ALTER TABLE Sale
ADD Units VARCHAR(20);

ALTER TABLE Product
ALTER COLUMN Price DECIMAL(10,2);

ALTER TABLE Kaup
DROP CONSTRAINT CK__Kaup__hind;
