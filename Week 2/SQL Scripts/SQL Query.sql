-- 1. What is the total number of unique orders?
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM african2.orders_mav;

-- 2. What is the total revenue generated?
SELECT ROUND(SUM(price_usd), 2) AS total_revenue
FROM african2.orders_mav;

-- 3. Which five products generate the highest revenue?
SELECT p.product_id, p.product_name,
       ROUND(SUM(oi.price_usd), 2) AS revenue
FROM african2.order_items oi
JOIN african2.products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC
LIMIT 5;

-- 4. Which product categories or product types perform best, where available?
SELECT p.product_name,
       COUNT(*) AS units_sold,
       ROUND(SUM(oi.price_usd), 2) AS revenue,
       ROUND(SUM(oi.price_usd - oi.cogs_usd), 2) AS profit
FROM african2.order_items oi
JOIN african2.products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC;

-- 5. Which marketing sources generate the most website sessions?
SELECT utm_source, COUNT(*) AS sessions
FROM african2.website_sessions
GROUP BY utm_source
ORDER BY sessions DESC;

-- 6. Which device type generates the most website traffic?
SELECT device_type, COUNT(*) AS sessions
FROM african2.website_sessions
GROUP BY device_type
ORDER BY sessions DESC;

-- 7. What is the website session-to-order conversion rate?
SELECT COUNT(DISTINCT s.website_session_id) AS sessions,
       COUNT(DISTINCT o.order_id) AS orders,
       ROUND(COUNT(DISTINCT o.order_id) / COUNT(DISTINCT s.website_session_id) * 100, 2) AS conversion_rate_pct
FROM african2.website_sessions s
LEFT JOIN african2.orders_mav o ON s.website_session_id = o.website_session_id;

-- 8. What is the total number and value of refunds?
SELECT COUNT(*) AS refund_count,
       ROUND(SUM(refund_amount_usd), 2) AS refund_value
FROM african2.order_item_refunds;

-- 9. Which months recorded the highest and lowest revenue?
SELECT DATE_FORMAT(created_at, '%Y-%m') AS month,
       ROUND(SUM(price_usd), 2) AS revenue
FROM african2.orders_mav
GROUP BY month
ORDER BY revenue DESC;

-- 10. What is the average order value?
SELECT ROUND(AVG(price_usd), 2) AS avg_order_value
FROM african2.orders_mav;