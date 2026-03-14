create database Zomato;
use Zomato;

desc food; -- no key
desc menu; -- no key
desc orders; -- no key
desc restaurant; -- no key
desc users; -- no key

-- Count rows
SELECT COUNT(*) FROM food;   -- food-99952, menu-
-- NULL check
SELECT COUNT(*)
FROM menu
WHERE f_id IS NULL;
-- identify duplicates
SELECT sales_amount, COUNT(*)
FROM orders
GROUP BY sales_amount
HAVING COUNT(*) > 1;
SET SQL_SAFE_UPDATES = 0;

-- Remove invalid values
DELETE FROM orders
WHERE sales_amount <= 0;
DELETE FROM restaurant
WHERE rating = '--'
  AND rating_count = 'Too Few Ratings';
UPDATE restaurant
SET cost = REPLACE(cost, 'â‚¹', '');
UPDATE restaurant
SET menu = REPLACE(menu, 'Menu/', '');

alter table food drop column MyUnknownColumn;
alter table menu drop column MyUnknownColumn;
alter table orders drop column MyUnknownColumn;
alter table restaurant drop column MyUnknownColumn;
alter table users drop column MyUnknownColumn;

select * from users;

-- What are the top 10 restaurants by total sales amount?
select r.name,sum(o.sales_amount) as total_sales
from restaurant r 
left join orders o on r.r_id = o.r_id
group by r.name
order by total_sales desc
limit 10;

-- What is the average rating and total rating count for restaurants in the top 20 cities?
SELECT
    r.city,
    ROUND(AVG(r.rating), 2) AS avg_rating,
    SUM(r.rating_count) AS total_rating_count
FROM Restaurant r
JOIN (
    SELECT city
    FROM Restaurant
    GROUP BY city
    ORDER BY COUNT(r_id) DESC
    LIMIT 10
) t
ON r.city = t.city
GROUP BY r.city
ORDER BY total_rating_count DESC;

select * from orders;

-- What are the monthly order trends based on order volume over time?  
SELECT
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    COUNT(sales_qty) AS total_orders
FROM orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY order_year, order_month;

-- What are the top 5 most popular cuisines by order volume?
select * from orders;

SELECT
    m.cuisine,
    COUNT(o.sales_qty) AS total_orders
FROM orders o
JOIN menu m
    ON o.r_id = m.r_id
GROUP BY m.cuisine
ORDER BY total_orders DESC
LIMIT 5;

-- What is the distribution of vegetarian vs non-vegetarian items ordered?
select * from food;
SELECT
    f.veg_or_non_veg AS food_type,
    COUNT(m.f_id) AS total_items
FROM menu m
JOIN food f
    ON m.f_id = f.f_id
GROUP BY f.veg_or_non_veg;

-- What are the top 20 cities by the number of restaurants?
SELECT
    city,
    COUNT(r_id) AS total_restaurants
FROM Restaurant
GROUP BY city
ORDER BY total_restaurants DESC
LIMIT 20;

-- Who are the top 15 highest-spending users?
SELECT
    u.user_id,
    u.name,
    SUM(o.sales_amount) AS total_spent
FROM orders o
JOIN users u
    ON o.user_id = u.user_id
GROUP BY u.user_id, u.name
ORDER BY total_spent DESC
LIMIT 15;

-- What are the top 15 cuisines with the highest average menu prices?
SELECT
    cuisine,
    ROUND(AVG(price), 2) AS avg_menu_price
FROM menu
GROUP BY cuisine
ORDER BY avg_menu_price DESC
LIMIT 15;

-- Which restaurants offer the most diverse menu, based on the number of unique cuisines and dishes available?
SELECT 
    r.name,
    COUNT(DISTINCT m.cuisine) AS unique_cuisines,
    COUNT(DISTINCT m.f_id) AS unique_dishes
FROM restaurant r
JOIN menu m 
ON r.r_id = m.r_id
JOIN food f 
ON m.f_id = f.f_id
GROUP BY r.name
ORDER BY unique_cuisines DESC, unique_dishes DESC
LIMIT 10;

-- What are the most ordered food items across all restaurants?
SELECT 
    f.item,
    COUNT(o.sales_qty) AS total_orders
FROM orders o
JOIN menu m 
ON o.r_id = m.r_id
JOIN food f 
ON m.f_id = f.f_id
GROUP BY f.item
ORDER BY total_orders DESC
LIMIT 10;

-- How does spending behavior differ between genders?
SELECT 
    u.Gender,
    COUNT(o.sales_qty) AS total_orders,
    SUM(o.sales_amount) AS total_spending,
    AVG(o.sales_amount) AS avg_order_value
FROM users u
JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.Gender;

-- On which days of the week do restaurants experience peak order volumes?
SELECT 
    DAYNAME(order_date) AS day_of_week,
    COUNT(sales_qty) AS total_orders
FROM orders
GROUP BY day_of_week
ORDER BY total_orders DESC;

-- How does order frequency vary across different income groups?
SELECT 
    u.`Monthly Income`,
    COUNT(o.sales_qty) AS total_orders
FROM users u
JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.`Monthly Income`
ORDER BY total_orders DESC;
