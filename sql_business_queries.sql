-- Q1: Top Category & Product by Total Revenue
SELECT 
    Category,
    Product,
    COUNT(*) AS total_orders,
    ROUND(SUM(Total_Sales), 2) AS total_revenue,
    ROUND(AVG(Total_Sales), 2) AS avg_order_value
FROM cleaned_sales_dataset
GROUP BY Category, Product
ORDER BY total_revenue DESC;

-- Q2: Monthly Sales & Order Trend
SELECT 
    Order_Month,
    Order_Month_Name,
    COUNT(*) AS total_orders,
    ROUND(SUM(Total_Sales), 2) AS monthly_revenue
FROM cleaned_sales_dataset
GROUP BY Order_Month, Order_Month_Name
ORDER BY Order_Month;

-- Q3: Top Cities by Revenue & Average Order Value
SELECT 
    City,
    COUNT(*) AS total_orders,
    ROUND(SUM(Total_Sales), 2) AS total_revenue,
    ROUND(AVG(Total_Sales), 2) AS avg_order_value
FROM cleaned_sales_dataset
GROUP BY City
ORDER BY total_revenue DESC;

-- Q4: Gender-wise Sales Performance
SELECT 
    Gender,
    COUNT(*) AS total_orders,
    ROUND(SUM(Total_Sales), 2) AS total_revenue,
    ROUND(AVG(Total_Sales), 2) AS avg_order_value
FROM cleaned_sales_dataset
GROUP BY Gender
ORDER BY total_revenue DESC;

-- Q5: Age Group Revenue Breakdown
SELECT 
    Age_Group,
    COUNT(*) AS total_orders,
    ROUND(SUM(Total_Sales), 2) AS total_revenue
FROM cleaned_sales_dataset
GROUP BY Age_Group
ORDER BY total_revenue DESC;

-- Q6: Repeat Customers Identification (More than 1 order)
SELECT 
    Customer_ID,
    Customer_Name,
    COUNT(*) AS order_count,
    ROUND(SUM(Total_Sales), 2) AS lifetime_spend
FROM cleaned_sales_dataset
GROUP BY Customer_ID, Customer_Name
HAVING COUNT(*) > 1
ORDER BY order_count DESC, lifetime_spend DESC;