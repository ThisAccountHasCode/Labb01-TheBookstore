-- Vyn visar antal sålda exemplar och försäljningsvärde per kategori,
-- beräknat med orderradernas styckpriser. Bokhandeln kan jämföra
-- efterfrågan och omsättning för att planera inköp och sortiment,
-- till exempel större lager eller mer hyllutrymme för populära kategorier.
-- Försäljningsvärdet är inte vinst, eftersom inköpskostnader inte ingår.

CREATE VIEW FörsäljningPerKategori AS
SELECT
    k.Namn AS Kategori,
    SUM(o.Antal) AS SåldaExemplar,
    SUM(CAST(o.Antal AS decimal(19,2)) * o.Styckpris) AS Försäljningsvärde
FROM Kategorier AS k
JOIN Böcker AS b ON b.KategoriID = k.ID
JOIN Orderrader AS o ON o.ISBN = b.ISBN13
GROUP BY k.ID, k.Namn;
