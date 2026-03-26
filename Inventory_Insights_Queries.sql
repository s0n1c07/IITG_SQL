
-- 1. Stock Level Calculation
SELECT Store_ID, Product_ID, SUM(Inventory_Level) AS Total_Inventory
FROM Inventory
GROUP BY Store_ID, Product_ID;

-- 2. Low Inventory Detection (less than 50% of forecast)
SELECT i.Date, i.Store_ID, i.Product_ID, i.Inventory_Level, f.Demand_Forecast
FROM Inventory i
JOIN Forecasts f ON i.Date = f.Date AND i.Store_ID = f.Store_ID AND i.Product_ID = f.Product_ID
WHERE i.Inventory_Level < f.Demand_Forecast * 0.5;

-- 3. Reorder Point Estimation (7-day rolling average)
WITH RollingAvg AS (
  SELECT Store_ID, Product_ID, Date,
         AVG(Units_Sold) OVER (
           PARTITION BY Store_ID, Product_ID
           ORDER BY Date
           ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
         ) AS Avg_Units_Sold
  FROM Sales
)
SELECT * FROM RollingAvg WHERE Avg_Units_Sold IS NOT NULL;

-- 4. Inventory Turnover Analysis
SELECT s.Product_ID,
       SUM(s.Units_Sold) / NULLIF(AVG(i.Inventory_Level), 0) AS Inventory_Turnover
FROM Sales s
JOIN Inventory i ON s.Date = i.Date AND s.Store_ID = i.Store_ID AND s.Product_ID = i.Product_ID
GROUP BY s.Product_ID;

-- 5. Summary Report with KPIs
SELECT p.Category,
       COUNT(CASE WHEN i.Inventory_Level < f.Demand_Forecast THEN 1 END) AS Stockouts,
       AVG(i.Inventory_Level) AS Avg_Inventory_Level
FROM Inventory i
JOIN Products p ON i.Product_ID = p.Product_ID
JOIN Forecasts f ON i.Date = f.Date AND i.Store_ID = f.Store_ID AND i.Product_ID = f.Product_ID
GROUP BY p.Category;

-- 6. View: Sales With Weather Info
GO
CREATE VIEW Sales_With_Weather AS
SELECT 
    s.*, 
    w.Weather_Condition
FROM Sales s
JOIN Stores st ON s.Store_ID = st.Store_ID
JOIN Weather w ON s.Date = w.Date AND st.Region = w.Region;

-- 7. View: Inventory With Weather Info
GO
CREATE VIEW Inventory_With_Weather AS
SELECT 
    i.*, 
    w.Weather_Condition
FROM Inventory i
JOIN Stores st ON i.Store_ID = st.Store_ID
JOIN Weather w ON i.Date = w.Date AND st.Region = w.Region;

-- 8. View: Forecasts With Weather Info
GO
CREATE VIEW Forecasts_With_Weather AS
SELECT 
    f.*, 
    w.Weather_Condition
FROM Forecasts f
JOIN Stores st ON f.Store_ID = st.Store_ID
JOIN Weather w ON f.Date = w.Date AND st.Region = w.Region;

-- 9. Analysis: Effect of Weather on Sales
GO
SELECT Weather_Condition, AVG(Units_Sold) AS Avg_Sales
FROM Sales_With_Weather
GROUP BY Weather_Condition
ORDER BY Avg_Sales DESC;
