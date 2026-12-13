-- ============================================================
-- 07_vyer.sql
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
--   Börja med din fråga från TODO 2 i 05_joins.sql.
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


