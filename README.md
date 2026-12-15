# ClipsDB

> Databasen bakom en sida där man samlar och sparar klipp från Twitch-streamers.
> Slutprojekt i kursen Databasteknik.

| | |
| --- | --- |
| **Databas** | MySQL 8.4 i Docker, databasen `ClipsDB` |
| **Server** | `127.0.0.1`, port `3311` |
| **Program** | Python 3.10+ med `mysql-connector-python` 9.5.0 |
| **Tabeller** | 5 tabeller och 1 vy |
| **GitHub** | [github.com/EminAlmaatooq/ClipsDB](https://github.com/EminAlmaatooq/ClipsDB) |

---

## Innehållsförteckning

1. [Om projektet](#1-om-projektet)
2. [Databasmodell](#2-databasmodell)
3. [Designval](#3-designval)
4. [Säkerhet](#4-säkerhet)
5. [Kom igång](#5-kom-igång)
6. [Använda programmet](#6-använda-programmet)
7. [Filer i projektet](#7-filer-i-projektet)
8. [Testdata och backup](#8-testdata-och-backup)
9. [Begränsningar](#9-begränsningar)
10. [Kursens krav](#10-kursens-krav)
11. [Så gjordes projektet (samarbete med AI)](#11-så-gjordes-projektet-samarbete-med-ai)

---

## 1. Om projektet

ClipsDB är databasen bakom en sida där man samlar klipp från Twitch-streamers.

**På sidan kan en besökare:**

- bläddra bland klipp och se vilken streamer och vilket spel de kommer från
- söka efter klipp på titel
- se topplistor över de mest visade klippen
- spara klipp som favoriter

**Databasen lagrar:** streamers, spel, användare, klipp och vilka klipp varje användare har sparat som favorit.

Ett litet Python-program, `app/app.py`, visar hur en applikation läser och skriver i databasen på ett säkert sätt.

---

## 2. Databasmodell

### ER-diagram

![ER-diagram för ClipsDB](database-diagram.png)

### Tabeller

| Tabell | Vad en rad är | Primärnyckel | Främmande nycklar |
| --- | --- | --- | --- |
| `Streamers` | En Twitch-kanal | `streamer_id` | – |
| `Games` | Ett spel eller en kategori | `game_id` | – |
| `Users` | En besökare med konto | `user_id` | – |
| `Clips` | Ett klipp med titel, länk, visningar och datum | `clip_id` | `streamer_id` → `Streamers`<br>`game_id` → `Games` |
| `Favorites` | En användare har sparat ett klipp | `(user_id, clip_id)` | `user_id` → `Users`<br>`clip_id` → `Clips` |

### Relationer

| Typ | Mellan | Betyder |
| --- | --- | --- |
| **One-to-Many** | `Streamers` → `Clips` | En streamer har många klipp, ett klipp har en streamer |
| **One-to-Many** | `Games` → `Clips` | Ett spel har många klipp, ett klipp har ett spel |
| **Many-to-Many** | `Users` ↔ `Clips` | En användare kan spara många klipp, och ett klipp kan sparas av många. Löses med kopplingstabellen `Favorites`. |

### Vyn `v_ClipOverview`

Vyn samlar klippets titel, visningar och datum med **streamerns namn** och **spelets namn**, med två `JOIN`. Python-programmet läser från vyn.

### Testdata

| Tabell | Antal rader | Att notera |
| --- | --- | --- |
| `Streamers` | 5 | |
| `Games` | 10 | Spel 6–10 har inga klipp |
| `Users` | 5 | `charlie_brown` har inga favoriter, `bob_johnson` saknar e-post |
| `Clips` | 10 | 2 klipp per streamer och spel |
| `Favorites` | 10 | |

Spelen utan klipp och användaren utan favoriter finns med flit, så att `LEFT JOIN` och rapporterna har tomma grupper att visa.

---

## 3. Designval

| Val | Varför |
| --- | --- |
| **Streamers och spel i egna tabeller** | Normalisering: ett namn sparas bara en gång och klippen pekar på det med ett nummer. Ändras ett namn behövs bara en ändring. |
| **Sammansatt PK `(user_id, clip_id)` i `Favorites`** | Samma användare kan inte spara samma klipp två gånger. Databasen stoppar dubbletter (fel 1062). |
| **`ON DELETE RESTRICT` på `Clips`** | En streamer eller ett spel som har klipp kan inte tas bort av misstag (fel 1451). |
| **`ON DELETE CASCADE` på `Favorites`** | En favorit betyder ingenting utan sin användare eller sitt klipp, så den försvinner automatiskt med dem. |
| **`UNIQUE` på `twitch_login` och `username`** | Två konton kan inte ha samma inloggningsnamn. |
| **`email` får vara `NULL`** | Alla användare har inte angett e-post. |
| **Namngivna constraints** (t.ex. `fk_clips_streamer`) | Felmeddelanden blir lättare att förstå. |
| **Vyn `v_ClipOverview`** | Programmet slipper upprepa samma `JOIN`. Vyn är `SQL SECURITY INVOKER`, så läsaren måste själv ha rätt till tabellerna bakom. |
| **Inga extra index** | PK, `UNIQUE` och FK får index automatiskt, och det täcker alla `JOIN` och ID-uppslag. Datamängden är liten, och `LIKE '%ord%'` kan ändå inte använda ett vanligt index. |
| **`autocommit=False` i programmet** | Varje skrivning är en transaktion som avslutas med `COMMIT` eller `ROLLBACK`. |

---

## 4. Säkerhet

| Skydd | Hur | Skyddar mot |
| --- | --- | --- |
| **Parametrisering** | Värden skickas som `%s`, aldrig inklistrade i SQL-texten | SQL-injektion |
| **Validering** | `.isdigit()` kontrollerar ID:n innan de skickas | Orimliga värden |
| **Behörigheter** | Programmet använder kontot `clips_app` med minsta möjliga rättigheter | Att ett lurat program kan göra stor skada |
| **Hemligheter** | Lösenordet ligger i `config.json`, som inte lämnas in | Att lösenord sprids |
| **Referensintegritet** | PK och FK i databasen | Dubbletter och favoriter till saker som inte finns |

### SQL-injektion

Alla värden från användaren skickas som bundna parametrar (`%s`). Frågans struktur kan därför inte ändras av det användaren skriver.

```powershell
python app\app.py search "' OR 1=1 -- "
```

Resultatet blir bara `Inga klipp hittades`, eftersom texten söks efter bokstavligen.

### Behörigheter

Programmet använder **inte** `student` eller `root`, utan ett eget konto som skapas i `08_appkonto.sql`:

| Rättighet | På | Varför |
| --- | --- | --- |
| `SELECT` | `v_ClipOverview` | Visa och söka bland klipp |
| `SELECT` | `Clips`, `Streamers`, `Games` | Vyn är `INVOKER`, så läsaren behöver tabellerna bakom |
| `SELECT`, `INSERT` | `Favorites` | Spara en favorit och läsa den igen |

Kontot kan **inte** ändra eller ta bort data, läsa `Users` eller ändra tabellernas struktur.

### Hemligheter

- Inga lösenord står i programkoden.
- `config.json` står i `.gitignore` och lämnas inte in. Bara mallen `config.example.json` lämnas in.
- Lösenorden i `compose.yaml`, `config.example.json` och `08_appkonto.sql` är påhittade lokala testlösenord för kursen och måste bytas i en riktig miljö.

### Felhantering

Programmet fångar databasfel, gör `ROLLBACK` och skriver ett begripligt meddelande i stället för att krascha:

| Fel | Orsak | Meddelande |
| --- | --- | --- |
| 1062 | Favoriten finns redan (PK) | `Det klippet är redan en favorit för den användaren.` |
| 1452 | Användaren eller klippet finns inte (FK) | `Användaren eller klippet finns inte.` |

---

## 5. Kom igång

**Du behöver:** Docker Desktop och Python 3.10 eller senare. DBeaver är valfritt.

**Inget personligt konto behövs.** Alla konton skapas av projektets egna filer:

| Konto | Skapas av | Används till |
| --- | --- | --- |
| `student` | `compose.yaml` | Köra `schema.sql`, `data.sql` och `queries.sql` |
| `root` | `compose.yaml` | Bara administratörsmomentet i steg 3 |
| `clips_app` | `08_appkonto.sql` | Python-programmet |

Kör alla kommandon i PowerShell, i mappen där `compose.yaml` ligger.

### Steg 1: Starta databasservern

```powershell
docker compose up -d
docker compose ps
```

Vänta tills `docker compose ps` visar `(healthy)`.

### Steg 2: Bygg databasen (som `student`)

```powershell
foreach ($f in "schema.sql","data.sql","queries.sql") { Get-Content -Raw -Encoding UTF8 $f | docker compose exec -T mysql sh -c 'MYSQL_PWD=$MYSQL_PASSWORD mysql -u$MYSQL_USER' > $null }
```

- Filerna körs i ordning: först tabellerna (föräldrar före barn), sedan testdatan och sist frågorna och vyn.
- Lösenordet hämtas inifrån containern, så du behöver inte skriva det.
- **Med DBeaver i stället:** anslut till `127.0.0.1`, port `3311`, databas `ClipsDB`, användare `student` (lösenord i `compose.yaml`). Kör `schema.sql`, `data.sql` och `queries.sql` i den ordningen med **Alt + X**.

### Steg 3: Skapa applikationskontot (som `root`)

Det här är ett administratörsmoment, eftersom `student` inte får skapa konton.

```powershell
Get-Content -Raw -Encoding UTF8 08_appkonto.sql | docker compose exec -T mysql sh -c 'MYSQL_PWD=$MYSQL_ROOT_PASSWORD mysql -uroot -t'
```

Förväntat: en tabell med 6 `GRANT`-rader för `clips_app`.

### Steg 4: Förbered Python

```powershell
python -m venv .venv
.venv\Scripts\python.exe -m pip install -r app\requirements.txt
Copy-Item app\config.example.json app\config.json
```

### Steg 5: Kör programmet

```powershell
.venv\Scripts\python.exe app\app.py list
```

Fler kommandon finns i [Använda programmet](#6-använda-programmet).

### Felsökning

| Problem | Lösning |
| --- | --- |
| `Kopiera config.example.json till config.json först.` | Kör `Copy-Item` i steg 4 |
| Anslutningen nekas | Starta Docker Desktop och kontrollera att `docker compose ps` visar `(healthy)` |
| Port 3311 är upptagen | Byt port i `compose.yaml` och samma port i `app\config.json` |

---

## 6. Använda programmet

Om `.venv` är aktiverad (det står `(.venv)` först på raden i terminalen) räcker `python app\app.py ...`. Annars skriver du `.venv\Scripts\python.exe app\app.py ...`. Kör kommandona i projektmappen.

| Kommando | Vad det gör | SQL bakom |
| --- | --- | --- |
| `python app\app.py list` | Visar alla klipp, mest visade först | `SELECT` från vyn |
| `python app\app.py search "Clutch"` | Söker klipp vars titel innehåller ordet | `SELECT ... LIKE %s` |
| `python app\app.py add_favorite 5 1` | Sparar klipp 1 som favorit för användare 5 | `INSERT` + `COMMIT` |
| `python app\app.py favorites 5` | Visar en användares favoriter | `SELECT` med `JOIN` mot vyn |

### Exempel: lyckat fall och hanterade fel

```text
> python app\app.py add_favorite 5 1
Favorit sparad: användare 5 klipp 1

> python app\app.py add_favorite 5 1
Det klippet är redan en favorit för den användaren.

> python app\app.py add_favorite 5 999
Användaren eller klippet finns inte.

> python app\app.py favorites 5
1 Epic Fortnite Victory - kai cenat - sparad 2026-12-13
```

Det första sparas med `COMMIT`. De två felen ångras med `ROLLBACK`. Den sista raden kontrollerar att favoriten verkligen sparades.

---

## 7. Filer i projektet

**Databas**

| Fil | Innehåll |
| --- | --- |
| `compose.yaml` | Startar MySQL-servern i Docker |
| `schema.sql` | Databasen och alla tabeller med datatyper, PK, FK och raderingsregler |
| `data.sql` | Syntetiska testdata |
| `queries.sql` | Alla SQL-frågor med kommentarer, i fem delar: CRUD, sökning och sidor, `JOIN`, rapporter med `GROUP BY` och vyn `v_ClipOverview` |
| `08_appkonto.sql` | Applikationskontot `clips_app` (körs som root) |

**Python (mappen `app/`)**

| Fil | Innehåll |
| --- | --- |
| `app/requirements.txt` | Paketet som behövs |
| `app/config.example.json` | Mall för anslutningsinställningar |
| `app/config.py` | Läser `config.json` och öppnar en anslutning |
| `app/app.py` | Programmet |

**Övrigt**

| Fil | Innehåll |
| --- | --- |
| `database-diagram.png` | ER-diagrammet |
| `reflektion.pdf` | Motivering av arkitektur, normalisering, säkerhet och designval |
| `.gitignore` | Filer som inte ska lämnas in (`config.json`, `.venv/`) |
| `README.md` | Den här filen |

---

## 8. Testdata och backup

### Återskapa testdata

`data.sql` kan bara köras på tomma tabeller, annars blir det dubbletter. Börja om från början så här:

```powershell
docker compose down -v
docker compose up -d
```

Vänta tills servern är `(healthy)` och kör sedan **steg 2 och 3** i [Kom igång](#5-kom-igång).

> **Varning:** `down -v` raderar **all data** i databasen, även egna ändringar. Ta en backup först om något ska sparas.

### Ta en backup

Körs som `root`, eftersom `mysqldump` kräver fler rättigheter än `student` har.

```powershell
docker compose exec -T mysql sh -c 'MYSQL_PWD=$MYSQL_ROOT_PASSWORD mysqldump -uroot --databases ClipsDB' | Out-File -Encoding utf8 backup_clipsdb.sql
```

Filen `backup_clipsdb.sql` innehåller databasen, alla tabeller, all data och vyn.

### Återställ från backup

```powershell
Get-Content -Raw -Encoding UTF8 backup_clipsdb.sql | docker compose exec -T mysql sh -c 'MYSQL_PWD=$MYSQL_ROOT_PASSWORD mysql -uroot'
```

Backupen innehåller **inte** användarkonton. Efter en återställning på en ny server körs även steg 3 i [Kom igång](#5-kom-igång).

---

## 9. Begränsningar

| Begränsning | Vad det betyder |
| --- | --- |
| **Ingen inloggning** | Programmet litar på det `user_id` som skrivs in, så vem som helst kan spara favoriter åt vem som helst. |
| **Inget webbgränssnitt** | Programmet körs med kommandon i terminalen. |
| **Favoriter kan inte tas bort i programmet** | `clips_app` har avsiktligt ingen `DELETE`-rättighet. |
| **Visningar uppdateras inte** | `view_count` är ett fast värde och hämtas inte från Twitch. |
| **Alla klipp i samma månad** | Klippen har datum i juni 2023, så en rapport per månad visar bara en grupp. |
| **Testlösenord** | Lösenorden är lokala kurslösenord och måste bytas i en riktig miljö. |
| **Ingen hantering av samtidighet** | Programmet försöker inte igen om databasen är upptagen eller om nätverket bryts mitt i en `COMMIT`. |
| **Enkel sökning** | `LIKE '%ord%'` fungerar för lite data men blir långsam med väldigt många klipp. |

---

## 10. Kursens krav

| Krav | Var i projektet |
| --- | --- |
| Beskrivning av databasen | [Om projektet](#1-om-projektet) |
| ER-diagram | `database-diagram.png`, [Databasmodell](#2-databasmodell) |
| Tabeller med PK och FK | `schema.sql` |
| One-to-Many och Many-to-Many | `schema.sql`, [Relationer](#relationer) |
| Testdata | `data.sql` |
| CRUD | `queries.sql`, del 1 |
| `WHERE`/`LIKE`, sortering och sidindelning | `queries.sql`, del 2 |
| `JOIN` | `queries.sql`, del 3 |
| Rapport med `GROUP BY` | `queries.sql`, del 4 |
| Vy | `queries.sql`, del 5 |
| Program i Python | `app/app.py`, `app/config.py` |
| Parametriserade frågor | `app/app.py` (`%s`) |
| Säkerhet | `08_appkonto.sql`, [Säkerhet](#4-säkerhet) |
| Motiverade designval | [Designval](#3-designval) och `reflektion.pdf` |

---

## 11. Så gjordes projektet (samarbete med AI)

Jag har byggt projektet med AI-assistenten **Claude** (från Anthropic) som handledare. Claude har förklarat, gett instruktioner och kontrollerat. **Jag har skrivit SQL-koden och Python-koden själv** och kört den på min dator.

### Arbetssättet, steg för steg

Vi jobbade likadant med varje del av projektet:

1. **Claude förklarade ett litet steg** på svenska, med ett exempel och kopplat till kursens lektioner.
2. **Jag skrev koden själv** i rätt fil, under raden `-- Skriv din kod här:`.
3. **Jag körde koden**, i DBeaver (SQL) eller i terminalen (Python), och sa till när jag var klar.
4. **Claude kontrollerade resultatet** och förklarade vad som var fel, om något var fel.
5. **Jag rättade** och bockade av steget i TODO-listan.

Exempel: när jag fastnade på de främmande nycklarna i `schema.sql` bad jag Claude om hjälp. Claude förklarade hur `FOREIGN KEY` och `ON DELETE` fungerar, och sedan skrev jag klart tabellerna.

### Vem gjorde vad

| Del | Jag | Claude |
| --- | --- | --- |
| **Idé** | Valde idén: databasen bakom min egen sida för Twitch-klipp | – |
| **Planering** | Följde planen steg för steg | Delade upp kursens krav i små steg i `TODO.md` |
| **SQL-filerna** | Skrev all SQL och körde filerna | Skapade mallar med TODO-listor och instruktioner, förklarade begreppen och granskade resultatet |
| **Python (`config.py`, `app.py`)** | Skrev koden, en funktion i taget | Förklarade varje steg, testkörde programmet och visade var felen fanns |
| **Docker (`compose.yaml`)** | Startade och använde databasservern | Skrev `compose.yaml` |
| **README och TODO** | Läste och använde dem | Skrev texten utifrån projektets filer |
| **Presentationen** | Håller presentationen och demon | Gjorde bildspelet och övade frågor med mig |

### Så kontrollerade jag att jag förstår

- Varje SQL-fil har en TODO-lista överst, och jag bockade av ett steg först när jag hade kört det.
- Claude ställde frågor som läraren kan ställa, till exempel *varför är primärnyckeln i `Favorites` sammansatt?* Jag svarade med egna ord och fick feedback.
- Jag övade på tentafrågor om samma saker som projektet bygger på: nycklar, `JOIN`, transaktioner och säkerhet.
