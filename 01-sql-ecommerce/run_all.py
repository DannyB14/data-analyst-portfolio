"""Run every query in the sql/ folder and print the results."""
from pathlib import Path

import duckdb

PROJECT_DIR = Path(__file__).parent

with duckdb.connect(str(PROJECT_DIR / "olist.duckdb"), read_only=True) as con:
    for sql_file in sorted((PROJECT_DIR / "sql").glob("*.sql")):
        print(f"\n=== {sql_file.name} ===")
        print(con.execute(sql_file.read_text()).df().to_string(index=False))