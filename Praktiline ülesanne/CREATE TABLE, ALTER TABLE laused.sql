-- Создание базы данных
CREATE DATABASE ShopDB;
USE ShopDB;


-- Таблица Liik
CREATE TABLE Liik (
    liigi_kood INT PRIMARY KEY,
    nimetus VARCHAR(50) NOT NULL UNIQUE
);


-- Таблица Category
CREATE TABLE Category (
    idCategory INT PRIMARY KEY,
    Category_Name VARCHAR(50) NOT NULL
);


-- Таблица Kaup
CREATE TABLE Kaup (
    kauba_kood INT PRIMARY KEY,
    nimetus VARCHAR(100) NOT NULL,
    liigi_kood INT,
    hind DECIMAL(6,2) NOT NULL CHECK (hind > 0),

    FOREIGN KEY (liigi_kood)
    REFERENCES Liik(liigi_kood)
);


-- Таблица Product
CREATE TABLE Product (
    idProduct INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    idCategory INT,
    Price DECIMAL(6,2) DEFAULT 0 CHECK (Price >= 0),

    FOREIGN KEY (idCategory)
    REFERENCES Category(idCategory)
);


-- Таблица Müük
CREATE TABLE Muuk (
    muugi_kood INT PRIMARY KEY,
    kauba_kood INT,
    ostja_kood INT,
    arv INT NOT NULL CHECK (arv > 0),
    kuupaev DATE,

    FOREIGN KEY (kauba_kood)
    REFERENCES Kaup(kauba_kood)
);


-- Таблица Customer
CREATE TABLE Customer (
    idCustomer INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    contact VARCHAR(100)
);


-- Таблица Sale
CREATE TABLE Sale (
    idSale INT PRIMARY KEY,
    idProduct INT,
    idCustomer INT,
    Count_pr INT NOT NULL CHECK (Count_pr > 0),
    Date_of_sale DATE,

    FOREIGN KEY (idProduct)
    REFERENCES Product(idProduct),

    FOREIGN KEY (idCustomer)
    REFERENCES Customer(idCustomer)
);


-- Добавление нового поля Units
ALTER TABLE Sale
ADD Units VARCHAR(20);


-- Изменение типа поля Price
ALTER TABLE Product
ALTER COLUMN Price DECIMAL(8,2);


-- Удаление ограничения CHECK (пример)
ALTER TABLE Product
DROP CONSTRAINT CK_Product_Price;



-- ======================
-- Заполнение таблиц
-- ======================


-- Liik
INSERT INTO Liik VALUES
(1,'Electronics'),
(2,'Food'),
(3,'Clothes');


-- Category
INSERT INTO Category VALUES
(1,'Phones'),
(2,'Laptops'),
(3,'Accessories');


-- Kaup
INSERT INTO Kaup VALUES
(1,'iPhone',1,999.99),
(2,'Bread',2,1.50),
(3,'T-Shirt',3,20.00);


-- Product
INSERT INTO Product VALUES
(1,'Samsung Galaxy',1,850.00),
(2,'MacBook Air',2,1200.00),
(3,'USB Cable',3,10.50);


-- Customer
INSERT INTO Customer VALUES
(1,'Ivan Petrov','ivan@email.com'),
(2,'Anna Smirnova','anna@email.com'),
(3,'John Brown','john@email.com');


-- Muuk
INSERT INTO Muuk VALUES
(1,1,1,2,'2024-05-01'),
(2,2,2,5,'2024-05-03'),
(3,3,3,1,'2024-05-05');


-- Sale
INSERT INTO Sale VALUES
(1,1,1,1,'2024-05-01','pcs'),
(2,2,2,2,'2024-05-02','pcs'),
(3,3,3,3,'2024-05-04','pcs');
