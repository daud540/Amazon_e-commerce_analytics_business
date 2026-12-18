CREATE TABLE category(
   category_id INT PRIMARY KEY,
   category Varchar(20)
);


CREATE TABLE customers(
   customer_id INT PRIMARY KEY,
   first_name VARCHAR(20),
   last_name VARCHAR(20),
   state VARCHAR(20)
);



CREATE TABLE sellers(
     seller_id INT PRIMARY KEY,
	 seller_name VARCHAR(20),
	 origin VARCHAR(20)
);





CREATE TABLE products(
     product_id INT PRIMARY KEY,
	 product_name VARCHAR(50),
	 price float,
	 cogs float,
	 category_id INT,
	 constraint product_fk_catgory FOREIGN key(category_id) REFERENCES category(category_id)

);









CREATE TABLE orders(
     order_id INT PRIMARY KEY,
	 order_date date,
	 customer_id int,
	 seller_id int,
	 order_status varchar(20),
	 constraint order_fk_customers FOREIGN key(customer_id) REFERENCES customers(customer_id),
	 constraint order_fk_sellers FOREIGN key(seller_id) REFERENCES sellers(seller_id)

);






CREATE TABLE order_item(
    order_item_id INT PRIMARY KEY,
	order_id  INT,
	product_id INT,
	quantity INT,
	price_per_unit FLOAT,
	constraint order_item_fk_order FOREIGN key (order_id) REFERENCES orders(order_id),
	constraint order_item_fk_product FOREIGN key (product_id) REFERENCES products(product_id)

);



CREATE TABLE payments(
    payment_id INT PRIMARY KEY,
	order_id INT,
	payment_date DATE,
	payment_status VARCHAR(20),
	constraint payment_fk_order FOREIGN key (order_id) REFERENCES orders(order_id)

);







CREATE TABLE shippings(
     shipping_id INT PRIMARY KEY,
	 order_id int,
	 shipping_date DATE,
	 return_date DATE,
	 shipping_providers VARCHAR(20),
	 delivery_status VARCHAR(20),
	 constraint shipping_fk_order FOREIGN key (order_id) REFERENCES orders(order_id)
 
);




CREATE TABLE inventory(
     inventory_id INT PRIMARY KEY ,
	 product_id int,
	 stock int,
	 warehouse_id int,
	 last_stock_date date,
	 constraint inventory_fk_products FOREIGN key (product_id) REFERENCES products(product_id)

);



SELECT * FROM shippings;
SELECT * FROM category;
SELECT * FROM inventory;
SELECT * FROM order_item;
SELECT * FROM orders;
SELECT * FROM payments;
SELECT * FROM products;
SELECT * FROM sellers;
SELECT * FROM customers;

--End of Schmas




























