-- ============================================================
-- queries.sql
-- Alla SQL-frågor i ClipsDB, med kommentarer som förklarar syftet.
-- Körs efter schema.sql och data.sql.
--
-- Innehåll:
--   Del 1  CRUD: INSERT, SELECT, UPDATE och DELETE         (krav 6)
--   Del 2  Sökning med WHERE/LIKE, sortering och sidor      (krav 7)
--   Del 3  JOIN, även Many-to-Many via Favorites            (krav 8)
--   Del 4  Rapporter med GROUP BY och COUNT/SUM/AVG         (krav 9)
--   Del 5  Vyn v_ClipOverview, som Python-programmet läser  (krav 10)
-- ============================================================



-- ============================================================
-- DEL 1 AV 5: CRUD
-- Guidens Steg 6 (krav 6)
-- CRUD = Create, Read, Update, Delete
--        INSERT, SELECT, UPDATE, DELETE
-- ============================================================
--
-- TODO-LISTA  (bocka av genom att byta [ ] mot [x])
--
-- [x] 1. CREATE: lägg till en favorit med INSERT
-- [x] 2. READ:   visa alla klipp med SELECT
-- [x] 3. UPDATE: ändra titeln på ett klipp
-- [x] 4. DELETE: ta bort favoriten från TODO 1
-- [x] 5. Kör hela filen i DBeaver (Alt + X) och kontrollera resultatet
--
-- Regler från lektion 2:
--   - Kör alltid en SELECT med samma WHERE FÖRE UPDATE och DELETE,
--     så att du ser vilken rad du ändrar.
--   - Utan WHERE ändras eller raderas ALLA rader i tabellen.
--   - Skriv en kommentar ovanför varje fråga: vad gör den på klippsidan?
-- ============================================================

USE ClipsDB;


-- ------------------------------------------------------------
-- TODO 1: CREATE (INSERT)
--   På sidan: användare 3 (bob_johnson) sparar klipp 1 som favorit.
--   Tabell:   Favorites
--   Kolumner: user_id, clip_id, saved_on
--   Värden:   3, 1, dagens datum som 'ÅÅÅÅ-MM-DD'
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
INSERT INTO Favorites (user_id, clip_id, saved_on) VALUES
    (3, 1, CURDATE());




-- ------------------------------------------------------------
-- TODO 2: READ (SELECT)
--   På sidan: visa en lista med alla klipp.
--   Tabell:   Clips
--   Kolumner: clip_id, title, view_count
--   Använd alias: FROM Clips AS c
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT c.clip_id, c.title, c.view_count
FROM Clips AS c;


-- Admin ändrar titeln på klipp 3 till 'Warzone Clutch 1v4'.
-- ------------------------------------------------------------
-- TODO 3: UPDATE
--   På sidan: admin rättar titeln på klipp 3.
--   Tre frågor i rad:
--     a) SELECT klipp 3 (före)
--     b) UPDATE titeln på klipp 3 till 'Warzone Clutch 1v4'
--     c) SELECT klipp 3 igen (efter)
--   WHERE ska vara samma i alla tre: c.clip_id = 3
-- ------------------------------------------------------------
-- Skriv din kod här:
SELECT c.clip_id, c.title, c.view_count
FROM Clips AS c
WHERE c.clip_id = 3;
UPDATE Clips AS c
SET title = 'Warzone Clutch 1v4'
WHERE c.clip_id = 3;
-- Kontroll: titeln ska nu vara 'Warzone Clutch 1v4'
SELECT c.clip_id, c.title, c.view_count
FROM Clips AS c
WHERE c.clip_id = 3;
-- ------------------------------------------------------------
-- TODO 4: DELETE
--   På sidan: användare 3 tar bort favoriten igen.
--   Tre frågor i rad:
--     a) SELECT favoriten (före)
--     b) DELETE favoriten
--     c) SELECT favoriten igen (efter, ska ge 0 rader)
--   WHERE ska vara samma i alla tre: f.user_id = 3 AND f.clip_id = 1
--
--   Tips: eftersom TODO 4 tar bort det TODO 1 la till,
--   kan du köra hela filen flera gånger utan fel.
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT f.user_id, f.clip_id, f.saved_on
FROM Favorites AS f
WHERE f.user_id = 3 AND f.clip_id = 1;
DELETE FROM Favorites AS f
WHERE f.user_id = 3 AND f.clip_id = 1;
-- Kontroll: ska ge 0 rader, favoriten är borttagen
SELECT f.user_id, f.clip_id, f.saved_on
FROM Favorites AS f
WHERE f.user_id = 3 AND f.clip_id = 1;


