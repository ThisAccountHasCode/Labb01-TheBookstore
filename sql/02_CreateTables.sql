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
