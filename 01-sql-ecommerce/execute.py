import duckdb, os, sys

base = os.path.dirname(os.path.abspath(__file__))
con = duckdb.connect(os.path.join(base, "olist.duckdb"), read_only=True)

sql_file = sys.argv[1] if len(sys.argv) > 1 else "sql/04_delay_length.sql"
with open(os.path.join(base, sql_file), encoding="utf-8") as f:
    query = f.read()

print(con.execute(query).df().to_string(index=False))
