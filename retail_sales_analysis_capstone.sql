CREATE DATABASE retail_sales_db;
USE retail_sales_db;
CREATE TABLE brands(brand_id INT PRIMARY KEY, brand_name VARCHAR(100) NOT NULL);
CREATE TABLE category(category_id INT PRIMARY KEY,category_name VARCHAR(100) NOT NULL);
CREATE TABLE customers(customer_id INT PRIMARY KEY,first_name VARCHAR(100) NOT NULL,last_name VARCHAR(100) NOT NULL,
phone VARCHAR(30),email VARCHAR(150),street VARCHAR(200),city VARCHAR(100),state VARCHAR(50),zip_code VARCHAR(20));
CREATE TABLE stores (store_id INT PRIMARY KEY,store_name VARCHAR(150) NOT NULL,phone VARCHAR(30),email VARCHAR(150),
street VARCHAR(200),city VARCHAR(100),state VARCHAR(50),zip_code VARCHAR(20));
CREATE TABLE products(product_id INT PRIMARY KEY,product_name VARCHAR(200) NOT NULL,brand_id INT,category_id INT,
model_year INT,list_price DECIMAL(10, 2),FOREIGN KEY (brand_id) REFERENCES brands(brand_id),
FOREIGN KEY (category_id) REFERENCES category(category_id));
CREATE TABLE staffs(staff_id INT PRIMARY KEY,first_name VARCHAR(100) NOT NULL,last_name VARCHAR(100) NOT NULL,email VARCHAR(150),
phone VARCHAR(30),active TINYINT,store_id INT,manager_id INT,FOREIGN KEY (store_id) REFERENCES stores(store_id),
FOREIGN KEY (manager_id) REFERENCES staffs(staff_id));
CREATE TABLE orders(order_id INT PRIMARY KEY,customer_id INT,order_status TINYINT,order_date DATE,required_date DATE,
shipped_date DATE,store_id INT,staff_id INT,FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
FOREIGN KEY (store_id) REFERENCES stores(store_id),FOREIGN KEY (staff_id) REFERENCES staffs(staff_id));
CREATE TABLE order_items(order_id INT,item_id INT,product_id INT,quantity INT,list_price DECIMAL(10, 2),discount DECIMAL(4, 2),
PRIMARY KEY (order_id, item_id),FOREIGN KEY (order_id) REFERENCES orders(order_id),FOREIGN KEY (product_id) REFERENCES products(product_id));
CREATE TABLE stocks(store_id INT,product_id INT,quantity INT,PRIMARY KEY (store_id, product_id),
FOREIGN KEY (store_id) REFERENCES stores(store_id),FOREIGN KEY (product_id) REFERENCES products(product_id));
SHOW TABLES;
SET FOREIGN_KEY_CHECKS = 0
USE retail_sales_db;
SET FOREIGN_KEY_CHECKS = 0;
USE retail_sales_db;

ALTER TABLE order_items
ADD COLUMN total_price DECIMAL(10, 2),
ADD COLUMN product VARCHAR(255),
ADD COLUMN category VARCHAR(100);
