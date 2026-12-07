-- Skapa lagrade procedurer
-- Syfte: Förbereda databasens lagrade procedurer.
CREATE PROCEDURE FlyttaBok
    @FrånButikID int,
    @TillButikID int,
    @ISBN char(13),
    @Antal int = 1
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF @FrånButikID IS NULL OR @TillButikID IS NULL OR @ISBN IS NULL
        THROW 50001, N'Butiker och ISBN måste anges.', 1;

    IF @Antal IS NULL OR @Antal <= 0
        THROW 50002, N'Antalet måste vara större än noll.', 1;

    IF @FrånButikID = @TillButikID
        THROW 50003, N'Källbutik och målbutik måste vara olika.', 1;

    BEGIN TRY
        BEGIN TRANSACTION;

        IF NOT EXISTS (SELECT 1 FROM Butiker WHERE ID = @TillButikID)
            THROW 50004, N'Målbutiken finns inte.', 1;

        -- Dra av bara om det finns tillräckligt många exemplar.
        UPDATE LagerSaldo
        SET Antal = Antal - @Antal
        WHERE ButikID = @FrånButikID
          AND ISBN = @ISBN
          AND Antal >= @Antal;

        IF @@ROWCOUNT = 0
            THROW 50005, N'Källbutiken saknar boken eller har för få exemplar.', 1;

        -- Lås målradens plats tills transaktionen är klar,
        -- även om det inte finns någon rad där ännu.
        DECLARE @MålAntal int;

        SELECT @MålAntal = Antal
        FROM LagerSaldo WITH (UPDLOCK, HOLDLOCK)
        WHERE ButikID = @TillButikID
          AND ISBN = @ISBN;

        IF @MålAntal IS NULL
            INSERT INTO LagerSaldo (ButikID, ISBN, Antal)
            VALUES (@TillButikID, @ISBN, @Antal);
        ELSE
            UPDATE LagerSaldo
            SET Antal = Antal + @Antal
            WHERE ButikID = @TillButikID
              AND ISBN = @ISBN;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;
