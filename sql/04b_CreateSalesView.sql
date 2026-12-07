-- Visar antal sålda exemplar och försäljningsvärde per kategori.
-- Bokhandeln kan använda vyn för att jämföra kategorier och planera köp.

CREATE VIEW FörsäljningPerKategori AS
SELECT
    k.Namn AS Kategori,
    SUM(o.Antal) AS SåldaExemplar,
    SUM(CAST(o.Antal AS decimal(19,2)) * o.Styckpris) AS Försäljningsvärde
FROM Kategorier AS k
JOIN Böcker AS b ON b.KategoriID = k.ID
JOIN Orderrader AS o ON o.ISBN = b.ISBN13
GROUP BY k.ID, k.Namn;
