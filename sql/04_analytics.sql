-- Total Revenue

SELECT
    SUM(amount) AS Revenue
FROM fact_sales;


-- Revenue by Category

SELECT
    p.category,
    SUM(f.amount) AS Revenue
FROM fact_sales f
JOIN dim_product p
    ON f.product_key = p.product_key
GROUP BY p.category;


-- Top Selling Product using RANK()

SELECT *
FROM (
    SELECT
        p.product_name,
        SUM(f.amount) AS Revenue,
        RANK() OVER (
            ORDER BY SUM(f.amount) DESC
        ) AS RankNo
    FROM fact_sales f
    JOIN dim_product p
        ON f.product_key = p.product_key
    GROUP BY p.product_name
) x
WHERE RankNo = 1;


-- Revenue by Category using CTE

WITH RevenueCTE AS (
    SELECT
        p.category,
        SUM(f.amount) AS Revenue
    FROM fact_sales f
    JOIN dim_product p
        ON f.product_key = p.product_key
    GROUP BY p.category
)

SELECT *
FROM RevenueCTE;

-- Top Revenue Product using ROW_NUMBER

SELECT *
FROM (
    SELECT
        p.product_name,
        SUM(f.amount) AS Revenue,
        ROW_NUMBER() OVER (
            ORDER BY SUM(f.amount) DESC
        ) AS RowNum
    FROM fact_sales f
    JOIN dim_product p
        ON f.product_key = p.product_key
    GROUP BY p.product_name
) x
WHERE RowNum = 1;

-- Total Orders

SELECT
    COUNT(*) AS TotalOrders
FROM fact_sales;