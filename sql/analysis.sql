-- Revenue by country
SELECT
  u.country,
  SUM(oi.sale_price) AS revenue
FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
JOIN `bigquery-public-data.thelook_ecommerce.orders` o
  ON oi.order_id = o.order_id
JOIN `bigquery-public-data.thelook_ecommerce.users` u
  ON o.user_id = u.id
GROUP BY u.country
ORDER BY revenue DESC
LIMIT 10;

-- Orders and AOV by country
SELECT
  u.country,
  COUNT(DISTINCT o.order_id) AS total_orders,
  SUM(oi.sale_price) AS revenue,
  SAFE_DIVIDE(SUM(oi.sale_price), COUNT(DISTINCT o.order_id)) AS avg_order_value
FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
JOIN `bigquery-public-data.thelook_ecommerce.orders` o
  ON oi.order_id = o.order_id
JOIN `bigquery-public-data.thelook_ecommerce.users` u
  ON o.user_id = u.id
GROUP BY u.country
ORDER BY revenue DESC
LIMIT 10;

-- Revenue by product category
SELECT
  p.category,
  SUM(oi.sale_price) AS revenue
FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
JOIN `bigquery-public-data.thelook_ecommerce.products` p
  ON oi.product_id = p.id
GROUP BY p.category
ORDER BY revenue DESC
LIMIT 10;

-- Orders per user by country
SELECT
  u.country,
  COUNT(DISTINCT o.order_id) AS total_orders,
  COUNT(DISTINCT u.id) AS total_users,
  SAFE_DIVIDE(COUNT(DISTINCT o.order_id), COUNT(DISTINCT u.id)) AS orders_per_user
FROM `bigquery-public-data.thelook_ecommerce.orders` o
JOIN `bigquery-public-data.thelook_ecommerce.users` u
  ON o.user_id = u.id
GROUP BY u.country
ORDER BY orders_per_user DESC
LIMIT 10;

-- Revenue per user by country
SELECT
  u.country,
  SUM(oi.sale_price) AS revenue,
  COUNT(DISTINCT u.id) AS users,
  SAFE_DIVIDE(SUM(oi.sale_price), COUNT(DISTINCT u.id)) AS revenue_per_user
FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
JOIN `bigquery-public-data.thelook_ecommerce.orders` o
  ON oi.order_id = o.order_id
JOIN `bigquery-public-data.thelook_ecommerce.users` u
  ON o.user_id = u.id
GROUP BY u.country
ORDER BY revenue_per_user DESC
LIMIT 10;