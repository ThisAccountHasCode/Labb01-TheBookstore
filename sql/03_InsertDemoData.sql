-- Lägg in demonstrationsdata
-- Syfte: Förbereda realistiska data för demonstration och test.
INSERT INTO Författare (Förnamn, Efternamn, Födelsedatum)
VALUES (N'Astrid', N'Lindgren', '1907-11-14');

INSERT INTO Butiker (Butiksnamn, Gatuadress, Postnummer, Ort)
VALUES (N'Bokhörnan', N'Storgatan 12', N'111 22', N'Stockholm');

INSERT INTO Böcker (ISBN13, Titel, Språk, Pris, Utgivningsdatum)
VALUES ('9789129684823', N'Pippi Långstrump', N'Svenska', 149.00, '1945-11-26');

INSERT INTO BokFörfattare (ISBN13, FörfattareID)
VALUES ('9789129684823', 1);

INSERT INTO LagerSaldo (ButikID, ISBN, Antal)
VALUES (1, '9789129684823', 5);

INSERT INTO Förlag (Namn)
VALUES (N'Rabén & Sjögren');

UPDATE Böcker
SET FörlagID = 1
WHERE ISBN13 = '9789129684823';

INSERT INTO Kunder (Förnamn, Efternamn, Epost)
VALUES (N'Anna', N'Berg', N'anna.berg@example.com');

INSERT INTO Ordrar (KundID, ButikID, Orderdatum)
VALUES (1, 1, '2026-12-07T10:00:00');

INSERT INTO Orderrader (OrderID, ISBN, Antal, Styckpris)
VALUES (1, '9789129684823', 1, 149.00);

INSERT INTO Kategorier (Namn)
VALUES (N'Barnböcker');

UPDATE Böcker
SET KategoriID = 1
WHERE ISBN13 = '9789129684823';
