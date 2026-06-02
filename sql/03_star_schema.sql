CREATE TABLE dim_product (

    product_key INT AUTO_INCREMENT PRIMARY KEY,

    product_name VARCHAR(100),

    category VARCHAR(100)
);

CREATE TABLE dim_customer (

    customer_key INT AUTO_INCREMENT PRIMARY KEY,

    customer_id VARCHAR(50),

    region VARCHAR(50)
);

CREATE TABLE fact_sales (

    sales_key INT AUTO_INCREMENT PRIMARY KEY,

    customer_key INT,

    product_key INT,

    amount DECIMAL(10,2),

    FOREIGN KEY(customer_key)
    REFERENCES dim_customer(customer_key),

    FOREIGN KEY(product_key)
    REFERENCES dim_product(product_key)
);