
-- Query 1: Customer Purchase Frequency
SELECT customer_id, COUNT(*) as order_count
FROM orders
GROUP BY customer_id
ORDER BY order_count DESC
LIMIT 10;

-- Query 2: Revenue by City
SELECT c.customer_city, SUM(oi.price) as total_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_city
ORDER BY total_revenue DESC
LIMIT 10;

-- Query 3: Running Total Revenue by City (Window Function)
SELECT 
    c.customer_city,
    SUM(oi.price) as city_revenue,
    SUM(SUM(oi.price)) OVER (ORDER BY SUM(oi.price) DESC) as running_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_city
ORDER BY city_revenue DESC
LIMIT 10;

-- Query 4: Category Analysis with CTE
WITH category_analysis AS (
    SELECT 
        p.product_category_name,
        COUNT(DISTINCT o.order_id) as total_orders,
        SUM(oi.price) as total_revenue,
        AVG(oi.price) as avg_order_value,
        COUNT(DISTINCT o.customer_id) as num_distinct_customers
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY p.product_category_name
)
SELECT 
    product_category_name,
    total_orders,
    total_revenue,
    ROUND(avg_order_value, 2) as avg_order_value,
    num_distinct_customers
FROM category_analysis
ORDER BY total_revenue DESC
LIMIT 10;

-- Query 5: Least Popular Products (LEFT JOIN)
SELECT 
    p.product_id,
    p.product_category_name,
    COUNT(oi.order_id) as times_ordered
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_category_name
ORDER BY times_ordered ASC
LIMIT 20;
