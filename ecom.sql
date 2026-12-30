create database if not exists ecommerce_analytics;
use ecommerce_analytics;
SET GLOBAL local_infile = 1;

# Create Star Schema Table
create table if not exists customers(
customer_id varchar(20) primary key,
signup_date Date,
city varchar(30),
customer_tier varchar(20),
acquisition_channel varchar(50)
);

create table if not exists products(
product_id varchar(20) primary key,
product_name varchar(50),
category varchar(30),
unit_cost decimal(10,2),
selling_price decimal(10,2)
);

CREATE TABLE IF NOT EXISTS orders (
    order_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    product_id VARCHAR(20),
    order_date DATE,
    quantity INT,
    discount_pct INT,
    order_value_inr DECIMAL(10,2),
    is_returned TINYINT,
    return_reason VARCHAR(50),
    order_month VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
-- 2. Load Clean CSV Files
LOAD DATA LOCAL INFILE 'G:/Top_Mentor Notes/Project/E-Commerce Customer Retention, RFM Segmentation & Revenue Leak Analysis/clean_customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'G:/Top_Mentor Notes/Project/E-Commerce Customer Retention, RFM Segmentation & Revenue Leak Analysis/clean_products.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'G:/Top_Mentor Notes/Project/E-Commerce Customer Retention, RFM Segmentation & Revenue Leak Analysis/clean_orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select 'customers' as table_name, count(*) as total_records from customers Union All 
select 'products', count(*) from products Union All select 'orders',count(*) from orders
;


## City Wise Net Revenue and Return Rate
select c.city, count(distinct o.order_id) as total_orders,
sum(case when o.is_returned=0 then o.order_value_inr else 0 End) as net_revenue_inr,
Round(Avg(o.is_returned)*100,1)as return_rate_pct
from customers c join orders o on c.customer_id=o.customer_id group by c.city 
order by net_revenue_inr desc;
