-- ============================================================
-- 05_joins.sql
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


