# Write your MySQL query statement below
SELECT customer_id, total_orders, peak_hour_percentage, average_rating
FROM
(SELECT DISTINCT customer_id,
COUNT(order_id) OVER(PARTITION BY customer_id) as total_orders,
ROUND((SUM(CASE 
        WHEN (TIME(order_timestamp) BETWEEN '11:00:00' AND '14:00:00') OR (TIME(order_timestamp) BETWEEN '18:00:00' AND '21:00:00') 
        THEN 1
        ELSE 0 
END) OVER(PARTITION BY customer_id) / COUNT(order_id) OVER(PARTITION BY customer_id) ), 2) * 100 as peak_hour_percentage,
ROUND(AVG(order_rating) OVER(PARTITION BY customer_id), 2) as average_rating,
ROUND((SUM(CASE WHEN order_rating IS NOT NULL THEN 1 ELSE 0 END) OVER(PARTITION BY customer_id) / COUNT(order_id) OVER(PARTITION BY customer_id)) * 100, 2) as rated_orders_percentage
FROM restaurant_orders)t
WHERE total_orders >= 3 AND peak_hour_percentage >= 60 AND average_rating >= 4 AND rated_orders_percentage >= 50
ORDER BY average_rating DESC, customer_id DESC