-- ============================================================
-- DEL 2 AV 5: SÖKNING, SORTERING OCH SIDOR
-- Guidens Steg 7 (krav 7)
-- Sökning med WHERE och LIKE, sortering med ORDER BY
-- och sidor med LIMIT och OFFSET.
-- ============================================================
--
-- TODO-LISTA  (bocka av genom att byta [ ] mot [x])
--
-- [x] 1. SÖK:      klipp vars titel innehåller ett ord (LIKE)
-- [x] 2. FILTRERA: klipp med minst 10 000 visningar (WHERE)
-- [x] 3. SORTERA:  alla klipp, mest visade först (ORDER BY)
-- [x] 4. SIDOR:    sida 1 och sida 2 med 3 klipp per sida (LIMIT/OFFSET)
-- [x] 5. Kör hela filen i DBeaver (Alt + X) och kontrollera resultatet
--
-- Regler från lektion 2:
--   - % i LIKE betyder "vad som helst, noll eller fler tecken".
--   - '%ord%' hittar ordet var som helst i texten.
--   - Sidor behöver ALLTID samma ORDER BY, annars kan klipp hamna på fel sida.
--   - OFFSET = (sidnummer - 1) × antal per sida
-- ============================================================

USE ClipsDB;


-- ------------------------------------------------------------
-- TODO 1: SÖK (WHERE + LIKE)
--   På sidan: besökaren skriver "Clutch" i sökrutan.
--   Tabell:   Clips
--   Kolumner: clip_id, title
--   Villkor:  titeln INNEHÅLLER ordet Clutch
--   Förväntat: 2 klipp (Warzone Clutch 1v4 och Valorant Clutch Round)
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT c.clip_id, c.title
FROM Clips AS c
WHERE c.title LIKE '%Clutch%';



-- ------------------------------------------------------------
-- TODO 2: FILTRERA (WHERE med jämförelse)
--   På sidan: visa bara populära klipp.
--   Tabell:   Clips
--   Kolumner: clip_id, title, view_count
--   Villkor:  view_count är 10000 eller mer  (tal skrivs UTAN citattecken)
--   Förväntat: 6 klipp
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT c.clip_id, c.title, c.view_count
FROM Clips AS c
WHERE c.view_count >= 10000;



-- ------------------------------------------------------------
-- TODO 3: SORTERA (ORDER BY)
--   På sidan: topplista med mest visade klipp först.
--   Tabell:   Clips
--   Kolumner: clip_id, title, view_count
--   Sortering: view_count störst först (DESC),
--              sedan clip_id minst först (ASC) om två klipp har lika många
--   Förväntat: klipp 1 (15200 visningar) överst, klipp 5 (8700) längst ner
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT c.clip_id, c.title, c.view_count
FROM Clips AS c
ORDER BY c.view_count DESC, c.clip_id ASC;



-- ------------------------------------------------------------
-- TODO 4: SIDOR (LIMIT + OFFSET)
--   På sidan: topplistan visas 3 klipp i taget.
--   Skriv TVÅ frågor, båda med samma ORDER BY som i TODO 3:
--     a) Sida 1: LIMIT 3 OFFSET 0  →  förväntat klipp 1, 6, 3
--     b) Sida 2: LIMIT 3 OFFSET 3  →  förväntat klipp 8, 4, 9
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT c.clip_id, c.title, c.view_count
FROM Clips AS c
ORDER BY c.view_count DESC, c.clip_id ASC
LIMIT 3 OFFSET 0; 

-- Sida 2 av topplistan.
SELECT c.clip_id, c.title, c.view_count
FROM Clips AS c
ORDER BY c.view_count DESC, c.clip_id ASC
LIMIT 3 OFFSET 3;


