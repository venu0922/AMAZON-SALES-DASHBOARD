# AMAZON-SALES-DASHBOARD
Interactive Amazon Sales Dashboard built in Microsoft Excel — analyzing 100K+ transactional records with Pivot Tables, Slicers, KPI cards, and dynamic charts. One-page, presentation-ready.
<br>
Author - Venugopal Pandey

## SQL revenue report

From the repository root, run the following with Python 3 and SQLite support.

```sh
python -m pip install openpyxl
python revenue.py
```

The script reads the full transaction sheet in `project.xlsx` and runs
[the revenue query](sql/revenue.sql) in SQLite using integer cents.
Excel slicers affect the dashboard display only.

| Measure | Workbook result |
| --- | ---: |
| Transaction rows, all statuses | 100,000 |
| Delivered rows | 74,628 |
| TotalAmount, all statuses | 91,825,647.92 |
| TotalAmount, delivered only | 68,372,677.10 |
| Delivered merchandise revenue | 62,731,302.20 |

Delivered merchandise revenue sums `TotalAmount - Tax - ShippingCost` for
rows marked `Delivered`. Amounts use the workbook's monetary units.
