-- Fix Stores: one Store_ID per Region (pick any region for duplicates)
INSERT INTO Stores (Store_ID, Region)
SELECT Store_ID, MIN(Region)
FROM InventoryData
GROUP BY Store_ID;

-- Fix Products: one Product_ID per Category/Seasonality (pick any)
INSERT INTO Products (Product_ID, Category, Seasonality)
SELECT Product_ID, MIN(Category), MIN(Seasonality)
FROM InventoryData
GROUP BY Product_ID;

-- Inventory
INSERT INTO Inventory (Date, Store_ID, Product_ID, Inventory_Level)
SELECT Date, Store_ID, Product_ID, Inventory_Level
FROM InventoryData;

-- Sales
INSERT INTO Sales (Date, Store_ID, Product_ID, Units_Sold, Units_Ordered, Price, Discount)
SELECT Date, Store_ID, Product_ID, Units_Sold, Units_Ordered, Price, Discount
FROM InventoryData;

-- Forecasts
INSERT INTO Forecasts (Date, Store_ID, Product_ID, Demand_Forecast)
SELECT Date, Store_ID, Product_ID, Demand_Forecast
FROM InventoryData;

-- Promotions (Avoid PK duplication by grouping)
INSERT INTO Promotions (Date, Store_ID, Holiday_Promotion)
SELECT Date, Store_ID, MAX(CAST(Holiday_Promotion AS VARCHAR(50)))
FROM InventoryData
GROUP BY Date, Store_ID;

-- Weather (avoid duplicate per Date+Region)
INSERT INTO Weather (Date, Region, Weather_Condition)
SELECT Date, Region, MAX(Weather_Condition)
FROM InventoryData
GROUP BY Date, Region;

-- Competitor Pricing
INSERT INTO CompetitorPricing (Date, Store_ID, Product_ID, Competitor_Pricing)
SELECT Date, Store_ID, Product_ID, Competitor_Pricing
FROM InventoryData;
