"""Run the dashboard revenue summary or the full set of sales reports."""
import argparse
import sqlite3
from decimal import Decimal
from pathlib import Path

from openpyxl import load_workbook

ROOT = Path(__file__).resolve().parent
COLUMNS = ("OrderStatus", "TotalAmount", "Tax", "ShippingCost", "OrderID",
           "OrderDate", "ProductName", "Category", "Brand", "Quantity",
           "PaymentMethod", "Country", "CustomerID", "Discount")


def cents(value):
    amount = Decimal(str(value)) * 100
    rounded = amount.to_integral_value()
    if abs(amount - rounded) > Decimal("0.000001"):
        raise ValueError(f"Unexpected fractional cent: {value}")
    return int(rounded)


def transactions(sheet):
    rows = iter(sheet.values)
    header = next(rows)
    indices = [header.index(column) for column in COLUMNS]
    for row in rows:
        if any(value is not None for value in row):
            status, total, tax, shipping, order, date, *dimensions = (
                row[i] for i in indices
            )
            yield (status, cents(total), cents(tax), cents(shipping), order,
                   date.date().isoformat(), *dimensions)


def format_value(column, value):
    if value is None:
        return "N/A"
    if column.endswith("_cents"):
        return f"{Decimal(value) / 100:,.2f}"
    if isinstance(value, int):
        return f"{value:,}"
    return str(value)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--all", action="store_true", help="also run the sales analysis queries")
    args = parser.parse_args()
    workbook = load_workbook(ROOT / "project.xlsx", read_only=True, data_only=True)
    try:
        with sqlite3.connect(":memory:") as db:
            db.executescript("""
                CREATE TABLE sales (
                    status TEXT NOT NULL, total_cents INTEGER, tax_cents INTEGER,
                    shipping_cents INTEGER, order_id TEXT, order_date TEXT,
                    product TEXT, category TEXT, brand TEXT, quantity INTEGER,
                    payment_method TEXT, country TEXT, customer_id TEXT, discount REAL
                );
                CREATE VIEW delivered AS
                SELECT *, total_cents - tax_cents - shipping_cents AS revenue_cents
                FROM sales WHERE status = 'Delivered';
            """)
            placeholders = ", ".join("?" for _ in COLUMNS)
            db.executemany(f"INSERT INTO sales VALUES ({placeholders})",
                           transactions(workbook["Amazon (1)"]))
            result = db.execute((ROOT / "sql/revenue.sql").read_text())
            for (name, *_), value in zip(result.description, result.fetchone()):
                print(f"{name.removesuffix('_cents')}: {format_value(name, value)}")

            if args.all:
                for path in sorted((ROOT / "sql/analysis").glob("*.sql")):
                    result = db.execute(path.read_text())
                    columns = [field[0] for field in result.description]
                    print(f"\n{path.stem}")
                    print("\t".join(column.removesuffix("_cents") for column in columns))
                    for row in result:
                        print("\t".join(format_value(c, v) for c, v in zip(columns, row)))
    finally:
        workbook.close()


if __name__ == "__main__":
    main()
