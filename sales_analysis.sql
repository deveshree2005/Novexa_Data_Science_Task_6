-- 1. Select all data
SELECT *
FROM sales;


-- 2. Select specific columns
SELECT Product, Category, Sales
FROM sales;


-- 3. Filter Technology products
SELECT *
FROM sales
WHERE Category = 'Technology';


-- 4. Sales greater than 500
SELECT Product, Category, Sales
FROM sales
WHERE Sales > 500;


-- 5. Sort sales from highest to lowest
SELECT Product, Category, Sales
FROM sales
ORDER BY Sales DESC;


-- 6. Count total orders
SELECT COUNT(*) AS Total_Orders
FROM sales;


-- 7. Calculate total sales
SELECT SUM(Sales) AS Total_Sales
FROM sales;


-- 8. Calculate average sales
SELECT AVG(Sales) AS Average_Sales
FROM sales;


-- 9. Find minimum sales
SELECT MIN(Sales) AS Minimum_Sales
FROM sales;


-- 10. Find maximum sales
SELECT MAX(Sales) AS Maximum_Sales
FROM sales;


-- 11. Total sales by category
SELECT Category, SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Category;


-- 12. Average sales by region
SELECT Region, AVG(Sales) AS Average_Sales
FROM sales
GROUP BY Region;


-- 13. Number of orders by category
SELECT Category, COUNT(*) AS Total_Orders
FROM sales
GROUP BY Category;


-- 14. Total quantity by product
SELECT Product, SUM(Quantity) AS Total_Quantity
FROM sales
GROUP BY Product
ORDER BY Total_Quantity DESC;


-- 15. Technology sales by region
SELECT Region, SUM(Sales) AS Total_Sales
FROM sales
WHERE Category = 'Technology'
GROUP BY Region
ORDER BY Total_Sales DESC;


-- 16. Products with total sales greater than 500
SELECT Product, SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Product
HAVING SUM(Sales) > 500
ORDER BY Total_Sales DESC;