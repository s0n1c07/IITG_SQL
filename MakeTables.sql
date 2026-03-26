USE InventoryDB;
GO

-- 1. Stores
CREATE TABLE Stores (
    Store_ID VARCHAR(50) PRIMARY KEY,
    Region VARCHAR(50)
);

-- 2. Products
CREATE TABLE Products (
    Product_ID VARCHAR(50) PRIMARY KEY,
    Category VARCHAR(50),
    Seasonality VARCHAR(50)
);

-- 3. Inventory
CREATE TABLE Inventory (
    Date DATE,
    Store_ID VARCHAR(50),
    Product_ID VARCHAR(50),
    Inventory_Level INT,
    PRIMARY KEY (Date, Store_ID, Product_ID),
    FOREIGN KEY (Store_ID) REFERENCES Stores(Store_ID),
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);

-- 4. Sales
CREATE TABLE Sales (
    Date DATE,
    Store_ID VARCHAR(50),
    Product_ID VARCHAR(50),
    Units_Sold INT,
    Units_Ordered INT,
    Price DECIMAL(18,10),
    Discount DECIMAL(18,10),
    PRIMARY KEY (Date, Store_ID, Product_ID),
    FOREIGN KEY (Store_ID) REFERENCES Stores(Store_ID),
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);

-- 5. Forecasts
CREATE TABLE Forecasts (
    Date DATE,
    Store_ID VARCHAR(50),
    Product_ID VARCHAR(50),
    Demand_Forecast DECIMAL(18,10),
    PRIMARY KEY (Date, Store_ID, Product_ID),
    FOREIGN KEY (Store_ID) REFERENCES Stores(Store_ID),
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);

-- 6. Promotions
CREATE TABLE Promotions (
    Date DATE,
    Store_ID VARCHAR(50),
    Holiday_Promotion VARCHAR(50),
    PRIMARY KEY (Date, Store_ID),
    FOREIGN KEY (Store_ID) REFERENCES Stores(Store_ID)
);

-- 7. Weather
CREATE TABLE Weather (
    Date DATE,
    Region VARCHAR(50),
    Weather_Condition VARCHAR(50),
    PRIMARY KEY (Date, Region)
);

-- 8. CompetitorPricing
CREATE TABLE CompetitorPricing (
    Date DATE,
    Store_ID VARCHAR(50),
    Product_ID VARCHAR(50),
    Competitor_Pricing DECIMAL(18,10),
    PRIMARY KEY (Date, Store_ID, Product_ID),
    FOREIGN KEY (Store_ID) REFERENCES Stores(Store_ID),
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);
