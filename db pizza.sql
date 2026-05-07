select *from pizza_sales

select sum(total_price) as Total_revenue from pizza_sales

select (sum(total_price) / count(distinct order_id)) as avg_order_value from pizza_sales


select sum(quantity) as Total_pizza_sold from pizza_sales

select count(distinct order_id) as Toatal_orders from pizza_sales

select cast(cast(sum(quantity) as decimal(10,2)) /
cast(count(distinct order_id) as decimal(10,2)) as decimal(10,2))
as Avg_pizzas_Per_order from pizza_sales

select DATENAME(DW,order_date) as order_day, count(distinct order_id) as Total_orders from pizza_sales group by DATENAME(DW,order_date)



select DATENAME(MONTH, order_date) as Month_name, count(distinct order_id) as Total_orders from pizza_sales group by DATENAME(MONTH, order_date)

select pizza_category, cast(sum(total_price) as DECIMAL(10,2)) AS Total_revenue, cast(sum(total_price) * 100/(select sum(total_price) from pizza_sales)
as DECIMAL(10,2)) as PCT from pizza_sales group by pizza_category

select pizza_size, cast(sum(total_price) as decimal(10,2)) as Total_revenue, cast(sum(total_price) * 100/(select sum(total_price) from pizza_sales)
as decimal(10,2)) as pct from pizza_sales group by pizza_size order by pizza_size


SELECT pizza_category, SUM(quantity) as Total_Quantity_Sold
FROM pizza_sales
WHERE MONTH(order_date) = 2
GROUP BY pizza_category
ORDER BY Total_Quantity_Sold DESC


SELECT Top 5 pizza_name, SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue DESC



SELECT Top 5 pizza_name, SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue ASC

SELECT Top 5 pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC

SELECT TOP 5 pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold ASC

SELECT Top 5 pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders DESC


SELECT Top 5 pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders ASC







