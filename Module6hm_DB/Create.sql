CREATE DATABASE SportsStore;
USE SportsStore;

CREATE TABLE customers (
    id INT PRIMARY KEY NOT NULL IDENTITY(1,1),
    full_name VARCHAR(100) UNIQUE CHECK (full_name <> '') NOT NULL,
    email VARCHAR(100) CHECK (email <> ''),
    phone VARCHAR(20) ,
    gender VARCHAR(10),
    discount DECIMAL(5,2) DEFAULT 0
);

CREATE TABLE employees (
    id INT PRIMARY KEY NOT NULL IDENTITY(1,1),
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50),
    hire_date DATE,
    gender VARCHAR(10),
    salary DECIMAL(10,2)
);

CREATE TABLE products (
    id INT PRIMARY KEY NOT NULL IDENTITY(1,1),
    name VARCHAR(200) NOT NULL,
    category VARCHAR(50),
    quantity INT DEFAULT 0,
    cost_price DECIMAL(10,2),
    selling_price DECIMAL(10,2),
    manufacturer VARCHAR(100)
);

CREATE TABLE sales (
    id INT PRIMARY KEY NOT NULL IDENTITY(1,1),
    product_id INT,
    employee_id INT,
    customer_id INT,
    quantity INT,
    price DECIMAL(10,2),
    sale_date DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (product_id) REFERENCES products(id),
    FOREIGN KEY (employee_id) REFERENCES employees(id),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);
CREATE TABLE employee_archive (
    id INT,
    full_name VARCHAR(100),
    position VARCHAR(50),
    hire_date DATE,
    termination_date DATE DEFAULT GETDATE(),
    gender VARCHAR(10),
    salary DECIMAL(10,2)
);