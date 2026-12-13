-- ============================================================
-- 04_sok.sql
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
