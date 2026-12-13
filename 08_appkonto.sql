-- ============================================================
-- 08_appkonto.sql
-- Krav 13 (säkerhet) + lektion 7:s projektmilstolpe:
-- Python-programmet ska ha ett EGET konto med bara de rättigheter
-- det behöver. Det ska inte använda kontot student.
--
-- ADMINISTRATÖRSMOMENT: den här filen körs som root,
-- eftersom kontot student inte får skapa nya konton.
-- Den körs från terminalen (se TODO 5), INTE i DBeaver.
-- ============================================================
--
-- TODO-LISTA  (bocka av genom att byta [ ] mot [x])
--
-- [x] 1. Skapa kontot clips_app                 (CREATE USER)
-- [x] 2. Rättighet att läsa vyn och dess tabeller (GRANT SELECT)
-- [x] 3. Rättighet att läsa och spara favoriter (GRANT SELECT, INSERT)
-- [x] 4. Visa kontots rättigheter               (SHOW GRANTS)
-- [x] 5. Kör filen som root från terminalen
--
-- Regler från lektion 7:
--   - Ge bara det programmet faktiskt gör. Programmet ska:
--       * läsa klipplistan från vyn v_ClipOverview
--       * spara en favorit i Favorites och läsa den igen
--     Mer behövs inte. Ingen DELETE, ingen DROP, inga andra tabeller.
--   - Vyn är SQL SECURITY INVOKER. Då måste kontot även få läsa
--     tabellerna bakom vyn: Clips, Streamers och Games.
--   - 'clips_app'@'%' betyder: kontot clips_app, från vilken dator som helst.
--     % behövs eftersom anslutningen kommer in via Docker.
--   - Lösenordet nedan är ett påhittat lokalt testlösenord för kursen,
--     precis som lärarens app_student. I en riktig miljö byts det ut.
-- ============================================================

USE ClipsDB;


-- ------------------------------------------------------------
-- TODO 1: Skapa kontot
--   Skriv:
--     CREATE USER IF NOT EXISTS 'clips_app'@'%'
--         IDENTIFIED BY 'LocalClipsApp_2026!';
--   IF NOT EXISTS gör att filen kan köras flera gånger utan fel.
-- ------------------------------------------------------------
-- Skriv din kod här:
USE ClipsDB;
CREATE USER IF NOT EXISTS 'clips_app'@'%'
    IDENTIFIED BY 'LocalClipsApp_2026!';


-- ------------------------------------------------------------
-- TODO 2: Läsa vyn och tabellerna bakom den
--   En GRANT-rad per sak. Mönster:
--     GRANT SELECT ON ClipsDB.v_ClipOverview TO 'clips_app'@'%';
--   Gör sedan likadant för: ClipsDB.Clips, ClipsDB.Streamers, ClipsDB.Games
--   Förväntat: 4 GRANT-rader.
-- ------------------------------------------------------------
-- Skriv din kod här:
USE ClipsDB;
GRANT SELECT ON ClipsDB.v_ClipOverview TO 'clips_app'@'%';
GRANT SELECT ON ClipsDB.Clips TO 'clips_app'@'%';
GRANT SELECT ON ClipsDB.Streamers TO 'clips_app'@'%';
GRANT SELECT ON ClipsDB.Games TO 'clips_app'@'%';



-- ------------------------------------------------------------
-- TODO 3: Läsa och spara favoriter
--   En rad:
--     GRANT SELECT, INSERT ON ClipsDB.Favorites TO 'clips_app'@'%';
-- ------------------------------------------------------------
-- Skriv din kod här:
USE ClipsDB;
GRANT SELECT, INSERT ON ClipsDB.Favorites TO 'clips_app'@'%';


-- ------------------------------------------------------------
-- TODO 4: Kontrollera rättigheterna
--   Skriv:
--     SHOW GRANTS FOR 'clips_app'@'%';
--   Förväntat: 6 rader. En USAGE-rad (= får logga in, inget mer)
--   och en rad för varje GRANT du skrev.
-- ------------------------------------------------------------
-- Skriv din kod här:
USE ClipsDB;
SHOW GRANTS FOR 'clips_app'@'%';

