# Why did sales jump after refresh?

Finance signed off on [Sales.csv](Sales.csv). A later [refresh](Sales-refresh.csv) contains the same orders but shows higher revenue. Each order in this sample has exactly one line. Amounts are in USD.

1. Load both files into separate tables. Set OrderID to text and Quantity and UnitPrice to whole numbers.
2. Compute the sum of Quantity × UnitPrice for each file. In Power BI, use the measure below for the table named Sales and adapt the table name for the refresh.
3. In a copy of the refresh query, group by OrderID and count rows. Inspect every repeated ID against the approved file. Are all seven fields identical?
4. Repair the refresh. Compare row count, total units and revenue with the approved file. Check for missing orders as well as extra ones.

```dax
Revenue = SUMX(Sales, Sales[Quantity] * Sales[UnitPrice])
```

<details>
<summary>Check your repair</summary>

The refresh has 38 rows and $13,160. The extra copies of 2024-1-0 and 2024-1-1 add $75 and $200. In Power Query, remove duplicate rows using all seven columns. The result has 36 rows, 234 units and $12,885. Compare the two tables in both directions using left anti joins on all columns. Both comparisons should be empty.

For an order with multiple lines you would need a line identifier before assuming a repeat was a mistake.

</details>

[Check your totals in the Power BI worksheet](https://examitlab.com/labs/pl-300#sales-worksheet) or [solve it with SQLite](../sql/).
