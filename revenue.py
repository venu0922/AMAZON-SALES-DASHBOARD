"""Run the SQL revenue report on the dashboard workbook."""
import sqlite3
from decimal import Decimal
from pathlib import Path

from openpyxl import load_workbook

ROOT = Path(__file__).resolve().parent


def cents(value):
    amount = Decimal(str(value)) * 100
    rounded = amount.to_integral_value()
    if abs(amount - rounded) > Decimal("0.000001"):
        raise ValueError(f"Unexpected fractional cent: {value}")
    return int(rounded)


def transactions(sheet):
    rows = iter(sheet.values)
    header = next(rows)
    status, total, tax, shipping = map(
        header.index, ("OrderStatus", "TotalAmount", "Tax", "ShippingCost")
    )
    for row in rows:
        if any(value is not None for value in row):
            yield row[status], cents(row[total]), cents(row[tax]), cents(row[shipping])


def main():
    workbook = load_workbook(ROOT / "project.xlsx", read_only=True, data_only=True)
    try:
        with sqlite3.connect(":memory:") as db:
            db.execute("CREATE TABLE sales (status TEXT NOT NULL, total_cents INTEGER,"
                       " tax_cents INTEGER, shipping_cents INTEGER)")
            db.executemany("INSERT INTO sales VALUES (?, ?, ?, ?)",
                           transactions(workbook["Amazon (1)"]))
            result = db.execute((ROOT / "sql/revenue.sql").read_text())
            for (name, *_), value in zip(result.description, result.fetchone()):
                if name.endswith("_cents"):
                    print(f"{name[:-6]}: {Decimal(value) / 100:,.2f}")
                else:
                    print(f"{name}: {value:,}")
    finally:
        workbook.close()


if __name__ == "__main__":
    main()
