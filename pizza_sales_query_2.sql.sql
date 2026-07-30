
SELECT * FROM Pizza_Sales

SELECT DATENAME(DW, order_date) AS order_day, COUNT(DISTINCT order_id) AS Total_Orders
FROM Pizza_Sales
GROUP BY DATENAME(DW, order_date)

SELECT DATENAME(MONTH, order_id) AS Month_Name, COUNT(DISTINCT order_id) AS Total_Orders
FROM Pizza_Sales
GROUP BY DATENAME(MONTH, order_id)
ORDER BY Total_Orders DESC

SELECT pizza_category, SUM(total_price) AS Total_Sales, SUM(total_price) * 100 / 
(SELECT SUM(total_price) FROM Pizza_Sales WHERE MONTH(order_date) = 1) AS PCT
FROM Pizza_Sales
WHERE MONTH(order_date) = 1 
GROUP BY pizza_category

SELECT pizza_size, CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_Sales, CAST(SUM(total_price) * 100 / 
(SELECT SUM(total_price) FROM Pizza_Sales WHERE DATEPART(QUARTER, order_date)=1) AS DECIMAL(10,2)) AS PCT
FROM Pizza_Sales
WHERE DATEPART(QUARTER, order_date)=1
GROUP BY pizza_size
ORDER BY PCT DESC

SELECT TOP 5 pizza_name, sum(quantity) AS Total_Quantity FROM Pizza_Sales
GROUP BY pizza_name
ORDER BY Total_Quantity DESC

SELECT TOP 5 pizza_name, sum(quantity) AS Total_Quantity FROM Pizza_Sales
GROUP BY pizza_name
ORDER BY Total_Quantity ASC

SELECT TOP 5 pizza_name, COUNT(DISTINCT order_id) AS Total_Orders FROM Pizza_Sales
GROUP BY pizza_name
ORDER BY Total_Orders DESC

SELECT TOP 5 pizza_name, COUNT(DISTINCT order_id) AS Total_Orders FROM Pizza_Sales
GROUP BY pizza_name
ORDER BY Total_ ASC
