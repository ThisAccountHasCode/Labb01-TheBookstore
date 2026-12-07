-- Fiktiva exempeldata. Kör efter 03_InsertDemoData.sql och test_two_authors.sql.
-- ISBN-numren är påhittade och visar inte verkliga utgåvor.
SET XACT_ABORT ON;
BEGIN TRANSACTION;

INSERT INTO Butiker (Butiksnamn, Gatuadress, Postnummer, Ort)
VALUES (N'Boklyktan', N'Läsgatan 8', N'211 20', N'Malmö');

INSERT INTO Författare (Förnamn, Efternamn, Födelsedatum)
VALUES (N'Mira', N'Boklund', '1978-04-15');
DECLARE @MiraID int = SCOPE_IDENTITY();

INSERT INTO Författare (Förnamn, Efternamn, Födelsedatum)
VALUES (N'Erik', N'Berättare', '1982-09-22');
DECLARE @ErikID int = SCOPE_IDENTITY();

INSERT INTO Böcker (ISBN13, Titel, Språk, Pris, Utgivningsdatum)
VALUES
    ('9780000000019', N'Skogen vid havet', N'Svenska', 179.00, '2018-03-12'),
    ('9780000000026', N'Huset på kullen', N'Svenska', 189.00, '2019-05-06'),
    ('9780000000033', N'En vinterdag', N'Svenska', 159.00, '2020-11-02'),
    ('9780000000040', N'Den långa resan', N'Svenska', 199.00, '2021-08-16'),
    ('9780000000057', N'Kartans hemlighet', N'Svenska', 169.00, '2017-02-20'),
    ('9780000000064', N'Natten i hamnen', N'Svenska', 209.00, '2019-09-09'),
    ('9780000000071', N'Bortom bergen', N'Svenska', 219.00, '2022-04-04'),
    ('9780000000088', N'Sista brevet', N'Svenska', 149.00, '2023-10-23');

INSERT INTO BokFörfattare (ISBN13, FörfattareID)
VALUES
    ('9780000000019', @MiraID), ('9780000000026', @MiraID),
    ('9780000000033', @MiraID), ('9780000000040', @MiraID),
    ('9780000000057', @ErikID), ('9780000000064', @ErikID),
    ('9780000000071', @ErikID), ('9780000000088', @ErikID);

-- Lägg till saldon som saknas utan att ändra befintliga saldon.
INSERT INTO LagerSaldo (ButikID, ISBN, Antal)
SELECT s.ID, b.ISBN13, 3
FROM Butiker AS s
CROSS JOIN Böcker AS b
WHERE NOT EXISTS (
    SELECT 1 FROM LagerSaldo AS l
    WHERE l.ButikID = s.ID AND l.ISBN = b.ISBN13
);

COMMIT TRANSACTION;