-- ============================================================
-- DEL 3 AV 5: JOIN
-- Guidens Steg 8 (krav 8)
-- Kombinera information från flera tabeller med JOIN.
-- ============================================================
--
-- TODO-LISTA  (bocka av genom att byta [ ] mot [x])
--
-- [x] 1. INNER JOIN: klipp med streamerns namn            (2 tabeller)
-- [x] 2. INNER JOIN: klipp med streamer OCH spel          (3 tabeller)
-- [x] 3. Many-to-Many: användare och deras favoritklipp  (3 tabeller via Favorites)
-- [x] 4. LEFT JOIN: alla spel, även de utan klipp
-- [x] 5. LEFT JOIN + IS NULL: spel som saknar klipp
-- [x] 6. LEFT JOIN + IS NULL: användare som saknar favoriter
-- [x] 7. Kör hela filen i DBeaver (Alt + X) och kontrollera resultatet
--
-- Regler från lektion 4:
--   - ON säger vilka kolumner som ska matcha: FK = PK.
--   - INNER JOIN tar bara med rader som matchar på båda sidor.
--   - LEFT JOIN behåller ALLA rader i vänstra tabellen (den efter FROM)
--     och sätter NULL där ingen matchning finns.
--   - Saknad matchning testas på en kolumn som aldrig är NULL, t.ex. ett ID.
-- ============================================================

USE ClipsDB;


-- ------------------------------------------------------------
-- TODO 1: INNER JOIN, 2 tabeller
--   På sidan: klipplistan visar streamerns namn bredvid titeln.
--   Tabeller: Clips AS c  och  Streamers AS s
--   Koppling: c.streamer_id = s.streamer_id
--   Kolumner: c.clip_id, c.title, s.display_name
--   Sortera:  c.clip_id ASC
--   Förväntat: 10 rader, klipp 1 har streamern "kai cenat"
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT c.clip_id, c.title, s.display_name
FROM Clips AS c
INNER JOIN Streamers AS s ON c.streamer_id = s.streamer_id
ORDER BY c.clip_id ASC;



-- ------------------------------------------------------------
-- TODO 2: INNER JOIN, 3 tabeller
--   På sidan: klipplistan visar både streamer och spel.
--   Börja med TODO 1 och lägg till en JOIN till:
--   Tabell:   Games AS g
--   Koppling: c.game_id = g.game_id
--   Kolumner: c.clip_id, c.title, s.display_name, g.game_name
--   Sortera:  c.clip_id ASC
--   Förväntat: 10 rader, klipp 1 är "Fortnite"
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT c.clip_id, c.title, s.display_name, g.game_name
FROM Clips AS c
INNER JOIN Streamers AS s ON c.streamer_id = s.streamer_id
INNER JOIN Games AS g ON c.game_id = g.game_id
ORDER BY c.clip_id ASC; 



-- ------------------------------------------------------------
-- TODO 3: Many-to-Many via kopplingstabellen Favorites
--   På sidan: "Mina favoriter" för varje användare.
--   Tabeller: Users AS u  →  Favorites AS f  →  Clips AS c
--   Kopplingar: f.user_id = u.user_id
--               c.clip_id = f.clip_id
--   Kolumner: u.username, c.title, f.saved_on
--   Sortera:  u.user_id ASC, c.clip_id ASC
--   Förväntat: 10 rader (en per favorit). john_doe syns 3 gånger.
-- ------------------------------------------------------------
-- Skriv din kod här:
SELECT u.username, c.title, f.saved_on
FROM Users AS u
INNER JOIN Favorites AS f ON u.user_id = f.user_id
INNER JOIN Clips     AS c ON c.clip_id = f.clip_id
ORDER BY u.user_id ASC, c.clip_id ASC;



-- ------------------------------------------------------------
-- TODO 4: LEFT JOIN, alla spel
--   På sidan: spellistan visar alla spel, även de utan klipp.
--   Tabeller: Games AS g  LEFT JOIN  Clips AS c
--   Koppling: c.game_id = g.game_id
--   Kolumner: g.game_id, g.game_name, c.title
--   Sortera:  g.game_id ASC, c.clip_id ASC
--   Förväntat: 15 rader. Spel 6–10 har NULL i title.
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT g.game_id, g.game_name, c.title
FROM Games AS g
LEFT JOIN Clips AS c ON c.game_id = g.game_id
ORDER BY g.game_id ASC, c.clip_id ASC;



-- ------------------------------------------------------------
-- TODO 5: Spel som saknar klipp
--   Samma som TODO 4, men:
--   Kolumner: g.game_id, g.game_name
--   Villkor:  WHERE c.clip_id IS NULL
--   Förväntat: 5 spel (Counter-Strike 2, League of Legends,
--              Apex Legends, PUBG, Overwatch)
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT g.game_id, g.game_name
FROM Games AS g
LEFT JOIN Clips AS c ON c.game_id = g.game_id
WHERE c.clip_id IS NULL;



