DROP Database IF EXISTS stock_alert;
CREATE DATABASE IF NOT EXISTS stock_alert;
USE stock_alert;

CREATE TABLE stores (
  store_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  city VARCHAR(100) NOT NULL
);

CREATE TABLE categories (
  category_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE products (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  category_id INT NOT NULL,
  FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE inventory (
  store_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity_in_store INT NOT NULL,
  avg_daily_sales DECIMAL(6,2) NOT NULL,
  PRIMARY KEY (store_id, product_id),
  FOREIGN KEY (store_id) REFERENCES stores(store_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO stores (name, city) VALUES
  ('Downtown Market', 'Toronto'),
  ('Plateau Grocer', 'Montreal'),
  ('Midtown Fresh', 'New York');

INSERT INTO categories (name) VALUES
  ('Cereal'),
  ('Shampoo'),
  ('Snacks'),
  ('Beverages'),
  ('Cleaning Supplies');

INSERT INTO products (name, category_id) VALUES
  ('Honey Oat Cereal', 1),
  ('Corn Flakes', 1),
  ('Herbal Shampoo', 2),
  ('Anti-Dandruff Shampoo', 2),
  ('Salted Chips', 3),
  ('Granola Bars', 3),
  ('Orange Juice', 4),
  ('Sparkling Water', 4),
  ('Dish Soap', 5),
  ('Laundry Detergent', 5);

INSERT INTO inventory (store_id, product_id, quantity_in_store, avg_daily_sales) VALUES
  (1, 1, 12, 6.0),
  (1, 2, 80, 5.0),
  (1, 3, 9, 3.0),
  (1, 4, 45, 2.0),
  (1, 5, 40, 10.0),
  (1, 6, 6, 4.0),
  (1, 7, 55, 7.0),
  (1, 8, 20, 8.0),
  (1, 9, 30, 3.0),
  (1, 10, 14, 5.0),
  (2, 1, 50, 4.0),
  (2, 2, 7, 3.5),
  (2, 3, 30, 2.0),
  (2, 4, 25, 1.5),
  (2, 5, 8, 9.0),
  (2, 6, 60, 3.0),
  (2, 7, 10, 6.0),
  (2, 8, 70, 5.0),
  (2, 9, 18, 4.0),
  (2, 10, 35, 2.5),
  (3, 1, 28, 7.0),
  (3, 2, 33, 4.0),
  (3, 3, 5, 3.0),
  (3, 4, 40, 2.0),
  (3, 5, 90, 12.0),
  (3, 6, 15, 6.0),
  (3, 7, 9, 8.0),
  (3, 8, 100, 9.0),
  (3, 9, 22, 3.5),
  (3, 10, 4, 3.0);
  
  -- Lists products with fewer than 3 days of supply left, which is quantity in store divided by average daily sales.
SELECT s.name AS store, p.name AS product, i.quantity_in_store,
       ROUND(i.quantity_in_store / i.avg_daily_sales, 1) AS days_until_empty
FROM inventory i
JOIN stores s ON s.store_id = i.store_id
JOIN products p ON p.product_id = i.product_id
WHERE i.quantity_in_store / i.avg_daily_sales < 3
ORDER BY days_until_empty;