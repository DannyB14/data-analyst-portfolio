import duckdb, glob, os
import kagglehub

path = kagglehub.dataset_download("olistbr/brazilian-ecommerce")

db_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "olist.duckdb")
con = duckdb.connect(db_path)

for csv_file in glob.glob(os.path.join(path, "*.csv")):
    table = os.path.basename(csv_file)[:-4]
    con.execute(f"CREATE OR REPLACE TABLE {table} AS SELECT * FROM read_csv_auto('{csv_file}')")
    print("Table created:", table)

print(con.execute("SELECT * FROM olist_orders_dataset LIMIT 10").df())
