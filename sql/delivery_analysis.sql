-- Quick Commerce Delivery Failure Intelligence
-- Practice dataset is simulated. Table: delivery_orders
CREATE DATABASE IF NOT EXISTS delivery_intelligence;
USE delivery_intelligence;

-- Create table (import CSV after creating schema)
CREATE TABLE IF NOT EXISTS delivery_orders (
  order_id VARCHAR(20) PRIMARY KEY,
  order_date DATE,
  city VARCHAR(50),
  delivery_zone VARCHAR(50),
  order_hour INT,
  distance_km DECIMAL(6,2),
  traffic_level VARCHAR(20),
  weather VARCHAR(20),
  active_orders_per_rider INT,
  delivery_time_min DECIMAL(6,1),
  delivery_speed_group VARCHAR(30)
);

-- 1. Overall delivery KPIs
SELECT COUNT(*) AS orders,
       ROUND(AVG(delivery_time_min),2) AS avg_delivery_min,
       ROUND(AVG(distance_km),2) AS avg_distance_km,
       ROUND(100*SUM(delivery_speed_group='Slow')/COUNT(*),2) AS slow_delivery_share_pct
FROM delivery_orders;

-- 2. Traffic association
SELECT traffic_level, COUNT(*) AS orders,
       ROUND(AVG(delivery_time_min),2) AS avg_delivery_min
FROM delivery_orders
GROUP BY traffic_level
ORDER BY avg_delivery_min DESC;

-- 3. Weather association
SELECT weather, COUNT(*) AS orders,
       ROUND(AVG(delivery_time_min),2) AS avg_delivery_min
FROM delivery_orders
GROUP BY weather
ORDER BY avg_delivery_min DESC;

-- 4. City performance
SELECT city, COUNT(*) AS orders,
       ROUND(AVG(delivery_time_min),2) AS avg_delivery_min
FROM delivery_orders
GROUP BY city
ORDER BY avg_delivery_min DESC;

-- 5. Peak-hour performance
SELECT order_hour, COUNT(*) AS orders,
       ROUND(AVG(delivery_time_min),2) AS avg_delivery_min
FROM delivery_orders
GROUP BY order_hour
ORDER BY order_hour;

-- 6. Distance bands
SELECT CASE WHEN distance_km <= 2 THEN '0-2 km'
            WHEN distance_km <= 5 THEN '2-5 km'
            WHEN distance_km <= 8 THEN '5-8 km'
            ELSE '8+ km' END AS distance_band,
       COUNT(*) AS orders,
       ROUND(AVG(delivery_time_min),2) AS avg_delivery_min
FROM delivery_orders
GROUP BY distance_band
ORDER BY MIN(distance_km);

-- 7. Zone-level operational review
SELECT delivery_zone, COUNT(*) AS orders,
       ROUND(AVG(delivery_time_min),2) AS avg_delivery_min,
       ROUND(AVG(active_orders_per_rider),2) AS avg_orders_per_rider
FROM delivery_orders
GROUP BY delivery_zone
HAVING COUNT(*) >= 30
ORDER BY avg_delivery_min DESC;

-- 8. Window function: rank cities by average delivery time
WITH city_metrics AS (
  SELECT city, AVG(delivery_time_min) AS avg_time
  FROM delivery_orders GROUP BY city
)
SELECT city, ROUND(avg_time,2) AS avg_delivery_min,
       DENSE_RANK() OVER (ORDER BY avg_time DESC) AS slowest_city_rank
FROM city_metrics;
