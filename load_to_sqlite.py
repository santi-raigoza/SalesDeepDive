"""
Load Superstore CSV into a SQLite database and create analytical views.
Run from the project root: python load_to_sqlite.py
"""
import sqlite3
import pandas as pd
from pathlib import Path

DB_PATH = Path("data/superstore.db")
CSV_PATH = Path("data/Superstore.csv")
VIEWS_DIR = Path("sql/views")


def load_csv(conn: sqlite3.Connection) -> int:
    df = pd.read_csv(CSV_PATH, parse_dates=["Order Date", "Ship Date"], encoding="latin-1")
    df.columns = [c.strip().lower().replace(" ", "_").replace("-", "_") for c in df.columns]
    df.to_sql("orders", conn, if_exists="replace", index=False)
    return len(df)


def create_views(conn: sqlite3.Connection) -> None:
    for sql_file in sorted(VIEWS_DIR.glob("*.sql")):
        sql = sql_file.read_text()
        conn.executescript(sql)
        print(f"  Created view from {sql_file.name}")


def verify(conn: sqlite3.Connection) -> None:
    checks = {
        "orders row count": "SELECT COUNT(*) FROM orders",
        "date range":       "SELECT MIN(order_date), MAX(order_date) FROM orders",
        "monthly_revenue":  "SELECT COUNT(*) FROM monthly_revenue",
        "discount_impact":  "SELECT COUNT(*) FROM discount_impact",
        "segment_summary":  "SELECT COUNT(*) FROM segment_summary",
    }
    print("\nVerification:")
    for label, query in checks.items():
        row = conn.execute(query).fetchone()
        print(f"  {label}: {row}")


def main() -> None:
    DB_PATH.parent.mkdir(exist_ok=True)
    conn = sqlite3.connect(DB_PATH)
    try:
        print(f"Loading {CSV_PATH} …")
        n = load_csv(conn)
        print(f"  Inserted {n:,} rows into 'orders'")

        print("Creating views …")
        create_views(conn)

        conn.commit()
        verify(conn)
        print(f"\nDone. Database written to {DB_PATH}")
    finally:
        conn.close()


if __name__ == "__main__":
    main()
