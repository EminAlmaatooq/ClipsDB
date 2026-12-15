# TODO – Slutprojekt ClipsDB

Inlämning: **15 december kl 23:59** (flyttad från 13 december). Presentation: kolla nytt datum med läraren.

Bocka av genom att byta `[ ]` mot `[x]`. Gör en sak i taget, uppifrån och ner.

---

## Klart

- [x] Docker-server för ClipsDB (port 3311)
- [x] DBeaver ansluten
- [x] `schema.sql` – alla tabeller med PK och FK (krav 3–4)
- [x] `data.sql` – testdata (krav 5)

---

## 1. Gör klart `queries.sql` del 1 (krav 6)

- [x] TODO 3: skriv UPDATE (ändra titeln på klipp 3)
- [x] TODO 3: skriv SELECT efter UPDATE
- [x] TODO 4: skriv DELETE (ta bort favoriten 3, 1)
- [x] TODO 4: skriv SELECT efter DELETE
- [x] Skriv en kommentar ovanför varje fråga
- [x] Kör hela filen och bocka av TODO-listan i filen

## 2. `queries.sql` del 2 – sökning, sortering, sidor (krav 7)

- [x] Sök med WHERE och LIKE
- [x] Sortera med ORDER BY
- [x] Sidor med LIMIT och OFFSET

## 3. `queries.sql` del 3 – JOIN (krav 8)

- [x] INNER JOIN: klipp med streamernamn och spelnamn
- [x] JOIN via Favorites: användare och deras favoritklipp
- [x] LEFT JOIN: spel som saknar klipp

## 4. `queries.sql` del 4 – rapport med GROUP BY (krav 9) – NYTT från lektion 5

- [x] Minst en rapport med GROUP BY och COUNT, SUM eller AVG
- [x] Använd LEFT JOIN så att tomma grupper syns med 0
- [x] Kontrollera summan för hand

## 5. `queries.sql` del 5 – VIEW (krav 10) – NYTT från lektion 6

- [x] Skapa en vy med CREATE OR REPLACE VIEW
- [x] Visa en SELECT som läser från vyn

## 6. Förbättra testdatan – NYTT från lektion 6

- [ ] Ge några klipp datum i andra månader, så att en rapport per månad får något att visa

## 7. Testa att allt går att bygga om

- [x] Kör alla SQL-filer i ordning i en tom databas, utan fel (testat 13 dec, även backup och återställning)

## 8. Python-program (krav 11–12) – från lektion 7

Vyn (del 5) är klar. Gör stegen i den här ordningen:

**Steg A – Python-miljön**
- [x] `requirements.txt` med `mysql-connector-python==9.5.0` (samma version som lektion 7)
- [x] `.gitignore` med `config.json`, `.venv/` och `__pycache__/`
- [x] Skapa `.venv` och installera paketet

**Steg B – applikationskonto** (`08_appkonto.sql`)
- [x] Eget konto `clips_app` med bara de rättigheter programmet behöver (GRANT).
      Programmet ska INTE använda kontot `student`. KRAV enligt lektion 7:s projektmilstolpe.

**Steg C – inställningar**
- [x] `config.example.json` (lämnas in) och `config.json` (lämnas INTE in, har lösenordet)
- [x] `config.py` med `connect()` och `autocommit=False`

**Steg D – `app.py`**
- [x] Läsa från vyn `v_ClipOverview` med en SELECT
- [x] Sökning med LIKE där sökordet skickas som parameter (`%s`)
- [x] Spara en favorit med parametrar, följt av `commit()`
- [x] `try` / `except` med `rollback()` och `finally` med `close()`
- [x] Visa ett lyckat fall och ett hanterat fel (samma favorit två gånger, fel 1062)
- [x] Kontrollera med en läsning att favoriten verkligen sparades
- [ ] (Valfritt) En transaktion om en funktion gör flera ändringar som hör ihop

## 9. `README.md` – dokumentation (krav 1, 2, 13, 14)

- [x] Beskrivning av klippsidan
- [x] ER-diagram som bild (`database-diagram.png`, visas i README)
- [x] Säkerhet: behörigheter, SQL-injektion, referensintegritet
      (lektion 7: parametrisering skyddar frågans struktur, validering
      bedömer om värdet är rimligt, behörigheter avgör vad kontot får göra)
- [x] Säkerhet: hur hemligheter (lösenord) hanteras – NYTT från lektion 7
- [x] Körguide: hur man installerar, konfigurerar och kör programmet.
      En kamrat ska kunna följa den UTAN ditt personliga konto – NYTT från lektion 7
- [x] Hur testdatan återskapas (vilka SQL-filer, i vilken ordning) – NYTT från lektion 7
- [x] Backup och återställning (t.ex. mysqldump) – NYTT från lektion 7
- [x] Motivering av designval (modellval)
- [x] Kvarvarande begränsningar: vad projektet inte klarar ännu – NYTT från lektion 7

## 10. Inlämning

- [x] Alla filer finns i mappen ClipsDB (kontrollerat 13 dec)
- [ ] Lämna in senast 15 december 23:59 – UTAN `config.json`, `.venv/` och `__pycache__/`
- [x] Förbered presentationen (bilder, manus och övningsfrågor klara)
- [ ] Kolla presentationsdatumet med läraren
