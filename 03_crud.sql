-- ============================================================
-- 03_crud.sql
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
