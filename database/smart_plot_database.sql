CREATE DATABASE smart_plot_portal;
USE smart_plot_portal;
CREATE TABLE users (
user_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100),
email VARCHAR(100) UNIQUE,
password VARCHAR(255),
role VARCHAR(20),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE plots (
plot_id INT AUTO_INCREMENT PRIMARY KEY,
location VARCHAR(100),
size VARCHAR(50),
price DECIMAL(10,2),
status VARCHAR(20)
);

CREATE TABLE investments (
investment_id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT,
plot_id INT,
amount DECIMAL(10,2),
investment_date DATE,
FOREIGN KEY (user_id) REFERENCES users(user_id),
FOREIGN KEY (plot_id) REFERENCES plots(plot_id)
);

CREATE TABLE payments (
payment_id INT AUTO_INCREMENT PRIMARY KEY,
investment_id INT,
payment_method VARCHAR(50),
payment_status VARCHAR(50),
FOREIGN KEY (investment_id) REFERENCES investments(investment_id)
);

INSERT INTO users (name,email,password,role)
VALUES ('Swaroop','swaroop@gmail.com','12345','investor');

SELECT * FROM users;


CREATE TABLE plots (
plot_id INT AUTO_INCREMENT PRIMARY KEY,
location VARCHAR(100),
size VARCHAR(50),
price DECIMAL(10,2),
status VARCHAR(20)
);

CREATE TABLE investments (
investment_id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT,
plot_id INT,
amount DECIMAL(10,2),
investment_date DATE,
FOREIGN KEY (user_id) REFERENCES users(user_id),
FOREIGN KEY (plot_id) REFERENCES plots(plot_id)
);

CREATE TABLE payments (
payment_id INT AUTO_INCREMENT PRIMARY KEY,
investment_id INT,
payment_method VARCHAR(50),
payment_status VARCHAR(50),
FOREIGN KEY (investment_id) REFERENCES investments(investment_id)
);

DESCRIBE users;
DESCRIBE plots;
DESCRIBE investments;
DESCRIBE payments;

INSERT INTO plots (location,size,price,status)
VALUES ('Mysore','1200 sqft',500000,'Available');

SELECT * FROM plots;