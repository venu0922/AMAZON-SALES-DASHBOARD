# AMAZON-SALES-DASHBOARD
Interactive Amazon Sales Dashboard built in Microsoft Excel — analyzing 100K+ transactional records with Pivot Tables, Slicers, KPI cards, and dynamic charts. One-page, presentation-ready.
<br>
Author - Venugopal Pandey

## SQL revenue report

From the repository root, run the following with Python 3.9+ and SQLite 3.25+.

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

## Sales analysis

Run `python revenue.py --all` to execute all 16 SQL queries in one pass.
The original revenue summary runs first, followed by the 15 standalone queries
in [sql/analysis](sql/analysis). Each result table is labeled with its query filename.

| Queries | Questions answered |
| --- | --- |
| 01–04 | What is the value of each order status? Which products lead by units and by revenue? What share comes from the top three products? |
| 05–06 | How much does each category contribute, and which product leads within each category? |
| 07–09 | How does monthly revenue change, how much has accumulated, and which dates had the highest revenue? |
| 10–12 | How does average order value vary by payment method? Which countries generate revenue? What percentage of each brand’s transaction rows are marked returned? |
| 13–15 | How much revenue comes from repeat customers? How do units and revenue vary by discount? How much of delivered order value is merchandise, tax, and shipping? |

Products are grouped by workbook product name. Dates refer to order placement.
Queries 01 and 12 include all statuses. The other analysis queries use delivered
transactions. Average order value includes tax and shipping.
