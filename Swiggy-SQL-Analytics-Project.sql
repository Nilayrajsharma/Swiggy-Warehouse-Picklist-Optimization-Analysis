CREATE DATABASE swiggy;
USE swiggy;


CREATE TABLE customers (
                        customer_id INT PRIMARY KEY,
                        customer_name VARCHAR(100), 
                        age INT, 
                        gender VARCHAR(20), 
                        registration_date DATE );

SELECT * FROM customers;

CREATE TABLE restaurants ( 
                        restaurant_id INT PRIMARY KEY, 
                        restaurant_name VARCHAR(150), 
                        city VARCHAR(100), 
                        opening_hours VARCHAR(50) );

SELECT * FROM restaurants;

CREATE TABLE riders ( 
                        rider_id INT PRIMARY KEY, 
                        rider_name VARCHAR(100), 
                        sign_up DATE );
                        
SELECT * FROM riders;

CREATE TABLE orders ( 
                        order_id INT PRIMARY KEY, 
                        customer_id INT, 
                        restaurant_id INT, 
                        order_item VARCHAR(255), 
                        order_date DATE, order_time TIME, 
                        order_status VARCHAR(50), 
                        total_amount DECIMAL(10,2), 
                        rating INT, 
                        FOREIGN KEY (customer_id) REFERENCES customers(customer_id), 
                        FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id) );

SELECT * FROM orders;
SELECT COUNT(*) FROM orders;   

CREATE TABLE deliveries ( 
                        delivery_id INT PRIMARY KEY, 
                        order_id INT, 
                        delivery_status VARCHAR(50), 
                        delivery_time TIME, 
                        rider_id INT, 
                        FOREIGN KEY (order_id) REFERENCES orders(order_id), 
                        FOREIGN KEY (rider_id) REFERENCES riders(rider_id) );
                                          
SELECT * FROM deliveries;
SELECT COUNT(*) FROM deliveries;                        

/*=========================================================
                    ORDER ANALYSIS
=========================================================*/

-- Question 1 : Find total number of orders

SELECT COUNT(*) AS total_orders FROM orders;


-- Question 2 : Find total revenue generated

SELECT SUM(total_amount) AS total_revenue FROM orders;


-- Question 3 : Find average order value

SELECT ROUND(AVG(total_amount),2) AS avg_order_value FROM orders;


-- Question 4 : Count orders by status

SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;


-- Question 5 : Find highest order amount

SELECT MAX(total_amount) AS highest_order
FROM orders;


-- Question 6 : Find lowest order amount

SELECT MIN(total_amount) AS lowest_order
FROM orders;


-- Question 7 : Find monthly order trend

SELECT MONTH(order_date) AS month_no, COUNT(*) AS total_orders
FROM orders
GROUP BY MONTH(order_date)
ORDER BY month_no;


-- Question 8 : Find monthly revenue trend

SELECT MONTH(order_date) AS month_no, SUM(total_amount) AS revenue
FROM orders
GROUP BY MONTH(order_date)
ORDER BY month_no;


/*=========================================================
                  CUSTOMER ANALYSIS
=========================================================*/

-- Question 9 : Find total customers

SELECT COUNT(*) AS total_customers
FROM customers;


-- Question 10 : Find customers who placed the most orders

SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC;


-- Question 11 : Find top 10 customers by spending

SELECT c.customer_name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 10;


-- Question 12 : Find customer lifetime value

SELECT c.customer_name, SUM(o.total_amount) AS lifetime_value
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY lifetime_value DESC;


-- Question 13 : Find average spending per customer

SELECT customer_id, ROUND(AVG(total_amount),2) AS avg_spending
FROM orders
GROUP BY customer_id;


-- Question 14 : Find customers who ordered more than 5 times

SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 5;


-- Question 15 : Find customers who never placed an order

SELECT c.customer_id, c.customer_name
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


/*=========================================================
                RESTAURANT ANALYSIS
=========================================================*/

-- Question 16 : Find total restaurants

SELECT COUNT(*) AS total_restaurants FROM restaurants;


-- Question 17 : Find top restaurants by revenue

