-- Total Revenue
SELECT SUM(Total_Sales) AS Total_Revenue
FROM sales_transactions;

-- Sales by Channel
SELECT Channel,
       SUM(Total_Sales) AS Revenue
FROM sales_transactions
GROUP BY Channel;

-- Top Products
SELECT Product_ID,
       SUM(Quantity) AS Units_Sold
FROM sales_transactions
GROUP BY Product_ID
ORDER BY Units_Sold DESC
LIMIT 10;

-- Monthly Revenue
SELECT MONTH(Date) AS Month,
       SUM(Total_Sales) AS Revenue
FROM sales_transactions
GROUP BY Month;

-- Return Analysis
SELECT Return_Reason,
       COUNT(*) AS Total_Returns
FROM returns
GROUP BY Return_Reason;