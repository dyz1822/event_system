import mysql.connector
import json
import os
import sys

# =====================================================
# CONFIG LOADER (SAMA DENGAN app.py)
# =====================================================
def get_config_path():
    if getattr(sys, "frozen", False):
        base_path = os.path.dirname(sys.executable)
    else:
        base_path = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

    return os.path.join(base_path, "config.json")


CONFIG_PATH = get_config_path()

if not os.path.exists(CONFIG_PATH):
    raise FileNotFoundError(f"config.json TIDAK DITEMUKAN di: {CONFIG_PATH}")

with open(CONFIG_PATH, "r", encoding="utf-8") as f:
    CONFIG = json.load(f)


# =====================================================
# DATABASE CONNECTION
# =====================================================
def get_connection():
    return mysql.connector.connect(
        host=CONFIG["db_host"],
        user=CONFIG["db_user"],
        password=CONFIG["db_password"],
        database=CONFIG["db_name"]
    )


def get_guest_by_id(guest_id):
    conn = get_connection()
    cur = conn.cursor(dictionary=True)

    cur.execute("SELECT * FROM guests WHERE id=%s", (guest_id,))
    row = cur.fetchone()

    cur.close()
    conn.close()
    return row


def set_winner(guest_id):
    conn = get_connection()
    cur = conn.cursor()

    cur.execute(
        "UPDATE guests SET is_winner=1 WHERE id=%s",
        (guest_id,)
    )

    conn.commit()
    cur.close()
    conn.close()
