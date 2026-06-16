
--create database Chocolatesales

--CUSTOMERS TABLE
--create table customers 
--(customers_id int primary key,gender varchar(20),age int,join_date date,loyalty_member varchar(20));

--PRODUCTS TABLE
--create table products
--(product_id int primary key,product_name varchar(100),brand varchar (100),category varchar(50),cocoa_percent decimal(5,2),
--weight_g int);

--STORES TABLE
--create table stores (store_id int primary key, store_name varchar(100),store_type varchar(50),city varchar(50),country varchar (50));

--CALENDER TABLE
--create table calender ([date] date primary key,day_of_week varchar(20),[week] int);

--SALES TABLE
--CREATE TABLE Sales
--(
  --  Order_ID INT PRIMARY KEY,
    --Order_Date DATE,

    --Customer_ID INT,
    --Product_ID INT,
    --Store_ID INT,

    --Quantity INT,

    --Unit_Price DECIMAL(10,2),
    --Revenue DECIMAL(12,2),
    --Cost DECIMAL(12,2),
    --Profit DECIMAL(12,2),
    --Discount DECIMAL(10,2))

    --BASIC SQL QURIES:

    --TOTAL REVENUE
    --select sum(revenue) as total_revenue from sales;

    --TOTAL PROFIT
    --select sum(profit) as total_profit from sales;

    --REVENUE BY STORE
    --select store_id,sum(revenue) as revenue from sales group by store_id order by revenue desc 

    --TOTAL ORDERS
    --select count(order_id) as total_orders from sales;
     
     --TOP 5 PRODUCTS BY REVENUE
     --select product_id, sum(revenue) as revenue from sales group by product_id order by revenue desc;

     --JOINS:

     --PRODUCT NAME with REVENUE
     --select p.product_name, sum(s.revenue) as revenue from sales s inner join products p on s.product_id=p.product_id 
     --group by p.product_name;

     --REVENUE BY BRAND
     --select p.brand, sum(s.revenue) revenue from sales s join products p on s.Product_ID=p.product_id group by p.brand;

     --REVENUE BY GENDER
     --select c.gender, sum(s.revenue) revenue from sales s full join customers c on s.Customer_ID=c.Customer_id group by c.gender;
      

     --PROFIT BY CITY
     --select st.city,sum(s.profit) profit from sales s join stores st on s.store_id=st.store_id group by st.city

     --REVENUE by CATEGORY
     --select p.category,sum(s.revenue) revenue from sales s join products p on s.product_id=p.product_id group by p.category;

     --SUBQURIES:

     --STORE WITH HIGHEST REVENUE
     --select* from stores where store_id not in (select Top 1 store_id from sales group by store_id order by sum(revenue) desc);

     --PRODUCT WITH HIGHEST PROFIT
     --select*from products where product_id in (select Top 10 product_id from sales group by product_id order by sum(profit) desc );

     --CUSTOMERS SPENDING ABOVE AVERAGE
     --select customer_id, sum(revenue) spending from sales group by customer_id having sum(revenue) >
     --(select avg(customerspend) from (select sum(revenue) customerspend from sales group by customer_id)x);

     --WINDOW FUNCTIONS:

     --RANK PRODUCTS BY REVENUE
     --select product_id, sum(revenue) revenue, rank() over (order by sum(revenue) desc) productrank from sales group by product_id;

     --REVENUE DIFFERENCE
     --select order_date,revenue, lag(revenue) over (order by order_date) revenuediff from sales;

     --DENSE RANK STORES
     --select store_id, sum(revenue) revenue, dense_rank() over(order by sum(revenue) desc) storerank from sales group by store_id;

     --CTEs QUERIES:

     --TOP 10 CITIES BY PROFIT
     --with cityprofit as
     --(select st.city,sum(s.profit) profit from sales s join stores st on s.store_id=st.store_id group by st.city)
     --select*from cityprofit order by profit desc;

     --LOYAL CUSTOMER REVENUE
     --with loyalrevenue as 
     --(select c.loyalty_member,sum(s.revenue) revenue from sales s join customers c on s.customer_id=c.customer_id group by c.loyalty_member)
     --select* from loyalrevenue;

     --select * from sales
     --select * from calendar
     --select *from products
     --select * from sales
     --select * from stores