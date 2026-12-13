-- ============================================================
-- 01_struktur.sql
-- Guidens Steg 3–4 (krav 3–4)
-- Skapar databasen och alla tabeller med PK, FK och raderingsregler.
-- ============================================================
--
-- TODO-LISTA  (bocka av genom att byta [ ] mot [x])
--
-- [x] 1. Skriv tabellen Streamers
-- [x] 2. Skriv tabellen Games
-- [x] 3. Skriv tabellen Users
-- [x] 4. Skriv tabellen Clips        (har två FOREIGN KEY)
-- [x] 5. Skriv tabellen Favorites    (kopplingstabell, Many-to-Many)
-- [x] 6. Kör hela filen i DBeaver   (Alt + X)
-- [x] 7. Kontrollera med SHOW TABLES och DESCRIBE
--
-- Ordningen är viktig: föräldrar före barn.
-- Clips pekar på Streamers och Games, så de måste finnas först.
-- Favorites pekar på Users och Clips, så den kommer sist.
-- ============================================================

CREATE DATABASE IF NOT EXISTS ClipsDB;
USE ClipsDB;


-- ------------------------------------------------------------
-- TODO 1: Streamers  (en Twitch-kanal)
--   streamer_id   heltal, primärnyckel, AUTO_INCREMENT
--   display_name  text, högst 100 tecken, obligatorisk
--   twitch_login  text, högst 100 tecken, obligatorisk, unik
-- ------------------------------------------------------------
-- Skriv din kod här:

CREATE TABLE IF NOT EXISTS Streamers (
    streamer_id INT PRIMARY KEY AUTO_INCREMENT,
    display_name VARCHAR(100) NOT NULL,
    twitch_login VARCHAR(100) NOT NULL UNIQUE
);


-- ------------------------------------------------------------
-- TODO 2: Games  (ett spel eller en kategori)
--   game_id    heltal, primärnyckel, AUTO_INCREMENT
--   game_name  text, högst 100 tecken, obligatorisk
-- ------------------------------------------------------------
-- Skriv din kod här:

CREATE TABLE IF NOT EXISTS Games (
    game_id INT PRIMARY KEY AUTO_INCREMENT,
    game_name VARCHAR(100) NOT NULL
);


-- ------------------------------------------------------------
-- TODO 3: Users  (en besökare med konto)
--   user_id    heltal, primärnyckel, AUTO_INCREMENT
--   username   text, högst 50 tecken, obligatorisk, unik
--   email      text, högst 255 tecken, FÅR saknas (NULL)
--   joined_on  datum, obligatoriskt
-- ------------------------------------------------------------
-- Skriv din kod här:

CREATE TABLE IF NOT EXISTS Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NULL,
    joined_on DATE NOT NULL
);


-- ------------------------------------------------------------
-- TODO 4: Clips  (ett klipp)
--   clip_id      heltal, primärnyckel, AUTO_INCREMENT
--   title        text, högst 255 tecken, obligatorisk
--   clip_url     text, högst 255 tecken, obligatorisk
--   view_count   heltal, obligatoriskt
--   created_on   datum, obligatoriskt
--   streamer_id  heltal, obligatoriskt, FK till Streamers, ON DELETE RESTRICT
--   game_id      heltal, obligatoriskt, FK till Games, ON DELETE RESTRICT
-- ------------------------------------------------------------
-- Skriv din kod här:

CREATE TABLE IF NOT EXISTS Clips (
    clip_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    clip_url VARCHAR(255) NOT NULL,
    view_count INT NOT NULL,
    created_on DATE NOT NULL,
    streamer_id INT NOT NULL,
    game_id INT NOT NULL,
    CONSTRAINT fk_clips_streamer
    FOREIGN KEY (streamer_id) REFERENCES Streamers(streamer_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_clips_game
    FOREIGN KEY (game_id) REFERENCES Games(game_id)
        ON DELETE RESTRICT
);


-- ------------------------------------------------------------
-- TODO 5: Favorites  (kopplingstabell: en användare har sparat ett klipp)
--   user_id   heltal, obligatoriskt, FK till Users, ON DELETE CASCADE
--   clip_id   heltal, obligatoriskt, FK till Clips, ON DELETE CASCADE
--   saved_on  datum, obligatoriskt
--   Primärnyckel: (user_id, clip_id) tillsammans
-- ------------------------------------------------------------
-- Skriv din kod här:

CREATE TABLE IF NOT EXISTS Favorites (
    user_id INT NOT NULL,
    clip_id INT NOT NULL,
    saved_on DATE NOT NULL,
        PRIMARY KEY (user_id, clip_id),
    CONSTRAINT fk_favorites_user
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_favorites_clip
    FOREIGN KEY (clip_id) REFERENCES Clips(clip_id)
        ON DELETE CASCADE
);


-- ------------------------------------------------------------
-- TODO 7: Kontroll (kör efter att allt ovan fungerar)
-- ------------------------------------------------------------
-- SHOW TABLES;
-- DESCRIBE Clips;