SELECT r.restaurant_name,SUM(o.total_amount) AS revenue
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
ORDER BY revenue DESC;


-- Question 18 : Find restaurant receiving highest orders

SELECT r.restaurant_name, COUNT(*) AS total_orders
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
ORDER BY total_orders DESC;


-- Question 19 : Find average rating of each restaurant

SELECT r.restaurant_name, ROUND(AVG(o.rating),2) AS avg_rating
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
ORDER BY avg_rating DESC;


-- Question 20 : Find revenue generated by each city

SELECT r.city,SUM(o.total_amount) AS revenue
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.city
ORDER BY revenue DESC;


/*=========================================================
                  RIDER ANALYSIS
=========================================================*/

-- Question 21 : Find total riders

SELECT COUNT(*) AS total_riders FROM riders;


-- Question 22 : Find rider with highest deliveries

SELECT rider_id, COUNT(*) AS deliveries_completed
FROM deliveries
GROUP BY rider_id
ORDER BY deliveries_completed DESC;


-- Question 23 : Find rider with lowest deliveries

SELECT rider_id, COUNT(*) AS deliveries_completed
FROM deliveries
GROUP BY rider_id
ORDER BY deliveries_completed ASC;


-- Question 24 : Find deliveries completed by each rider

SELECT rider_id, COUNT(*) AS total_deliveries
FROM deliveries
GROUP BY rider_id;


/*=========================================================
                DELIVERY ANALYSIS
=========================================================*/

-- Question 25 : Count deliveries by status

SELECT delivery_status, COUNT(*) AS total_deliveries
FROM deliveries
GROUP BY delivery_status;


-- Question 26 : Calculate delivery success rate

SELECT ROUND(SUM(CASE WHEN delivery_status='Delivered' THEN 1 ELSE 0 END) * 100 / COUNT(*),2) AS success_rate
FROM deliveries;


-- Question 27 : Find total delivered orders

SELECT COUNT(*) AS delivered_orders FROM deliveries
WHERE delivery_status='Delivered';


/*=========================================================
                  ADVANCED SQL
=========================================================*/

-- Question 28 : Rank customers by spending

SELECT customer_id,
	   SUM(total_amount) AS spending,
       DENSE_RANK() OVER(
       ORDER BY SUM(total_amount) DESC) AS customer_rank
FROM orders
GROUP BY customer_id;


-- Question 29 : Rank restaurants by revenue

SELECT restaurant_id,
       SUM(total_amount) AS revenue,
       DENSE_RANK() OVER(
       ORDER BY SUM(total_amount) DESC) AS restaurant_rank
FROM orders
GROUP BY restaurant_id;


-- Question 30 : Find highest spending customer in each city

WITH customer_spending AS
(
SELECT
    r.city,
    c.customer_name,
    SUM(o.total_amount) AS spending,
    RANK() OVER(
        PARTITION BY r.city
        ORDER BY SUM(o.total_amount) DESC
    ) AS rank_no
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN restaurants r
ON o.restaurant_id = r.restaurant_id
GROUP BY r.city,c.customer_name
)

SELECT *
FROM customer_spending
WHERE rank_no = 1;


/*=========================================================*
* DAILY ORDER & REVENUE ANALYSIS (EXTENDED)
*=========================================================*/

-- Q31: Find daily order trend
SELECT order_date, COUNT(*) AS total_orders
FROM orders
GROUP BY order_date
ORDER BY order_date;

-- Q32: Find daily revenue trend
SELECT order_date, SUM(total_amount) AS revenue
FROM orders
GROUP BY order_date
ORDER BY order_date;

-- Q33: Find peak order day (highest orders)
SELECT order_date, COUNT(*) AS total_orders
FROM orders
GROUP BY order_date
ORDER BY total_orders DESC
LIMIT 1;

-- Q34: Find peak revenue day
SELECT order_date, SUM(total_amount) AS revenue
FROM orders
GROUP BY order_date
ORDER BY revenue DESC
LIMIT 1;


/*=========================================================*
* RESTAURANT PERFORMANCE DEEP ANALYSIS
*=========================================================*/

