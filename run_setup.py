import sqlite3
import pandas as pd

conn = sqlite3.connect("orders.db")
conn.execute("PRAGMA foreign_keys = ON")
conn.executescript(open("schema.sql", encoding="utf-8").read())

for table in ("customers", "products", "orders"):
    df = pd.read_csv(f"{table}.csv")
    df.to_sql(table, conn, if_exists="append", index=False)

print("Loaded rows:")
for table in ("customers", "products", "orders"):
    print(table, conn.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0])
conn.close()
