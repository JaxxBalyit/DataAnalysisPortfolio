SELECT * FROM customers LIMIT 20;

-- Q1.
SELECT gender, SUM(purchase_amount) AS revenue
FROM customers
GROUP BY gender;

-- Q2.
SELECT customer_id, purchase_amount
FROM customers
WHERE discount_applied = 'Yes'
AND purchase_amount >= (SELECT AVG(purchase_amount) FROM customers);

-- Q3.
SELECT item_purchased, ROUND(AVG(review_rating), 2) AS average_product_rating
FROM customers
GROUP BY item_purchased
ORDER BY AVG(review_rating) DESC
LIMIT 5;

-- Q4.
SELECT shipping_type, ROUND(AVG(purchase_amount), 2) AS average_purchase_amount
FROM customers
WHERE shipping_type IN ('Standard', 'Express')
GROUP BY shipping_type;

-- Q5.
SELECT subscription_status, 
COUNT(customer_id) AS total_customers,
ROUND(AVG(purchase_amount), 2) AS avg_spend,
ROUND(SUM(purchase_amount), 2) AS total_revenue
FROM customers
GROUP BY subscription_status
ORDER BY total_revenue, avg_spend DESC;

-- Q6.
SELECT item_purchased, 
ROUND(100 * SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END)/COUNT(*), 2) AS discount_rate
FROM customers
GROUP BY item_purchased
ORDER BY discount_rate DESC
LIMIT 5;

-- Q7.
WITH customer_type AS (
  SELECT customer_id, previous_purchases,
  CASE 
    WHEN previous_purchases = 1 THEN 'New'
    WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
    ELSE 'Loyal'
  END AS customer_segment
  FROM customers
)
SELECT customer_segment, COUNT(*) AS total_customers
FROM customer_type
GROUP BY customer_segment;

-- Q8.
WITH item_count AS (
  SELECT category, item_purchased,
  COUNT(customer_id) as total_orders,
  ROW_NUMBER() OVER(PARTITION BY category ORDER BY COUNT(customer_id) DESC) as item_rank
  FROM customers
  GROUP BY category, item_purchased
)
SELECT item_rank, category, item_purchased, total_orders
FROM item_count
WHERE item_rank <= 3;

-- Q9.
SELECT subscription_status,
COUNT(customer_id) AS repeat_buyers
FROM customers
WHERE previous_purchases > 5
GROUP BY subscription_status;

-- Q10.
SELECT age_group,
SUM(purchase_amount) AS total_revenue
FROM customers
GROUP BY age_group
ORDER BY total_revenue DESC;