-- ------------------------------------------------------------
-- TODO 6: Användare som saknar favoriter
--   Tabeller: Users AS u  LEFT JOIN  Favorites AS f
--   Koppling: f.user_id = u.user_id
--   Kolumner: u.user_id, u.username
--   Villkor:  WHERE f.user_id IS NULL
--   Förväntat: 1 användare (charlie_brown)
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT u.user_id, u.username
FROM Users AS u
LEFT JOIN Favorites AS f ON f.user_id = u.user_id
WHERE f.user_id IS NULL;


-- ============================================================
-- DEL 4 AV 5: RAPPORTER MED GROUP BY
-- Krav 9: en rapport med GROUP BY (lektion 5)
-- Räkna och summera per grupp, t.ex. per spel eller per streamer.
-- ============================================================
--
-- TODO-LISTA  (bocka av genom att byta [ ] mot [x])
--
-- [x] 1. Antal klipp per spel            (COUNT + GROUP BY + LEFT JOIN)
-- [x] 2. Lägg till totala visningar      (SUM + COALESCE)
-- [x] 3. Topplista per streamer          (COUNT, SUM, AVG + ORDER BY)
-- [x] 4. Kontrollera summan för hand
-- [x] 5. Kör hela filen i DBeaver (Alt + X) och kontrollera resultatet
--
-- Regler från lektion 5:
--   - GROUP BY slår ihop rader som har samma värde till EN rad per grupp.
--   - COUNT, SUM och AVG räknar ut ett värde för varje grupp.
--   - Alla kolumner i SELECT som INTE räknas ut ska stå i GROUP BY.
--   - COUNT(c.clip_id) räknar bara rader där clip_id inte är NULL,
--     så en grupp utan klipp får 0.
--   - SUM av bara NULL blir NULL. COALESCE(..., 0) byter NULL mot 0.
--   - AS ger den uträknade kolumnen ett namn, t.ex. AS antal_klipp.
-- ============================================================

USE ClipsDB;


-- ------------------------------------------------------------
-- TODO 1: Antal klipp per spel
--   På sidan: "Spel och hur många klipp de har".
--   Tabeller: Games AS g  LEFT JOIN  Clips AS c
--   Koppling: c.game_id = g.game_id
--   Kolumner: g.game_id, g.game_name, COUNT(c.clip_id) AS antal_klipp
--   Gruppera: GROUP BY g.game_id, g.game_name
--   Sortera:  g.game_id ASC
--   Förväntat: 10 rader. Spel 1–5 har 2 klipp, spel 6–10 har 0.
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT g.game_id, g.game_name, COUNT(c.clip_id) AS antal_klipp
FROM Games AS g
LEFT JOIN Clips AS c ON c.game_id = g.game_id
GROUP BY g.game_id, g.game_name
ORDER BY g.game_id ASC;



-- ------------------------------------------------------------
-- TODO 2: Lägg till totala visningar per spel
--   Kopiera TODO 1 och lägg till en kolumn till i SELECT:
--   COALESCE(SUM(c.view_count), 0) AS totala_visningar
--   Förväntat: Fortnite 29500, Minecraft 19000, Warzone 25900,
--              GTA 6 22000, Valorant 17600, spel 6–10 har 0.
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT g.game_id, g.game_name, COUNT(c.clip_id) AS antal_klipp,
       COALESCE(SUM(c.view_count), 0) AS totala_visningar
FROM Games AS g
LEFT JOIN Clips AS c ON c.game_id = g.game_id
GROUP BY g.game_id, g.game_name
ORDER BY g.game_id ASC;



-- ------------------------------------------------------------
-- TODO 3: Topplista per streamer
--   Tabeller: Streamers AS s  LEFT JOIN  Clips AS c
--   Koppling: c.streamer_id = s.streamer_id
--   Kolumner: s.display_name,
--             COUNT(c.clip_id)               AS antal_klipp,
--             COALESCE(SUM(c.view_count), 0) AS totala_visningar,
--             ROUND(AVG(c.view_count), 0)    AS snitt_visningar
--   Gruppera: GROUP BY s.streamer_id, s.display_name
--   Sortera:  totala_visningar DESC, s.streamer_id ASC
--   Förväntat: kai cenat överst (29500), The Burnt Peanut sist (17600).
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT s.display_name,
       COUNT(c.clip_id) AS antal_klipp,
       COALESCE(SUM(c.view_count), 0) AS totala_visningar,
       ROUND(AVG(c.view_count), 0) AS snitt_visningar
