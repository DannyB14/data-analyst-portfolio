import duckdb, os

db_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "olist.duckdb")
con = duckdb.connect(db_path)

tables = con.execute("SHOW TABLES").fetchall()
for (table,) in tables:
    rows = con.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
    print(f"\n=== {table} ({rows:,} rows) ===")
    print(con.execute(f"DESCRIBE {table}").df()[["column_name", "column_type"]].to_string(index=False))
