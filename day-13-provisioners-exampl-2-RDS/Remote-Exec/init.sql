CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  price DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  product_id INT,
  quantity INT
);

INSERT INTO users (name, email) VALUES ('Uday', 'uday@example.com');
INSERT INTO products (name, price) VALUES ('Laptop', 50000.00);
INSERT INTO orders (user_id, product_id, quantity) VALUES (1, 1, 2);