-- Q35: Find restaurants with low rating (<3)
SELECT r.restaurant_name, ROUND(AVG(o.rating),2) AS avg_rating
FROM restaurants r
JOIN orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
HAVING AVG(o.rating) < 3;

-- Q36: Find most popular food item
SELECT order_item, COUNT(*) AS times_ordered
FROM orders
GROUP BY order_item
ORDER BY times_ordered DESC;

-- Q37: Find revenue by food item
SELECT order_item, SUM(total_amount) AS revenue
FROM orders
GROUP BY order_item
ORDER BY revenue DESC;

-- Q38: Restaurant with highest average order value
SELECT r.restaurant_name,
ROUND(AVG(o.total_amount),2) AS avg_order_value
FROM restaurants r
JOIN orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
ORDER BY avg_order_value DESC;


/*=========================================================*
* CUSTOMER BEHAVIOR ANALYSIS (ADVANCED)
*=========================================================*/

-- Q39: Repeat vs New customers
SELECT customer_id,
COUNT(*) AS total_orders,
CASE 
    WHEN COUNT(*) = 1 THEN 'New Customer'
    ELSE 'Repeat Customer'
END AS customer_type
FROM orders
GROUP BY customer_id;

-- Q40: Find inactive customers (no recent orders)
SELECT c.customer_id, c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Q41: Average order gap per customer
SELECT customer_id,
AVG(DATEDIFF(next_order, order_date)) AS avg_gap_days
FROM (
    SELECT customer_id,
           order_date,
           LEAD(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS next_order
    FROM orders
) t
GROUP BY customer_id;


/*=========================================================*
* RIDER PERFORMANCE ANALYSIS (ADVANCED)
*=========================================================*/

-- Q42: Average deliveries per rider per day
SELECT rider_id,
COUNT(*) / COUNT(DISTINCT delivery_time) AS avg_deliveries_per_day
FROM deliveries
GROUP BY rider_id;

-- Q43: Fastest rider (based on delivery time)
SELECT rider_id,
AVG(TIME_TO_SEC(delivery_time)) AS avg_delivery_seconds
FROM deliveries
GROUP BY rider_id
ORDER BY avg_delivery_seconds ASC;

-- Q44: Delivery failure percentage
SELECT 
ROUND(
SUM(CASE WHEN delivery_status != 'Delivered' THEN 1 ELSE 0 END) * 100 / COUNT(*),2
) AS failure_rate
FROM deliveries;


/*=========================================================*
* CITY LEVEL BUSINESS ANALYSIS
*=========================================================*/

-- Q45: Top cities by orders
SELECT r.city, COUNT(*) AS total_orders
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY r.city
ORDER BY total_orders DESC;

-- Q46: Revenue per order by city
SELECT r.city,
SUM(o.total_amount)/COUNT(*) AS revenue_per_order
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY r.city
ORDER BY revenue_per_order DESC;


/*=========================================================*
* DELIVERY & DATA QUALITY ANALYSIS
*=========================================================*/

-- Q47: Find undelivered orders
SELECT o.order_id, d.delivery_status
FROM orders o
LEFT JOIN deliveries d ON o.order_id = d.order_id
WHERE d.delivery_status != 'Delivered' OR d.delivery_status IS NULL;

-- Q48: Find missing delivery records
SELECT o.order_id
FROM orders o
LEFT JOIN deliveries d ON o.order_id = d.order_id
WHERE d.order_id IS NULL;

-- Q49: Average delivery time by status
SELECT delivery_status,
AVG(TIME_TO_SEC(delivery_time)) AS avg_delivery_time
FROM deliveries
GROUP BY delivery_status;


/*=========================================================*
* BUSINESS KPI SUMMARY QUERIES
*=========================================================*/

-- Q50: Overall business KPIs
SELECT 
COUNT(*) AS total_orders,
SUM(total_amount) AS revenue,
ROUND(AVG(total_amount),2) AS avg_order_value
FROM orders;

-- Q51: Delivery success rate
SELECT 
ROUND(
SUM(CASE WHEN delivery_status='Delivered' THEN 1 ELSE 0 END) * 100 / COUNT(*),2
) AS success_rate
FROM deliveries;