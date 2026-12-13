-- ============================================================
-- 02_testdata.sql
-- Guidens Steg 5 (krav 5)
-- Testdata med INSERT.
-- ============================================================
--
-- TODO-LISTA  (bocka av genom att byta [ ] mot [x])
--
-- [x] 1. Lägg in 5 streamers
-- [x] 2. Lägg in 5 spel
-- [x] 3. Lägg in 5 användare
-- [x] 4. Lägg in 10 klipp
-- [x] 5. Lägg in 10 favoriter
-- [x] 6. Kontrollera varje tabell med en SELECT
--
-- Ordningen är viktig: föräldrar före barn, samma som i 01_struktur.sql.
-- Clips behöver streamers och spel som redan finns.
-- Favorites behöver användare och klipp som redan finns.
--
-- ID-kolumnerna (streamer_id, game_id, user_id, clip_id) skriver du INTE.
-- AUTO_INCREMENT ger dem 1, 2, 3 ... i den ordning raderna läggs in.
-- ============================================================

USE ClipsDB;


-- ------------------------------------------------------------
-- TODO 1: Streamers  (5 rader)
--   Kolumner att fylla i: display_name, twitch_login
--   twitch_login måste vara unikt: ingen får ha samma.
--   Tips: använd streamers som finns på er egen klippsida.
-- ------------------------------------------------------------
-- Skriv din kod här:
INSERT INTO Streamers (display_name, twitch_login) VALUES
    ('kai cenat', 'kaicenat'),
    ('I Show Speed', 'IShowSpeed'),
    ('XQC', 'XQC'),
    ('Ludwig Ahgren', 'LUWDIG'),
    ('The Burnt Peanut', 'TheBurntPeanut'); 



-- ------------------------------------------------------------
-- TODO 2: Games  (5 rader)
--   Kolumn att fylla i: game_name
--   Låt det femte spelet INTE få några klipp senare.
--   Då kan vi hitta "spel utan klipp" med LEFT JOIN i steg 8.
-- ------------------------------------------------------------
-- Skriv din kod här:
INSERT INTO Games (game_name) VALUES
    ('Fortnite'),
    ('Minecraft'),
    ('Call of Duty: Warzone'),
    ('GTA 6'),
    ('Valorant'),
    ('Counter-Strike 2'),
    ('League of Legends'),
    ('Apex Legends'),
    ('PUBG'),
    ('Overwatch');



-- ------------------------------------------------------------
-- TODO 3: Users  (5 rader)
--   Kolumner att fylla i: username, email, joined_on
--   username måste vara unikt.
--   Låt minst en användare sakna e-post: skriv NULL (utan citattecken).
--   Datum skrivs 'ÅÅÅÅ-MM-DD', till exempel '2026-11-01'.
-- ------------------------------------------------------------
-- Skriv din kod här:
INSERT INTO Users (username, email, joined_on) VALUES
    ('john_doe', 'john.doe@example.com', '2023-01-01'),
    ('jane_smith', 'jane.smith@example.com', '2023-02-01'),
    ('bob_johnson', NULL, '2023-03-01'),
    ('alice_williams', 'alice.williams@example.com', '2023-04-01'),
    ('charlie_brown', 'charlie.brown@example.com', '2023-05-01');



-- ------------------------------------------------------------
-- TODO 4: Clips  (10 rader)
--   Kolumner att fylla i: title, clip_url, view_count, created_on,
--                         streamer_id, game_id
--   streamer_id måste vara 1-5 (de streamers du la in i TODO 1).
--   game_id måste vara 1-4 (spel 5 ska inte ha några klipp).
--   view_count är ett tal UTAN citattecken, till exempel 15200.
-- ------------------------------------------------------------
-- Skriv din kod här:
INSERT INTO Clips (title, clip_url, view_count, created_on, streamer_id, game_id) VALUES
    ('Epic Fortnite Victory', 'https://clips.twitch.tv/EpicFortniteVictory', 15200, '2023-06-01', 1, 1),
    ('Minecraft Speedrun', 'https://clips.twitch.tv/MinecraftSpeedrun', 9800, '2023-06-02', 2, 2),
    ('Warzone Clutch', 'https://clips.twitch.tv/WarzoneClutch', 13400, '2023-06-03', 3, 3),
    ('GTA 6 Heist', 'https://clips.twitch.tv/GTA6Heist', 11200, '2023-06-04', 4, 4),
    ('Valorant Ace', 'https://clips.twitch.tv/ValorantAce', 8700, '2023-06-05', 5, 5),
    ('Fortnite Build Battle', 'https://clips.twitch.tv/FortniteBuildBattle', 14300, '2023-06-06', 1, 1),
    ('Minecraft Hardcore Mode', 'https://clips.twitch.tv/MinecraftHardcoreMode', 9200, '2023-06-07', 2, 2),
    ('Warzone Sniper Shot', 'https://clips.twitch.tv/WarzoneSniperShot', 12500, '2023-06-08', 3, 3),
    ('GTA 6 Car Chase', 'https://clips.twitch.tv/GTA6CarChase', 10800, '2023-06-09', 4, 4),
    ('Valorant Clutch Round', 'https://clips.twitch.tv/ValorantClutchRound', 8900, '2023-06-10', 5, 5);



-- ------------------------------------------------------------
-- TODO 5: Favorites  (10 rader)
--   Kolumner att fylla i: user_id, clip_id, saved_on
--   user_id måste vara 1-4 (låt användare 5 sakna favoriter).
--   clip_id måste vara 1-10.
--   Samma par (user_id, clip_id) får inte förekomma två gånger.
-- ------------------------------------------------------------
-- Skriv din kod här:
INSERT INTO Favorites (user_id, clip_id, saved_on) VALUES
    (1, 1, '2023-06-11'),
    (1, 2, '2023-06-12'),
    (2, 3, '2023-06-13'),
    (2, 4, '2023-06-14'),
    (3, 5, '2023-06-15'),
    (3, 6, '2023-06-16'),
    (4, 7, '2023-06-17'),
    (4, 8, '2023-06-18'),
    (1, 9, '2023-06-19'),
    (2, 10, '2023-06-20');
