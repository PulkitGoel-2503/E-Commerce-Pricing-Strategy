/*
SELECT COUNT(*) AS Total_Records, COUNT(DISTINCT order_id) AS Total_Records, COUNT(DISTINCT product_id) AS Total_Products, SUM(quantity) AS Total_Quantity_Sold, 
SUM(gross_sales) AS Total_Gross_Sales, SUM(discount_amount) AS Total_Discount, SUM(net_sales) AS Total_Net_Sales, SUM(profit) AS Total_Profit, AVG(product_rating) AS Average_Product_Rating FROM ecommerce_data;
*/

/* Category Wise Sales and Profit */

/*
SELECT product_category, COUNT(DISTINCT order_id) AS Total_Orders, SUM(gross_sales) AS Total_Gross_Sales, SUM(quantity) AS Total_Quantity_Sold, SUM(discount_amount) AS Total_Discount_Amount, SUM(net_sales) AS Total_Net_Sales, SUM(profit) AS Total_Profit, ROUND((SUM(profit) / NULLIF(SUM(net_sales), 0)) * 100, 2 ) AS Profit_Margin_Percentage FROM ecommerce_data
GROUP BY product_category
ORDER BY Total_Profit DESC;
*/
USE ecommerce_pricing_analysis;
/*
SELECT product_category, SUM(net_sales) AS Total_Sales, SUM(profit) AS Total_Profit FROM ecommerce_data
GROUP BY product_category
ORDER BY Total_Profit DESC;
*/

/* Product Wise Total Sales */

/* Query-1 Top 10 Product by Revenue */
/*
SELECT product_id, product_name, product_category, SUM(quantity) AS Total_Quantity_Sold, SUM(net_sales) AS Total_Revenue FROM ecommerce_data
GROUP BY product_id, product_name, product_category
ORDER BY Total_Revenue DESC
LIMIT 10;
*/
/* Last 10 Product by Revenue */
/*
SELECT product_id, product_name, product_category, SUM(quantity) AS Total_Quantity_Sold, SUM(net_sales) AS Total_Revenue FROM ecommerce_data
GROUP BY product_id, product_name, product_category
ORDER BY Total_Revenue ASC
LIMIT 10;
*/

