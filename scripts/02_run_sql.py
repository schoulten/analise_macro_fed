import sqlite3
from pathlib import Path
import pandas as pd

DB_PATH = Path("bloomberg.db")
SQL_PATH = Path("sql")

conn = sqlite3.connect(DB_PATH)
cursor = conn.cursor()

for sql_file in ["01_create_tables.sql", "02_insert_dims.sql"]:
    print(f"Executando {sql_file}...")
    with open(SQL_PATH / sql_file) as f:
        cursor.executescript(f.read())

with open(SQL_PATH / "03_analytical_queries.sql") as query:
        print(pd.read_sql_query(query.read(), conn))

conn.commit()
conn.close()
