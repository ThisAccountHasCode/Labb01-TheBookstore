USE Bookstore;
GO
SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    IF (SELECT COUNT(*) FROM Förlag WHERE Namn = N'Rabén & Sjögren') <> 1
       OR (SELECT COUNT(*) FROM Kategorier WHERE Namn = N'Barnböcker') <> 1
       OR (SELECT COUNT(*) FROM Butiker WHERE Butiksnamn IN
           (N'Bokhörnan', N'Bokgläntan', N'Boklyktan')) <> 3
       OR EXISTS (SELECT Butiksnamn FROM Butiker WHERE Butiksnamn IN
           (N'Bokhörnan', N'Bokgläntan', N'Boklyktan')
           GROUP BY Butiksnamn HAVING COUNT(*) <> 1)
       OR (SELECT COUNT(*) FROM Böcker WHERE ISBN13 IN
           ('9789129684823', '9780000000002', '9780000000019',
            '9780000000026', '9780000000033', '9780000000040',
            '9780000000057', '9780000000064', '9780000000071',
            '9780000000088')) <> 10
        THROW 50010, N'Förväntad grunddata saknas eller är inte entydig.', 1;

    IF EXISTS (SELECT 1 FROM Förlag WHERE Namn IN (N'Berättarförlaget', N'Nordstjärnan'))
       OR EXISTS (SELECT 1 FROM Kategorier WHERE Namn IN (N'Romaner', N'Deckare'))
       OR EXISTS (SELECT 1 FROM Leverantörer WHERE Namn IN (N'Bokdistribution AB', N'Läsarnas grossist AB'))
       OR EXISTS (SELECT 1 FROM Kunder WHERE Epost IN (N'lisa@example.com', N'omar@example.com'))
        THROW 50011, N'Kompletteringen verkar redan finnas. Kontrollera datan innan du fortsätter.', 1;

    DECLARE @Raben int = (SELECT ID FROM Förlag WHERE Namn = N'Rabén & Sjögren');
    DECLARE @Barn int = (SELECT ID FROM Kategorier WHERE Namn = N'Barnböcker');

    INSERT INTO Förlag (Namn) VALUES (N'Berättarförlaget');
    DECLARE @Berattar int = SCOPE_IDENTITY();
    INSERT INTO Förlag (Namn) VALUES (N'Nordstjärnan');
    DECLARE @Nord int = SCOPE_IDENTITY();

    INSERT INTO Kategorier (Namn) VALUES (N'Romaner');
    DECLARE @Romaner int = SCOPE_IDENTITY();
    INSERT INTO Kategorier (Namn) VALUES (N'Deckare');
    DECLARE @Deckare int = SCOPE_IDENTITY();

    INSERT INTO Leverantörer (Namn, Epost)
    VALUES (N'Bokdistribution AB', N'kontakt@bokdistribution.example.com');
    DECLARE @Bokdistribution int = SCOPE_IDENTITY();
    INSERT INTO Leverantörer (Namn, Epost)
    VALUES (N'Läsarnas grossist AB', N'kontakt@lasarnas.example.com');
    DECLARE @Lasarnas int = SCOPE_IDENTITY();

    UPDATE b
    SET FörlagID = d.FörlagID, KategoriID = d.KategoriID,
        LeverantörID = d.LeverantörID
    FROM Böcker AS b
    JOIN (VALUES
        ('9789129684823', @Raben,    @Barn,    @Bokdistribution),
        ('9780000000002', @Berattar, @Barn,    @Lasarnas),
        ('9780000000019', @Berattar, @Romaner, @Bokdistribution),
        ('9780000000026', @Nord,     @Romaner, @Lasarnas),
        ('9780000000033', @Nord,     @Romaner, @Bokdistribution),
        ('9780000000040', @Berattar, @Romaner, @Lasarnas),
        ('9780000000057', @Berattar, @Barn,    @Bokdistribution),
        ('9780000000064', @Nord,     @Deckare, @Lasarnas),
        ('9780000000071', @Nord,     @Deckare, @Bokdistribution),
        ('9780000000088', @Berattar, @Deckare, @Lasarnas)
    ) AS d(ISBN, FörlagID, KategoriID, LeverantörID) ON b.ISBN13 = d.ISBN;

    INSERT INTO Kunder (Förnamn, Efternamn, Epost)
    VALUES (N'Lisa', N'Exempel', N'lisa@example.com');
    DECLARE @Lisa int = SCOPE_IDENTITY();
    INSERT INTO Kunder (Förnamn, Efternamn, Epost)
    VALUES (N'Omar', N'Exempel', N'omar@example.com');
    DECLARE @Omar int = SCOPE_IDENTITY();

    DECLARE @Bokhornan int = (SELECT ID FROM Butiker WHERE Butiksnamn = N'Bokhörnan');
    DECLARE @Bokglantan int = (SELECT ID FROM Butiker WHERE Butiksnamn = N'Bokgläntan');
    DECLARE @Boklyktan int = (SELECT ID FROM Butiker WHERE Butiksnamn = N'Boklyktan');

    INSERT INTO Ordrar (KundID, ButikID, Orderdatum)
    VALUES (@Lisa, @Bokhornan, '2026-12-08T10:00:00');
    DECLARE @Order1 int = SCOPE_IDENTITY();
    INSERT INTO Orderrader (OrderID, ISBN, Antal, Styckpris) VALUES
        (@Order1, '9789129684823', 2, 149.00),
        (@Order1, '9780000000019', 2, 179.00);

    INSERT INTO Ordrar (KundID, ButikID, Orderdatum)
    VALUES (@Omar, @Bokglantan, '2026-12-09T14:30:00');
    DECLARE @Order2 int = SCOPE_IDENTITY();
    INSERT INTO Orderrader (OrderID, ISBN, Antal, Styckpris) VALUES
        (@Order2, '9780000000002', 1, 200.00),
        (@Order2, '9780000000064', 3, 209.00);

    INSERT INTO Ordrar (KundID, ButikID, Orderdatum)
    VALUES (@Lisa, @Boklyktan, '2026-12-10T11:15:00');
    DECLARE @Order3 int = SCOPE_IDENTITY();
    INSERT INTO Orderrader (OrderID, ISBN, Antal, Styckpris) VALUES
        (@Order3, '9780000000026', 1, 189.00);

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
