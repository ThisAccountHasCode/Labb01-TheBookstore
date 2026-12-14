# Labb 1 – Designa en databas för en bokhandel

Databasen använder Microsoft SQL Server och T-SQL. SQL-filerna kan redigeras i Visual Studio Code och köras med `sqlcmd`. SQL Server Management Studio (SSMS) används för databasadministration, ER-diagram och säkerhetskopiering.

## Databasens omfattning

Databasen innehåller författare, böcker, butiker, lagersaldon, förlag, leverantörer, kunder, ordrar, orderrader och kategorier. Böcker och författare kopplas samman via `BokFörfattare` så att en bok kan ha flera författare.

Vyerna `TitlarPerFörfattare` och `FörsäljningPerKategori` sammanställer information för bokhandeln. Proceduren `FlyttaBok` flyttar böcker mellan butiker med en transaktion och integritetskontroller.

## Projektstruktur

- `sql/01_CreateDatabase.sql` – skapar databasen.
- `sql/02_CreateTables.sql` – skapar tabeller, nycklar och integritetsregler.
- `sql/03_InsertDemoData.sql` – lägger in grundläggande demonstrationsdata.
- `sql/04_CreateViews.sql` – skapar vyn `TitlarPerFörfattare`.
- `sql/04b_CreateSalesView.sql` – skapar vyn `FörsäljningPerKategori`.
- `sql/05_CreateProcedures.sql` – skapar proceduren `FlyttaBok`.
- `sql/test_two_authors.sql` – lägger in fiktiva testdata för flera författare och butiker.
- `sql/08_CompleteDemoData.sql` – lägger in ytterligare fiktiva demonstrationsdata och lagersaldon.
- `sql/09_ExpandDemoData.sql` – kompletterar förlag, kategorier, leverantörer, kunder och försäljning.
- `backup/.gitkeep` – behåller säkerhetskopieringsmappen i Git.
- `.gitignore` – undantar bland annat databasfiler, säkerhetskopior och lokala hemligheter.

## Arbetsgång

Kör skapandeskripten mot en ny databas innan demonstrationsdata läggs in. Skriptet `test_two_authors.sql` förutsätter grunddata från `03_InsertDemoData.sql`, och `08_CompleteDemoData.sql` förutsätter båda dessa skript. `09_ExpandDemoData.sql` körs efter `08_CompleteDemoData.sql`. Skripten är inte avsedda att köras upprepade gånger mot samma databas.

ER-diagrammet sparas i databasen via SSMS. Skapa och kontrollera en fullständig `.bak`-säkerhetskopia efter de sista databasändringarna. Mappen `backup/` är avsedd för lokala säkerhetskopior; `.bak`-filer ignoreras av Git.
