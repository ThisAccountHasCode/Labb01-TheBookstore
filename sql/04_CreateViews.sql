-- Skapa vyer
-- Syfte: Förbereda sammanställningar för bokhandelns data.
CREATE VIEW TitlarPerFörfattare AS
SELECT
    CONCAT(f.Förnamn, N' ', f.Efternamn) AS Namn,

    DATEDIFF(year, f.Födelsedatum, CAST(GETDATE() AS date))
        - CASE
            WHEN DATEADD(
                year,
                DATEDIFF(year, f.Födelsedatum, CAST(GETDATE() AS date)),
                f.Födelsedatum
            ) > CAST(GETDATE() AS date)
            THEN 1
            ELSE 0
          END AS Ålder,

    (
        SELECT COUNT(DISTINCT b.Titel)
        FROM BokFörfattare AS bf
        JOIN Böcker AS b ON b.ISBN13 = bf.ISBN13
        WHERE bf.FörfattareID = f.ID
    ) AS Titlar,

    COALESCE((
        SELECT SUM(CAST(ls.Antal AS decimal(19,2)) * b.Pris)
        FROM BokFörfattare AS bf
        JOIN Böcker AS b ON b.ISBN13 = bf.ISBN13
        JOIN LagerSaldo AS ls ON ls.ISBN = b.ISBN13
        WHERE bf.FörfattareID = f.ID
    ), 0) AS Lagervärde

FROM Författare AS f;
