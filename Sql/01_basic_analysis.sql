USE shopsight;

-- overall numbers for delivered orders
SELECT COUNT(*) AS total_orders,
       ROUND(SUM(final_amount)) AS revenue,
       ROUND(AVG(final_amount)) AS avg_order_value
FROM orders
WHERE order_status = 'Delivered';

-- top 10 states by revenue
SELECT delivery_state,
       ROUND(SUM(final_amount)) AS revenue
FROM orders
WHERE order_status = 'Delivered'
GROUP BY delivery_state
ORDER BY revenue DESC
LIMIT 10;

-- category revenue, profit and margin
SELECT p.category,
       ROUND(SUM(oi.item_revenue)) AS revenue,
       ROUND(SUM(oi.profit)) AS profit,
       ROUND(SUM(oi.profit) / SUM(oi.item_revenue) * 100, 1) AS margin_pct
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN products p ON p.product_id = oi.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY revenue DESC;