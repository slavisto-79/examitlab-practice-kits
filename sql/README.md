# Reconcile a sales refresh in SQLite

Use the SQLite command-line shell from this folder. Run `sqlite3 :memory:` and enter the following commands at the SQLite prompt. The database disappears when you exit.

```text
.read load.sql
.headers on
.mode column
SELECT * FROM refreshed LIMIT 3;
```

The [approved export](../pl-300/Sales.csv) has one line per order. The [refresh](../pl-300/Sales-refresh.csv) should contain exactly the same rows. Each row has an order ID, date, product, region, quantity, unit price and cost.

1. **SELECT** — Calculate the number of rows and gross revenue in each table. Use Quantity × UnitPrice.
2. **GROUP BY** — Show the order IDs that occur more than once in refreshed and their counts.
3. **JOIN** — Join the repeated rows to the approved orders by OrderID. How much revenue does each extra copy add? Check all columns before assuming the copies match.
4. **Reconcile** — Remove identical duplicates in a query. Compare the result against approved in both directions. Check for differences even if the totals match.
5. **Report** — Return revenue by region after the repair, highest first. Break ties alphabetically.

When ready, enter `.read answers.sql` at the prompt or [read the queries](answers.sql).

<details>
<summary>Expected results</summary>

The approved export has 36 rows and $12,885. The refresh has 38 and $13,160. Orders 2024-1-0 and 2024-1-1 occur twice and add $75 and $200. The repaired data has zero missing and zero unexpected rows. Regions S and W tie at $4,395 each, followed by N at $4,095.

</details>

[Try 30 more SQL exercises in your browser](https://examitlab.com/tools/sql-practice) or [run the same case in Power BI](../pl-300/).
