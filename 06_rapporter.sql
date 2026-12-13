-- ============================================================
-- 06_rapporter.sql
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


