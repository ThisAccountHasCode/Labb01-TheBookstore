# Labb 1 – Designa en databas för en bokhandel

Databasens design och implementation görs av studenten. Målmiljön är Microsoft SQL Server med T-SQL, Visual Studio Code för utveckling och SQL Server Management Studio (SSMS) för databasadministration.

## Planerad omfattning

Planerade entiteter är Författare, Böcker, Butiker, LagerSaldo, Förlag, Kunder, Ordrar, Kategorier, Orderrader och BokFörfattare. Anställda är en valfri ytterligare entitet. Designen ska undersöka primärnycklar, främmande nycklar, integritetsregler, tredje normalformen (3NF) och många-till-många-relationen mellan böcker och författare.

Planerade funktioner omfattar realistiska demonstrationsdata, vyerna TitlarPerFörfattare och FörsäljningPerKategori samt proceduren FlyttaBok med transaktionsintegritet och samtidighetshantering. Ett databasintegrerat ER-diagram planeras i SSMS och en säkerhetskopia i .bak-format ska kunna skapas.

## Projektstruktur och filernas ansvar

- `sql/01_CreateDatabase.sql` – skapande av databasen.
- `sql/02_CreateTables.sql` – tabeller, nycklar och integritetsregler.
- `sql/03_InsertDemoData.sql` – demonstrationsdata.
- `sql/04_CreateViews.sql` – vyer och sammanställningar.
- `sql/05_CreateProcedures.sql` – lagrade procedurer.
- `sql/06_TestDatabase.sql` – tester av databasens funktion och integritet.
- `sql/07_BackupDatabase.sql` – säkerhetskopiering till .bak.
- `docs/DatabaseDesign.md` – databasdesign och designbeslut.
- `docs/Requirements.md` – krav och avgränsningar.
- `docs/Normalization.md` – normalisering och motivering.
- `docs/TestPlan.md` – testfall och resultat.
- `docs/ERDiagram.md` – dokumentation av ER-diagrammet i SSMS.
- `backup/.gitkeep` – behåller den tomma säkerhetskopieringsmappen i Git.
- `.gitignore` – undantar bland annat databasfiler, säkerhetskopior och lokala hemligheter.
- `README.md` – projektets struktur och planerade arbetsgång.

## Föreslagen arbetsgång

1. Samla krav och avgränsningar i `docs/Requirements.md`.
2. Utforma databasen, dokumentera beslut och undersök normalisering i dokumenten under `docs/`.
3. Implementera T-SQL-filerna i Visual Studio Code när designen är tillräckligt genomarbetad; följ den numrerade ordningen där beroendena kräver det.
4. Administrera databasen i SSMS och skapa det databasintegrerade ER-diagrammet där. Dokumentera diagrammet i `docs/ERDiagram.md`.
5. Planera och genomför tester, inklusive integritet, vyer, transaktioner och samtidighet. Dokumentera resultaten i `docs/TestPlan.md`.
6. Skapa och kontrollera en .bak-säkerhetskopia. Mappen `backup/` är avsedd för lokala säkerhetskopior och .bak-filer ignoreras av Git.
