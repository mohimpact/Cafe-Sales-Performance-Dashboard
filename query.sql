UPDATE cafe_sales 
SET Item = NULL 
WHERE CAST(Item AS CHAR) IN ('ERROR', 'UNKNOWN', ' ', '');

UPDATE cafe_sales 
SET Payment_Method = NULL 
WHERE CAST(Payment_Method AS CHAR) IN ('ERROR', 'UNKNOWN', ' ', '');

UPDATE cafe_sales 
SET Location = NULL 
WHERE CAST(Location AS CHAR) IN ('ERROR', 'UNKNOWN', ' ', '');

UPDATE cafe_sales
SET Transaction_Date = NULL
WHERE CAST(Transaction_Date AS CHAR) IN ('ERROR', 'UNKNOWN', ' ', '');

-- 2. Clean Numeric and Date Columns
UPDATE cafe_sales SET Quantity = NULL WHERE CAST(Quantity AS CHAR) = 'ERROR';
UPDATE cafe_sales SET Price_Per_Unit = NULL WHERE CAST(Price_Per_Unit AS CHAR) = 'ERROR';
UPDATE cafe_sales SET Total_Spent = NULL WHERE CAST(Total_Spent AS CHAR) = 'ERROR';
UPDATE cafe_sales SET Transaction_Date = NULL WHERE CAST(Transaction_Date AS CHAR) = 'ERROR';

-- 3. Recalculate Total_Spent for cleaned rows
UPDATE cafe_sales 
SET Total_Spent = CAST(Quantity AS DECIMAL(10,2)) * CAST(Price_Per_Unit AS DECIMAL(10,2))
WHERE Total_Spent IS NULL 
  AND Quantity IS NOT NULL 
  AND Price_Per_Unit IS NOT NULL;

-- 4. Final step: Modify column types to proper formats
ALTER TABLE cafe_sales 
MODIFY COLUMN Quantity INT,
MODIFY COLUMN Price_Per_Unit DECIMAL(10, 2),
MODIFY COLUMN Total_Spent DECIMAL(10, 2),
MODIFY COLUMN Transaction_Date DATE;

-- 5. Check your work
DESCRIBE cafe_sales;

What are our top 5 best-selling items by revenue?

SELECT Item, 
    SUM(Total_Spent) AS Total_Revenue, 
    COUNT(Transaction_ID) AS Number_of_Sales, 
    AVG(Price_Per_Unit) AS Avg_Price 
FROM 
    cafe_sales WHERE Item IS NOT NULL 
GROUP BY 
    Item ORDER BY Total_Revenue DESC
LIMIT 5;

What is the total revenue per location?

SELECT 
    Location, 
    SUM(Total_Spent) AS Total_Revenue,
    COUNT(Transaction_ID) AS Total_Transactions
FROM 
    cafe_sales
WHERE 
    Location IS NOT NULL
GROUP BY 
    Location
ORDER BY 
    Total_Revenue DESC;

What is our average transaction value?

SELECT 
    COUNT(Transaction_ID) AS Total_Number_of_Sales,
    SUM(Total_Spent) AS Total_Revenue,
    ROUND(AVG(Total_Spent), 2) AS Average_Transaction_Value
FROM 
    cafe_sales
WHERE 
    Total_Spent IS NOT NULL;

Which items are sold in the highest quantity?

    SELECT
      Item,
      COUNT(Quantity) AS highest_quantity
FROM
      cafe_sales
WHERE Item is not null
GROUP BY Item
ORDER BY highest_quantity DESC;

How many 'UNKNOWN' or NULL values are left in our categorical columns?

SELECT 
    
    SUM(CASE WHEN Item IS NULL OR Item = 'UNKNOWN' THEN 1 ELSE 0 END) AS Missing_Items,
    
    
    SUM(CASE WHEN Payment_Method IS NULL OR Payment_Method = 'UNKNOWN' THEN 1 ELSE 0 END) AS Missing_Payments,
    
   
    SUM(CASE WHEN Location IS NULL OR Location = 'UNKNOWN' THEN 1 ELSE 0 END) AS Missing_Locations,
    
    
    COUNT(*) AS Total_Records
FROM 
    cafe_sales;

What is the most popular payment method?

SELECT 
    Payment_Method, 
    COUNT(*) AS Number_of_Transactions,
    SUM(Total_Spent) AS Total_Revenue,
    ROUND(AVG(Total_Spent), 2) AS Average_Spend_Per_Order
FROM 
    cafe_sales
WHERE 
    Payment_Method IS NOT NULL
GROUP BY 
    Payment_Method
ORDER BY 
    Number_of_Transactions DESC;
