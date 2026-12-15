import sys
import mysql.connector
from config import connect


def list_clips():
    """Visar alla klipp från vyn v_ClipOverview, mest visade först."""
    cnx = connect()
    try:
        cur = cnx.cursor(dictionary=True)
        cur.execute(
            "SELECT clip_id, title, streamer, game, view_count "
            "FROM v_ClipOverview "
            "ORDER BY view_count DESC, clip_id ASC"
        )
        for row in cur.fetchall():
            print(row["clip_id"], row["title"], "-", row["streamer"],
                  "-", row["game"], "-", row["view_count"], "visningar")
        cur.close()
    finally:
        cnx.close()

def search_clips(word):
    """Söker klipp vars titel innehåller ordet. Ordet skickas som parameter."""
    cnx = connect()
    try:
        cur = cnx.cursor(dictionary=True)
        cur.execute(
            "SELECT clip_id, title, streamer, view_count "
            "FROM v_ClipOverview "
            "WHERE title LIKE %s "
            "ORDER BY view_count DESC, clip_id ASC",
            ("%" + word + "%",),
        )
        rows = cur.fetchall()
        if not rows:
            print("Inga klipp hittades för:", word)
        for row in rows:
            print(row["clip_id"], row["title"], "-", row["streamer"],
                  "-", row["view_count"], "visningar")
        cur.close()
    finally:
        cnx.close()

def add_favorite(user_id, clip_id):
    """Sparar ett klipp som favorit. Avslutas med COMMIT eller ROLLBACK."""
    cnx = connect()
    try:
        cur = cnx.cursor()
        cur.execute(
            "INSERT INTO Favorites (user_id, clip_id, saved_on) "
            "VALUES (%s, %s, CURDATE())",
            (user_id, clip_id),
        )
        cnx.commit()
        print("Favorit sparad: användare", user_id, "klipp", clip_id)
        cur.close()
    except mysql.connector.Error as err:
        cnx.rollback()
        if err.errno == 1062:
            print("Det klippet är redan en favorit för den användaren.")
        elif err.errno == 1452:
            print("Användaren eller klippet finns inte.")
        else:
            print("Databasfel:", err)
    finally:
        cnx.close()


def list_favorites(user_id):
    """Visar en användares favoriter. Kontrollerar att en favorit sparades."""
    cnx = connect()
    try:
        cur = cnx.cursor(dictionary=True)
        cur.execute(
            "SELECT f.clip_id, v.title, v.streamer, f.saved_on "
            "FROM Favorites AS f "
            "INNER JOIN v_ClipOverview AS v ON v.clip_id = f.clip_id "
            "WHERE f.user_id = %s "
            "ORDER BY f.clip_id ASC",
            (user_id,),
        )
        rows = cur.fetchall()
        if not rows:
            print("Användare", user_id, "har inga favoriter.")
        for row in rows:
            print(row["clip_id"], row["title"], "-", row["streamer"],
                  "- sparad", row["saved_on"])
        cur.close()
    finally:
        cnx.close()


def main():
    if len(sys.argv) < 2:
        print("Användning: python app.py list")
        return

    command = sys.argv[1]
    if command == "list":
        list_clips()
    elif command == "search":
        if len(sys.argv) < 3:
            print("Användning: python app.py search <ord>")
            return
        word = sys.argv[2]
        search_clips(word)
    elif command == "add_favorite":
        if len(sys.argv) < 4:
            print("Användning: python app.py add_favorite <user_id> <clip_id>")
            return
        if not (sys.argv[2].isdigit() and sys.argv[3].isdigit()):
            print("user_id och clip_id måste vara heltal.")
            return
        user_id = int(sys.argv[2])
        clip_id = int(sys.argv[3])
        add_favorite(user_id, clip_id)
    elif command == "favorites":
        if len(sys.argv) < 3 or not sys.argv[2].isdigit():
            print("Användning: python app.py favorites <user_id>")
            return
        list_favorites(int(sys.argv[2]))
    else:
        print("Okänt kommando:", command)


if __name__ == "__main__":
    main()