FROM Streamers AS s
LEFT JOIN Clips AS c ON c.streamer_id = s.streamer_id
GROUP BY s.streamer_id, s.display_name
ORDER BY totala_visningar DESC, s.streamer_id ASC;



-- ------------------------------------------------------------
-- TODO 4: Kontrollera summan för hand
--   Skriv en fråga UTAN GROUP BY som räknar alla klipp i Clips:
--   Kolumner: COUNT(*) AS alla_klipp, SUM(view_count) AS alla_visningar
--   Lägg sedan ihop kolumnen totala_visningar från TODO 2 på papper.
--   Båda ska bli 114000. Annars har någon grupp blivit fel.
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT COUNT(*) AS alla_klipp, SUM(view_count) AS alla_visningar
FROM Clips;


-- ============================================================
-- DEL 5 AV 5: VYN v_ClipOverview
-- Krav 10: minst en VIEW (lektion 6)
-- En vy är en SPARAD SELECT-fråga som man kan läsa som en tabell.
-- Python-programmet ska senare läsa från den här vyn.
-- ============================================================
--
-- TODO-LISTA  (bocka av genom att byta [ ] mot [x])
--
-- [x] 1. Skapa vyn v_ClipOverview          (CREATE OR REPLACE VIEW)
-- [x] 2. Läs allt från vyn                 (SELECT * FROM vyn)
-- [x] 3. Använd vyn med WHERE och ORDER BY (som en vanlig tabell)
-- [x] 4. Kör hela filen i DBeaver (Alt + X) och kontrollera resultatet
--
-- Regler från lektion 6:
--   - CREATE OR REPLACE skapar vyn, eller byter ut den om den redan finns.
--     Då kan filen köras flera gånger utan fel.
--   - SQL SECURITY INVOKER betyder att den som LÄSER vyn måste ha
--     rätt att läsa tabellerna bakom den.
--   - Vyn sparar FRÅGAN, inte datan. Ändras ett klipp syns det direkt i vyn.
--   - Läraren döper vyer med v_ först, t.ex. v_CourseStatistics.
-- ============================================================

USE ClipsDB;


-- ------------------------------------------------------------
-- TODO 1: Skapa vyn v_ClipOverview
--   På sidan: klipplistan med streamer och spel, färdig att visa.
--   Börja med din fråga från TODO 2 i Del 3 (JOIN) ovanför.
--   Skriv först raden:
--     CREATE OR REPLACE SQL SECURITY INVOKER VIEW v_ClipOverview AS
--   och sedan SELECT-frågan direkt under.
--   Kolumner: c.clip_id, c.title, c.view_count, c.created_on,
--             s.display_name AS streamer, g.game_name AS game
--   OBS: ingen ORDER BY inne i vyn. Sortera när du läser från den.
--   Förväntat: DBeaver svarar bara att frågan kördes (0 rader).
-- ------------------------------------------------------------
-- Skriv din kod här:
USE ClipsDB;
CREATE OR REPLACE SQL SECURITY INVOKER VIEW v_ClipOverview AS
SELECT c.clip_id, c.title, c.view_count, c.created_on,
       s.display_name AS streamer, g.game_name AS game
FROM Clips AS c
INNER JOIN Streamers AS s ON c.streamer_id = s.streamer_id
INNER JOIN Games AS g ON c.game_id = g.game_id;



-- ------------------------------------------------------------
-- TODO 2: Läs allt från vyn
--   SELECT * FROM v_ClipOverview
--   Sortera: clip_id ASC
--   Förväntat: 10 rader med kolumnerna
--   clip_id, title, view_count, created_on, streamer, game
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT * FROM v_ClipOverview
ORDER BY clip_id ASC;



-- ------------------------------------------------------------
-- TODO 3: Använd vyn som en vanlig tabell
--   Visa bara Fortnite-klippen, mest visade först.
--   Kolumner: title, streamer, view_count
--   Villkor:  WHERE game = 'Fortnite'
--   Sortera:  view_count DESC
--   Förväntat: 2 rader. Epic Fortnite Victory (15200) överst,
--              Fortnite Build Battle (14300) under.
--   Lägg märke till: inga JOIN behövs här. Vyn har redan gjort dem!
-- ------------------------------------------------------------
-- Skriv din kod här:
Use ClipsDB;
SELECT title, streamer, view_count
FROM v_ClipOverview
WHERE game = 'Fortnite'
ORDER BY view_count DESC;