/* Top 10 Most Profitable Products */
/*
SELECT product_id, product_name, product_category, SUM(quantity) AS Total_Quantity_Sold, SUM(net_sales) AS Total_Sales, SUM(profit) AS Total_Profit FROM ecommerce_data
GROUP BY product_id, product_name, product_category
ORDER BY Total_Profit DESC
LIMIT 10;
*/
/* Bottom 10 Least Profitable Products */
/*
SELECT product_id, product_name, product_category, SUM(quantity) AS Total_Quantity_Sold, SUM(net_sales) AS Total_Sales, SUM(profit) AS Total_Profit FROM ecommerce_data
GROUP BY product_id, product_name, product_category
ORDER BY Total_Profit ASC
LIMIT 10;
*/
/* Discount Impact on Sales and Profit*/
/*
SELECT Discount_Category, COUNT(*) AS Total_Records, SUM(quantity) AS Total_Quantity_Sold, SUM(discount_amount) AS Total_Discount, SUM(net_sales) AS Total_Sales, SUM(profit) AS Total_Profit, ROUND(AVG(discount_percentage) * 100, 2) AS Average_Discount_Percentage FROM ecommerce_data
GROUP BY Discount_Category
ORDER BY Total_Profit DESC;
*/
/*Discount Wise profit Margin Analyse */
/*
SELECT Discount_Category, SUM(net_sales) AS Total_Sales, SUM(profit) AS Total_Profit, ROUND((SUM(profit) / NULLIF(SUM(net_sales), 0)) * 100, 2) AS Profit_Margin_Percentage FROM ecommerce_data
GROUP BY Discount_Category
ORDER BY Profit_Margin_Percentage DESC;
*/
/* Product Pricing and Profit Analysis */
/*
SELECT product_id, product_name, product_category, unit_price_y AS Product_Price, product_cost_y AS Product_Cost, SUM(quantity) AS Total_Quantity_Sold, SUM(net_sales) AS Total_Revenue, SUM(profit) AS Total_Profit, ROUND((SUM(profit) / NULLIF(SUM(net_sales), 0)) * 100, 2) AS Profit_Margin_Percentage FROM ecommerce_data
GROUP BY product_id, product_name, product_category, unit_price_y, product_cost_y
ORDER BY Total_Profit DESC;
*/
/* Order price vs Catalog Price Analysis */
/*
SELECT product_id, product_name, ROUND(AVG(unit_price_x), 2) AS Order_Item_Price, ROUND(AVG(unit_price_y), 2) AS Catalog_Price, ROUND(AVG(unit_price_y - unit_price_x), 2) AS Price_Difference, ROUND(AVG(product_cost_x), 2) AS Order_Item_Cost, ROUND(AVG(product_cost_y), 2) AS Catalog_Cost FROM ecommerce_data
GROUP BY product_id, product_name
ORDER BY Price_Difference DESC
LIMIT 10;
*/
/* hIGH rEVEMUE BUT lOW pROFIT pRODUCTS */
/*
SELECT product_id, product_name, product_category, SUM(quantity) AS Total_Quantity_Sold, SUM(net_sales) AS Total_Revenue, SUM(profit) AS Total_Profit, ROUND((SUM(profit) / NULLIF(SUM(net_sales), 0)) * 100, 2) AS Profit_Margin_Percentage FROM ecommerce_data
GROUP BY product_id, product_name, product_category
HAVING SUM(net_sales) > 0 AND (SUM(profit) / SUM(net_sales)) * 100 < 10
ORDER BY Total_Revenue DESC 
LIMIT 10;
*/
/* Loss Making Product Analysis */
/*
SELECT product_id, product_name, product_category, SUM(quantity) AS Total_Quantity_Sold, SUM(net_sales) AS Total_Revenue, SUM(profit) AS Total_Profit FROM ecommerce_data
GROUP BY product_id, product_name, product_category
HAVING SUM(profit) < 0
ORDER BY Total_Profit ASC;
*/
/* Product profitability Ranking Using Window Function */
/*
WITH Product_Profit AS (
    SELECT product_id, product_name, product_category, SUM(net_sales) AS Total_Sales, SUM(profit) AS Total_Profit FROM ecommerce_data
    GROUP BY product_id, product_name, product_category
)
SELECT product_id, product_name, product_category, Total_Sales, Total_Profit,
RANK() OVER (
    ORDER BY Total_Profit DESC
) AS Profit_Rank
FROM Product_Profit
ORDER BY Profit_Rank
LIMIT 20;
*/
/* Category Wise Product Ranking */
/*
WITH Product_Profit AS (
    SELECT product_id, product_name, product_category, SUM(net_sales) AS Total_Revenue, SUM(profit) AS Total_Profit FROM ecommerce_data
    GROUP BY product_id, product_name, product_category
)
SELECT product_id, product_name, product_category, Total_Revenue, Total_Profit,
DENSE_RANK() OVER (
    PARTITION BY product_category
    ORDER BY Total_Profit DESC
) AS Category_Rank FROM Product_Profit
ORDER BY product_category, Category_Rank;
*/
/* Category Wise Profit Contribution Analysis */
WITH Category_Profit AS (
    SELECT
        product_category,
        SUM(net_sales) AS Total_Revenue,
        SUM(profit) AS Total_Profit
    FROM ecommerce_data
    GROUP BY product_category
)

SELECT
    product_category,
    Total_Revenue,
    Total_Profit,

    SUM(Total_Profit) OVER() AS Overall_Profit,

    ROUND(
        (Total_Profit / NULLIF(SUM(Total_Profit) OVER(), 0)) * 100,
        2
    ) AS Profit_Contribution_Percentage

FROM Category_Profit
ORDER BY Profit_Contribution_Percentage DESC;

















































