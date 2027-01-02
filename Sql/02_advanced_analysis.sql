USE shopsight;

-- month over month revenue growth
WITH monthly AS (
  SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
         SUM(final_amount) AS revenue
  FROM orders
  WHERE order_status = 'Delivered'
  GROUP BY month
)
SELECT month,
       ROUND(revenue) AS revenue,
       ROUND((revenue - LAG(revenue) OVER (ORDER BY month))
             / LAG(revenue) OVER (ORDER BY month) * 100, 1) AS growth_pct
FROM monthly
ORDER BY month;

-- how many customers ordered more than once
WITH customer_orders AS (
  SELECT customer_id, COUNT(*) AS order_count
  FROM orders
  WHERE order_status = 'Delivered'
  GROUP BY customer_id
)
SELECT COUNT(*) AS total_customers,
       SUM(order_count > 1) AS repeat_customers,
       ROUND(SUM(order_count > 1) / COUNT(*) * 100, 1) AS repeat_pct
FROM customer_orders;

-- top 3 products by revenue in each category
WITH product_sales AS (
  SELECT p.category, p.product_id,
         SUM(oi.item_revenue) AS revenue
  FROM order_items oi
  JOIN orders o ON o.order_id = oi.order_id
  JOIN products p ON p.product_id = oi.product_id
  WHERE o.order_status = 'Delivered'
  GROUP BY p.category, p.product_id
),
ranked AS (
  SELECT category, product_id, revenue,
         RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS rnk
  FROM product_sales
)
SELECT category, product_id, ROUND(revenue) AS revenue, rnk
FROM ranked
WHERE rnk <= 3
ORDER BY category, rnk;