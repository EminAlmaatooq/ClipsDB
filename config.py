import json
from pathlib import Path

import mysql.connector

# Mappen där den här filen ligger (ClipsDB-mappen)
ROOT = Path(__file__).resolve().parent


def connect():
    """Läser config.json och returnerar en anslutning till ClipsDB."""
    path = ROOT / "config.json"
    if not path.exists():
        raise RuntimeError("Kopiera config.example.json till config.json först.")

    config = json.loads(path.read_text(encoding="utf-8"))

    return mysql.connector.connect(
        host=config["host"],
        port=config["port"],
        user=config["user"],
        password=config["password"],
        database=config["database"],
        autocommit=False,
        connection_timeout=5,
    )