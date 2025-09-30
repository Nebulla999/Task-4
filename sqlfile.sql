
-- 1. Create the table
CREATE TABLE sales_data (
    ORDERNUMBER INT,
    QUANTITYORDERED INT,
    PRICEEACH DECIMAL(10,2),
    ORDERLINENUMBER INT,
    SALES DECIMAL(10,2),
    ORDERDATE DATE,
    STATUS VARCHAR(20),
    QTR_ID INT,
    MONTH_ID INT,
    YEAR_ID INT,
    PRODUCTLINE VARCHAR(50),
    MSRP DECIMAL(10,2),
    PRODUCTCODE VARCHAR(20),
    CUSTOMERNAME VARCHAR(100),
    PHONE VARCHAR(20),
    ADDRESSLINE1 VARCHAR(100),
    ADDRESSLINE2 VARCHAR(100),
    CITY VARCHAR(50),
    STATE VARCHAR(50),
    POSTALCODE VARCHAR(20),
    COUNTRY VARCHAR(50),
    TERRITORY VARCHAR(50),
    CONTACTLASTNAME VARCHAR(50),
    CONTACTFIRSTNAME VARCHAR(50),
    DEALSIZE VARCHAR(20)
);

-- 2. Sample SELECT with filtering
SELECT ORDERNUMBER, SALES, STATUS, ORDERDATE
FROM sales_data
WHERE STATUS = 'Shipped'
ORDER BY ORDERDATE DESC;

-- 3. Aggregate: Total sales per year
SELECT YEAR_ID, SUM(SALES) AS TotalSales
FROM sales_data
GROUP BY YEAR_ID
ORDER BY TotalSales DESC;

-- 4. Subquery: Customers with above-average sales
SELECT CUSTOMERNAME, SALES
FROM sales_data
WHERE SALES > (
    SELECT AVG(SALES) FROM sales_data
);

-- 5. Join simulation: Assume a customer table exists
-- (If not, skip this section or create a dummy table)
-- CREATE TABLE customers (...);
-- SELECT sd.CUSTOMERNAME, c.CustomerType
-- FROM sales_data sd
-- JOIN customers c ON sd.CUSTOMERNAME = c.CustomerName;

-- 6. View: Monthly sales summary
CREATE VIEW monthly_sales_summary AS
SELECT MONTH_ID, YEAR_ID, SUM(SALES) AS TotalSales, COUNT(*) AS Orders
FROM sales_data
GROUP BY MONTH_ID, YEAR_ID;

-- 7. Index for performance
CREATE INDEX idx_orderdate ON sales_data(ORDERDATE);
CREATE INDEX idx_customer ON sales_data(CUSTOMERNAME);

-- 8. Handling NULLs (if any)
SELECT *
FROM sales_data
WHERE ADDRESSLINE2 IS NULL;

-- 9. Deal size analysis
SELECT DEALSIZE, COUNT(*) AS NumOrders, SUM(SALES) AS TotalSales
FROM sales_data
GROUP BY DEALSIZE
ORDER BY TotalSales DESC;
