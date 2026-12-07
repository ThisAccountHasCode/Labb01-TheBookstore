-- Fiktiva testdata för en bok med två författare
INSERT INTO Författare (Förnamn, Efternamn, Födelsedatum)
VALUES (N'Alex', N'Exempel', '1985-03-10');

INSERT INTO Böcker (ISBN13, Titel, Språk, Pris, Utgivningsdatum)
VALUES ('9780000000002', N'Äventyret i bokskogen', N'Svenska', 200.00, '2020-05-01');

INSERT INTO BokFörfattare (ISBN13, FörfattareID)
VALUES ('9780000000002', 1);

INSERT INTO BokFörfattare (ISBN13, FörfattareID)
SELECT '9780000000002', ID
FROM Författare
WHERE Förnamn = N'Alex' AND Efternamn = N'Exempel';

INSERT INTO LagerSaldo (ButikID, ISBN, Antal)
VALUES (1, '9780000000002', 2);

-- Andra butiken för att testa lagervärdet över flera butiker.
INSERT INTO Butiker (Butiksnamn, Gatuadress, Postnummer, Ort)
VALUES (N'Bokgläntan', N'Bokvägen 4', N'411 10', N'Göteborg');

INSERT INTO LagerSaldo (ButikID, ISBN, Antal)
VALUES (SCOPE_IDENTITY(), '9780000000002', 3);
