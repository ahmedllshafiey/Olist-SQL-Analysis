/* =========================================================
   Customers count by city and state
   ========================================================= */
WITH customers_by_location AS (
    SELECT
        customer_city,
        customer_state,
        COUNT(*) AS total_customers
    FROM customers
    GROUP BY customer_city, customer_state
)
SELECT *
FROM customers_by_location
ORDER BY total_customers DESC;


/* =========================================================
   Orders placed per day
   ========================================================= */
WITH daily_orders AS (
    SELECT
        DATE(order_purchase_timestamp) AS purchase_date,
        COUNT(*) AS total_orders
    FROM orders
    GROUP BY DATE(order_purchase_timestamp)
)
SELECT *
FROM daily_orders
ORDER BY total_orders DESC;


/* =========================================================
   Most ordered product categories
   ========================================================= */
WITH category_orders AS (
    SELECT
        c.product_category_name_english AS category_name,
        COUNT(*) AS total_orders
    FROM products p
    JOIN order_items oi 
        ON p.product_id = oi.product_id
    JOIN category_name c 
        ON p.product_category_name = c.product_category_name_english
    GROUP BY c.product_category_name_english
)
SELECT *
FROM category_orders
ORDER BY total_orders DESC;


/* =========================================================
   Average delivery delay by month and year
   ========================================================= */
WITH delivery_time_analysis AS (
    SELECT
        YEAR(order_purchase_timestamp) AS purchase_year,
        MONTH(order_purchase_timestamp) AS purchase_month,
        AVG(
            DATEDIFF(
                order_estimated_delivery_date,
                order_delivered_customer_date
            )
        ) AS avg_delivery_delay_days
    FROM orders
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
    GROUP BY
        YEAR(order_purchase_timestamp),
        MONTH(order_purchase_timestamp)
)
SELECT *
FROM delivery_time_analysis
ORDER BY purchase_year, purchase_month;
