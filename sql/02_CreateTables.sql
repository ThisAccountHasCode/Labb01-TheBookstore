-- Skapa tabeller
-- Syfte: Förbereda databasens tabeller och integritetsregler.
CREATE TABLE Författare (
    ID int IDENTITY(1,1) PRIMARY KEY,
    Förnamn nvarchar(100) NOT NULL,
    Efternamn nvarchar(100) NOT NULL,
    Födelsedatum date NOT NULL
);

CREATE TABLE Böcker (
    ISBN13 char(13) PRIMARY KEY
        CHECK (LEN(ISBN13) = 13 AND ISBN13 NOT LIKE '%[^0-9]%'),
    Titel nvarchar(200) NOT NULL,
    Språk nvarchar(50) NOT NULL,
    Pris decimal(10,2) NOT NULL CHECK (Pris >= 0),
    Utgivningsdatum date NOT NULL
);

CREATE TABLE BokFörfattare (
    ISBN13 char(13) NOT NULL,
    FörfattareID int NOT NULL,
    PRIMARY KEY (ISBN13, FörfattareID),
    FOREIGN KEY (ISBN13) REFERENCES Böcker (ISBN13),
    FOREIGN KEY (FörfattareID) REFERENCES Författare (ID)
);

CREATE TABLE Butiker (
    ID int IDENTITY(1,1) PRIMARY KEY,
    Butiksnamn nvarchar(100) NOT NULL,
    Gatuadress nvarchar(200) NOT NULL,
    Postnummer nvarchar(20) NOT NULL,
    Ort nvarchar(100) NOT NULL
);

CREATE TABLE LagerSaldo (
    ButikID int NOT NULL,
    ISBN char(13) NOT NULL,
    Antal int NOT NULL CHECK (Antal >= 0),
    PRIMARY KEY (ButikID, ISBN),
    FOREIGN KEY (ButikID) REFERENCES Butiker (ID),
    FOREIGN KEY (ISBN) REFERENCES Böcker (ISBN13)
);

CREATE TABLE Förlag (
    ID int IDENTITY(1,1) PRIMARY KEY,
    Namn nvarchar(200) NOT NULL
);

ALTER TABLE Böcker
ADD FörlagID int NULL
    REFERENCES Förlag (ID);

CREATE TABLE Kunder (
    ID int IDENTITY(1,1) PRIMARY KEY,
    Förnamn nvarchar(100) NOT NULL,
    Efternamn nvarchar(100) NOT NULL,
    Epost nvarchar(254) NOT NULL
);

CREATE TABLE Ordrar (
    ID int IDENTITY(1,1) PRIMARY KEY,
    KundID int NOT NULL,
    ButikID int NOT NULL,
    Orderdatum datetime2 NOT NULL,
    FOREIGN KEY (KundID) REFERENCES Kunder (ID),
    FOREIGN KEY (ButikID) REFERENCES Butiker (ID)
);

CREATE TABLE Orderrader (
    OrderID int NOT NULL,
    ISBN char(13) NOT NULL,
    Antal int NOT NULL CHECK (Antal > 0),
    Styckpris decimal(10,2) NOT NULL CHECK (Styckpris >= 0),
    PRIMARY KEY (OrderID, ISBN),
    FOREIGN KEY (OrderID) REFERENCES Ordrar (ID),
    FOREIGN KEY (ISBN) REFERENCES Böcker (ISBN13)
);

CREATE TABLE Kategorier (
    ID int IDENTITY(1,1) PRIMARY KEY,
    Namn nvarchar(100) NOT NULL
);

ALTER TABLE Böcker
ADD KategoriID int NULL
    REFERENCES Kategorier (ID);

CREATE TABLE Leverantörer (
    ID int IDENTITY(1,1) PRIMARY KEY,
    Namn nvarchar(200) NOT NULL,
    Epost nvarchar(254) NULL
);

ALTER TABLE Böcker
ADD LeverantörID int NULL
    REFERENCES Leverantörer (ID);
