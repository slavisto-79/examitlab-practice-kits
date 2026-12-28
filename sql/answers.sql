-- 1. SQLite converts the plain integer strings in this dataset during multiplication.
SELECT 'approved' AS source, COUNT(*) AS rows_in_file, SUM(Quantity * UnitPrice) AS revenue FROM approved
UNION ALL
SELECT 'refreshed', COUNT(*), SUM(Quantity * UnitPrice) FROM refreshed;

-- 2. This export has exactly one row per order.
SELECT OrderID, COUNT(*) AS copies
FROM refreshed GROUP BY OrderID HAVING COUNT(*) > 1 ORDER BY OrderID;

-- 3. Count extra copies only when all seven columns match the approved line.
SELECT a.OrderID, (COUNT(*) - 1) * a.Quantity * a.UnitPrice AS extra_revenue
FROM approved AS a JOIN refreshed AS r
  USING (OrderID, OrderDate, ProductID, RegionID, Quantity, UnitPrice, Cost)
GROUP BY a.OrderID, a.Quantity, a.UnitPrice
HAVING COUNT(*) > 1 ORDER BY a.OrderID;

-- 4. Confirm the full row sets match and the repaired count is right.
WITH repaired AS (SELECT DISTINCT * FROM refreshed)
SELECT (SELECT COUNT(*) FROM repaired) AS repaired_rows,
       (SELECT COUNT(*) FROM (SELECT * FROM approved EXCEPT SELECT * FROM repaired)) AS missing,
       (SELECT COUNT(*) FROM (SELECT * FROM repaired EXCEPT SELECT * FROM approved)) AS unexpected;

-- 5. Sort tied regions consistently.
WITH repaired AS (SELECT DISTINCT * FROM refreshed)
SELECT RegionID, SUM(Quantity * UnitPrice) AS revenue
FROM repaired GROUP BY RegionID ORDER BY revenue DESC, RegionID;
