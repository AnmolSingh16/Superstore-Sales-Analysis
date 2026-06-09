

USE superstore_analysis;

SELECT COUNT(*) FROM SampleSuperstore;

-- total sales
SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM samplesuperstore;

-- Total Profit
SELECT ROUND(SUM(Profit),2) AS Total_Profit
FROM samplesuperstore;

-- Total Orders
SELECT COUNT(*) AS Total_Orders
FROM samplesuperstore;

-- Sales by Category
SELECT Category,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM samplesuperstore
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Profit by Region
SELECT Region,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM samplesuperstore
GROUP BY Region
ORDER BY Total_Profit DESC;

-- Top 10 Products by Sales
SELECT `Sub-Category`,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM samplesuperstore
GROUP BY `Sub-Category`
ORDER BY Total_Sales DESC
LIMIT 10;

-- Top 10 Most Profitable Sub-Categories
SELECT `Sub-Category`,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM samplesuperstore
GROUP BY `Sub-Category`
ORDER BY Total_Profit DESC
LIMIT 10;

-- Loss-Making Categories
SELECT Category,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM samplesuperstore
GROUP BY Category
ORDER BY Total_Profit ASC;

-- Average Discount by Category
SELECT Category,
       ROUND(AVG(Discount)*100,2) AS Avg_Discount_Percent
FROM samplesuperstore
GROUP BY Category;	