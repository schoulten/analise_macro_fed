import sqlite3
from pathlib import Path

DB_PATH = Path("bloomberg.db")

conn = sqlite3.connect(DB_PATH)
cursor = conn.cursor()
conn.close()
