CREATE DATABASE IF NOT EXISTS canteen_mvp;
USE canteen_mvp;

-- Users (not used yet but reserved)
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100) UNIQUE,
  password VARCHAR(255),
  role ENUM('student', 'staff') DEFAULT 'student'
);

-- Items
CREATE TABLE IF NOT EXISTS items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  prep_time_sec INT DEFAULT 120,
  stock INT DEFAULT 0,
  category VARCHAR(50)
);

-- Slots
CREATE TABLE IF NOT EXISTS slots (
  id INT AUTO_INCREMENT PRIMARY KEY,
  slot_time DATETIME NOT NULL,
  capacity INT NOT NULL DEFAULT 12,
  booked INT NOT NULL DEFAULT 0,
  UNIQUE KEY uniq_slot_time (slot_time)
);

-- Orders
CREATE TABLE IF NOT EXISTS orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  customer_name VARCHAR(100),
  slot_time DATETIME NOT NULL,
  status ENUM('pending','preparing','ready','completed','cancelled') DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Order items
CREATE TABLE IF NOT EXISTS order_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  item_id INT NOT NULL,
  qty INT NOT NULL,
  price_at_order DECIMAL(10,2) NOT NULL,
  FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE CASCADE,
  FOREIGN KEY(item_id) REFERENCES items(id) ON DELETE RESTRICT
);

-- Seed sample items
INSERT INTO items (name, price, prep_time_sec, stock, category) VALUES
('Veg Puff', 15.00, 60, 50, 'Express'),
('Samosa', 12.00, 60, 60, 'Express'),
('Masala Dosa', 45.00, 240, 30, 'Standard'),
('Idli (2 pcs)', 25.00, 120, 40, 'Express'),
('Paneer Roll', 65.00, 300, 25, 'Standard')
ON DUPLICATE KEY UPDATE stock = VALUES(stock);
