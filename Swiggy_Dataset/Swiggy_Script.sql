-- Swiggy Food Delivery Management System – SQL Practice Workbook
-- ________________________________________
-- PART A – Beginner SQL (Questions 1–40)
-- Basic SQL Statements
-- 1.	Display all customer details.

select *
from customers;
 
-- 2.	Display Customer ID, Customer Name, and City. 

select customerID,concat(FirstName,LastName) as Customer_Name,City
from customers;

select customerID,FirstName,LastName,City
from customers;

-- 3.	Display customers from Chennai. 

select customerID,concat(FirstName,LastName) as Customer_Name,City
from customers
where city = "Chennai";

-- 4.	Display customers from Coimbatore. 

select customerID,concat(FirstName,LastName) as Customer_Name,City
from customers
where city in ("Coimbatore");

-- 5.	Display the list of unique customer cities. 

select distinct City
from customers;

-- 6.	Display customers in alphabetical order. 

select concat(FirstName,LastName) as Customer_Name
from customers
order by Customer_Name ;

-- 7.	Display customers in reverse alphabetical order. 

select concat(FirstName,LastName) as Customer_Name
from customers
order by Customer_Name desc;

-- 8.	Display the first 10 customer records. 

select concat(FirstName,LastName) as Customer_Name
from customers
order by Customer_Name 
limit 10;

select concat(FirstName,LastName) as Customer_Name
from customers 
limit 10;

-- 9.	Display the first five restaurants. 

select RestaurantName
from restaurants
limit 5;

-- 10.	Display restaurants located in Bengaluru. 

select RestaurantName,City
from restaurants
where City in ("Bengaluru");

-- Filtering Records
-- 11.	Display all menu items.

select ItemName
from menuitems;

select ItemName
from menuitems
order by ItemName;
 
-- 12.	Display only vegetarian menu items. 

select ItemName,Isveg
from menuitems
where Isveg = 1;

select ItemName,Isveg
from menuitems
where Isveg = True ;

-- 13.	Display only non-vegetarian menu items. 

select ItemName,Isveg
from menuitems
where Isveg = 0;

-- 14.	Display menu items costing more than ₹300. 

select ItemName,Price
from menuitems
where Price > 300;

-- 15.	Display menu items costing less than ₹200. 

select ItemName,Price
from menuitems
where Price < 200;

-- 16.	Display menu items priced between ₹200 and ₹400. 

select ItemName,Price
from menuitems
where Price Between 200 and  400;

-- 17.	Display the ten most expensive menu items. 

select ItemName,Price
from menuitems
order by Price desc
limit 10;

-- 18.	Display the ten least expensive menu items.

select ItemName,Price
from menuitems
order by Price 
limit 10;
 
-- 19.	Display customers whose names begin with the letter 'A'. 

select concat(FirstName,LastName) as Customer_Name
from customers
where FirstName like("A%");

-- 20.	Display customers whose names end with "Kumar". 

select concat(FirstName,LastName) as Customer_Name
from customers
where LastName like("%kumar");

-- Pattern Matching & Conditions
-- 21.	Display menu items containing the word "Chicken". 

select ItemName
from menuitems
where ItemName like "%Chicken%";

-- 22.	Display customers from Chennai, Coimbatore, and Madurai. 

select concat(FirstName,LastName) as Customer_Name,City
from customers
where City in ("Chennai","Coimbatore","Madurai");

-- 23.	Display customers who are not from Chennai. 

select concat(FirstName,LastName) as Customer_Name,City
from customers
where City not in ("Chennai");

-- 24.	Display deliveries where the delivery rating is not available. 

select *
from delivery
where deliveryrating is Null;

-- 25.	Display deliveries that have received ratings. 

select *
from delivery
where deliveryrating is not Null;

-- Orders, Payments & Reviews
-- 26.	Display all orders. 

select *
from orders;

-- 27.	Display delivered orders. 

select *
from orders
where OrderStatus = "Delivered";

-- 28.	Display cancelled orders. 

select *
from orders
where OrderStatus = "Cancelled";

-- 29.	Display pending orders. 

select *
from orders
where OrderStatus not in ("Delivered","Cancelled");

-- 30.	Display completed payments. 

select *
from payments
where paymentstatus in ("success");

-- 31.	Display failed payments.

select *
from payments
where paymentstatus in ("Failed");
 
-- 32.	Display refunded payments.


 
-- 33.	Display the ten highest payment amounts. 

select amount
from payments
order by amount desc
limit 10;

-- 34.	Display the ten lowest payment amounts.

select amount
from payments
order by amount 
limit 10;
 
-- 35.	Display all five-star reviews. 

select *
from reviews
where DeliveryRating = 5;

select *
from reviews
where FoodRating = 5;

select *
from reviews
where DeliveryRating = 5 or FoodRating = 5;

-- 36.	Display reviews with ratings less than three. 

select *
from reviews
where DeliveryRating < 3;

select *
from reviews
where FoodRating < 3 ;

select *
from reviews
where DeliveryRating < 3 or FoodRating < 3;

-- 37.	Display customer names using the alias "Customer". 

select concat(FirstName,LastName) as Customer
from customers;

-- 38.	Display menu item names using the alias "Food Item". 

select ItemName as Food_Item
from menuitems;

-- 39.	Display menu prices after adding a 5% service charge. 

select ItemName,Price,( Price + (( Price*5 ) / 100 ) ) as price_with_service_charge
from menuitems;

-- 40.	Display the latest ten registered customers. 

select concat(FirstName,LastName) as Customer,RegistrationDate
from customers
order by RegistrationDate desc
limit 10;

-- PART B – Aggregate Functions (Questions 41–60)
-- 41.	Display the total number of registered customers. 

select count(RegistrationDate) as total_registered_customer
from customers;

-- 42.	Display the total number of restaurants.

select count(RestaurantName) as Total_Restaurants
from Restaurants;
 
-- 43.	Display the total number of customer orders. 

select count(orderID) as total_num_of_orders
from Orders;

-- 44.	Display the total number of completed payments. 

select count(PaymentStatus)
from Payments
where PaymentStatus = "success";

-- 45.	Display the total revenue generated through completed payments. 

select sum(amount)
from Payments
where PaymentStatus = "success";

-- 46.	Display the average order amount. 

select avg(TotalAmount) as average_order_amount
from Orders;

-- 47.	Display the highest order amount. 

select max(TotalAmount) as highest_order_amount
from Orders;

-- 48.	Display the lowest order amount. 

select min(TotalAmount) as lowest_order_amount
from Orders;

-- 49.	Display the average customer review rating.

select avg(FoodRating),avg(DeliveryRating)
from reviews;

select round(avg(FoodRating)),round(avg(DeliveryRating))
from reviews;

-- 50.	Display the average review rating rounded to two decimal places. 

select round(avg(FoodRating),2),round(avg(DeliveryRating),2)
from reviews;

-- 51.	Display the number of customers in each city. 

select City,Count(CustomerID) as num_of_customer
from Customers
group by City;

-- 52.	Display the number of restaurants in each city. 

select City,Count(RestaurantID) as num_of_restaurant
from Restaurants
group by City;

-- 53.	Display the total revenue generated by each payment method. 

select PaymentMethod,sum(amount)
from Payments
group  by PaymentMethod;

-- select PaymentMethod,sum(amount)
-- from Payments
-- group  by PaymentMethod
-- having paymentstatus = "success";

-- 54.	Display the number of transactions for each payment method. 

select PaymentMethod,count(PaymentMethod)
from Payments
group  by PaymentMethod;

-- 55.	Display the number of reviews for each rating. 

select FoodRating,count(FoodRating)
from Reviews
group by FoodRating;

select DeliveryRating,count(DeliveryRating)
from Reviews
group by DeliveryRating;

-- 56.	Display the number of menu items in each food category. 

select CategoryID,count(ItemName) as item_count
from  menuitems
group by CategoryID;

-- 57.	Display cities having more than five registered customers.

select City,Count(City) as customer_count
from customers
group by City
having customer_count > 5;
 
-- 58.	Display payment methods generating revenue greater than ₹20,000. 

select PaymentMethod,sum(amount)
from payments
group by paymentmethod
having sum(amount) > 20000;

-- 59.	Display the average menu price for each food category. 

select CategoryID,avg(Price) as avg_Price_of_each_category
from menuitems
group by CategoryID;

-- 60.	Display payment-method-wise transaction count, total revenue, average payment, highest payment, and lowest payment. 

select 
	PaymentMethod,
	count(Paymentmethod) as transaction_count,
	sum(amount) as total_revenue,
    avg(amount) as avg_payment,
    max(amount) as high_payment,
    min(amount) as low_payment
from payments
group by paymentMethod;

-- PART C – JOIN Queries (Questions 61–90)
-- 61.	Display customer name, order ID, order date, and total amount. 

select 
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
from orders as o
inner join customers as c
	on o.CustomerID = c.CustomerID; 

-- 62.	Display order ID, restaurant name, order date, and order amount. 

select 
	o.OrderID,
	r.RestaurantName,
    o.OrderDate,
    o.TotalAmount
from orders as o
inner join Restaurants as r
	on o.restaurantID = r.restaurantID;

-- 63.	Display menu item name, category name, and price. 

select 
	mi.ItemName,
	mi.Price,
    cat.categoryName
from menuitems as mi
inner join menucategories as cat
	on mi.categoryID = cat.categoryID;

-- 64.	Display order ID, payment amount, payment method, and payment status. 

select 
	o.orderID,
    p.PaymentMethod,
    p.Amount,
    p.PaymentStatus
from payments as p
inner join orders as o
	on p.orderID = o.orderID;

-- 65.	Display order ID, delivery partner name, and delivery status. 

select
	o.orderID,
    dp.PartnerName,
	d.DeliveryStatus
from delivery as d
inner join orders as o
	on o.orderID = d.orderID
inner join deliverypartners as dp
	on dp.partnerID = d.partnerID;
    
select
	d.orderID,
    dp.PartnerName,
	d.DeliveryStatus
from delivery as d
inner join deliverypartners as dp
	on dp.partnerID = d.partnerID;

-- 66.	Display customer name, review rating, and review comment. 

select 
	concat(c.FirstName,c.LastName) as customer_name,
    re.FoodRating,
    re.DeliveryRating,
    re.reviewcomment
from reviews as re
inner join customers as c
	on re.customerID = c.customerID;

-- 67.	Display restaurant name, review rating, and review comment. 

select 
	r.RestaurantName,
    re.FoodRating,
    re.DeliveryRating,
    re.reviewcomment
from reviews as re
inner join restaurants as r
	on re.restaurantID = r.restaurantID;

-- 68.	Display restaurant name, menu item, and menu price. 

select 
	r.RestaurantName,
    mi.ItemName,
    mi.price
from menuitems as mi
inner join Restaurants as r
	on mi.restaurantID = r.restaurantID;

-- 69.	Display all customers along with their orders, including customers who have not placed any orders. 

select
	c.*,
    o.orderID
from customers as c
left join orders as o
	on c.customerID = o.customerID;

-- 70.	Display all restaurants along with their menu items. 

select 
	r.RestaurantName,
    mi.ItemName
from menuitems as mi
inner join Restaurants as r
	on mi.restaurantID = r.restaurantID;
    
-- 71.	Display all orders with their payment details, including unpaid orders. 

select 
	o.*,
    p.*
from orders as o
left join payments as p
	on p.orderID = o.orderID;

-- 72.	Display all orders with delivery information, including undelivered orders. 

select 
	o.*,
    d.*
from orders as o
left join delivery as d
	on d.orderID = o.orderID;

-- 73.	Display all restaurants along with their customer reviews. 

select 
	r.restaurantname,
    re.reviewcomment
from restaurants as r
left join reviews as re
	on re.restaurantID = r.restaurantID ;

-- 74.	Display all menu categories along with their menu items. 

select
	mc.CategoryName,
    mi.ItemName
from menucategories as mc
inner join menuitems as mi
	on mi.categoryID = mc.categoryID;

-- 75.	Display all payment records with their corresponding orders. 

select *
from payments as p
left join orders as o
	on p.orderID = o.orderID;

-- 76.	Display all reviews with restaurant details. 

select 
	r.*,
    re.reviewcomment
from restaurants as r
right join reviews as re
	on re.restaurantID = r.restaurantID ;

-- 77.	Display all delivery records with delivery partner details. 

select 
	d.orderID,
    dp.partnername,
	d.DeliveryStatus
from delivery as d
left join deliverypartners as dp
	on d.partnerID = dp.partnerID;

select *
from delivery as d
left join deliverypartners as dp
	on d.partnerID = dp.partnerID;

-- 78.	Display customer name, restaurant name, order amount, and payment status. 

select 
	concat(c.FirstName,c.LastName) as customername,
    r.restaurantname,
    o.Totalamount,
    p.paymentstatus
from customers as c
inner join orders as o
	on o.customerId = c.customerId
inner join restaurants as r
	on r.restaurantID = o.restaurantId
inner join payments as p
	on p.orderId = o.orderId;

-- 79.	Display customer name, restaurant name, delivery partner name, and delivery status. 

select 
	concat(c.FirstName,c.LastName) as customername,
    r.restaurantname,
    dp.partnername,
    d.deliverystatus
from customers as c
inner join orders as o
	on o.customerId = c.customerId
inner join restaurants as r
	on r.restaurantID = o.restaurantId
inner join delivery as d
	on d.orderId = o.orderId
inner join deliverypartners as dp
	on dp.partnerId = d.partnerID;

-- 80.	Display customer name, restaurant name, payment amount, payment method, and review rating. 

select 
	concat(c.FirstName,c.LastName) as customername,
    r.restaurantname,
    p.Amount,
    p.Paymentmethod,
    re.Foodrating,
    re.Deliveryrating
from customers as c
inner join orders as o
	on o.customerId = c.customerId
inner join restaurants as r
	on r.restaurantID = o.restaurantId
inner join payments as p
	on p.orderId = o.orderId
inner join reviews as re
	on re.orderId = o.orderId;

-- 81.	Display each customer's total number of orders. 

select 
	concat(c.FirstName,c.LastName) as customername,
    count(o.customerID) as no_of_orders
from customers as c
inner join orders as o
	on c.customerId = o.customerId
group by c.customerID;

-- 82.	Display each restaurant's total number of orders received.

select 
	r.restaurantname,
    count(o.restaurantID) as no_of_orders
from restaurants as r
inner join orders as o
	on r.restaurantId = o.restaurantId
group by r.restaurantID;   
 
-- 83.	Display the total revenue generated by each restaurant. 

select 
	r.restaurantname,
    sum(o.TotalAmount) as total_revnue
from restaurants as r
inner join orders as o
	on r.restaurantId = o.restaurantId
group by r.restaurantID; 

-- 84.	Display the average customer rating for each restaurant. 

select
	r.restaurantname,
    avg(re.Foodrating),
    avg(re.deliveryrating)
from reviews as re
inner join restaurants as r
	on r.restaurantID = re.restaurantID
group by r.restaurantID;

-- 85.	Display the total number of deliveries handled by each delivery partner. 

select 
	dp.partnername,
    count(d.partnerID) as no_of_delivery
from deliverypartners as dp
inner join delivery as d
	on d.partnerID = dp.partnerID
group by d.partnerID;

-- 86.	Display the total payment collected through each payment method. 

select paymentmethod,sum(amount) as total_payment
from payments
group by paymentmethod;

-- 87.	Display customers along with the restaurants they reviewed. 

select 
	concat(c.Firstname,c.lastname) as customer_name,
    r.restaurantname,
    re.reviewcomment
from customers as c
inner join reviews as re
	on re.customerID = c.customerID
inner join restaurants as r
	on r.restaurantID = re.restaurantID;

-- 88.	Display restaurant name, city, and average menu price. 

select 
	r.restaurantname,
    r.city,
    avg(mi.price) as avg_price
from restaurants as r
inner join menuitems as mi
	on r.restaurantID = mi.restaurantID
group by r.restaurantID;

-- 89.	Display each food category with the number of menu items. 

select 
	mc.categoryName,
    count(mi.itemname) as no_of_menu_items
from menucategories as mc
inner join menuitems as mi
	on mc.categoryID = mi.categoryID
group by mi.categoryID;

-- 90.	Prepare a consolidated order report containing customer, restaurant, payment, and delivery details. 

select 
	o.orderID,
    concat(c.firstname,c.lastname) as customer_name,
    r.restaurantname,
    p.amount,
    p.paymentstatus,
    d.deliverystatus
from orders as o
inner join customers as c
	on c.customerID = o.customerID
inner join restaurants as r
	on r.restaurantID = o.restaurantID
inner join payments as p
	on p.orderID = o.orderID
inner join delivery as d
	on d.orderID = o.orderID;
    
-- PART D – Date Functions (Questions 91–120)
-- 91.	Display the current system date.

select sysdate() as current__date;
 
-- 92.	Display the current system time. 

select current_time() as current__time;

-- 93.	Display the current date and time.

select current_date() as current__date,
	current_time() as current__time;
 
-- 94.	Display the system timestamp.

select current_timestamp() as Time__stamp;
 
-- 95.	Display today's date using the CURRENT_DATE() function. 

select current_date() as current__date; 

-- 96.	Display the current timestamp using CURRENT_TIMESTAMP(). 

select current_timestamp() as current__timestamp;

-- 97.	Display the order year for every order. 

select
	orderID,
	year(orderdate) as order_year
from orders;

-- 98.	Display the order month for every order. 

select
	orderID,
	month(orderdate) as order_month
from orders;

-- 99.	Display the month name for every order. 

select
	orderID,
	monthname(orderdate) as order_month
from orders;

-- 100.	Display the day of the month for every order. 

select
	orderID,
	day(orderdate) as order_date
from orders;

-- 101.	Display the weekday name for every order. 

select
	orderID,
	dayname(orderdate) as order_day_name
from orders;

-- 102.	Display the weekday number for every order. 

select
	orderID,
	weekday(orderdate) as order_week_day
from orders;

-- 103.	Display the week number for every order. 

select
	orderID,
	week(orderdate) as order_week_no
from orders;

-- 104.	Display the quarter for every order. 

select
	orderID,
	quarter(orderdate) as order_with_quater
from orders;

-- 105.	Display the day number within the year for every order. 

select
	orderID,
	dayofyear(orderdate) as order_day_OF_Year
from orders;

-- 106.	Calculate the number of days between the order date and delivery date. 

select datediff(orderdate,estimateddelivery)
from orders;

-- 107.	Calculate the delivery duration in minutes. 

select timediff(estimateddelivery,orderdate)
from orders;

-- 108.	Display the expected delivery date by adding two days to the order date. 

select
	orderID,
    orderdate,
	date_add(orderdate,interval 2 day) as expected_date,
    date_add(estimateddelivery,interval 2 day) as expeted_delivery_date
from orders;

-- 109.	Display a reminder date three days before the order date. 

select
	orderID,
    orderdate,
	date_sub(orderdate,interval 3 day) as remainder_date
from orders;

-- 110.	Add seven days to each order date. 

select
	orderID,
    orderdate,
	date_add(orderdate,interval 7 day) as after_adding_7_days
from orders;

-- 111.	Subtract five days from each order date. 

select
	orderID,
    orderdate,
	date_sub(orderdate,interval 5 day) as after_sub_of_5days
from orders;

-- 112.	Display all orders placed during the last thirty days. 

select *
from orders
order by orderdate desc
limit 69;

select *
from orders
where orderdate between
(date_sub((select max(orderdate) from orders),interval 29 day))
and
(select max(orderdate) from orders);					

-- 113.	Display the order date in DD-MM-YYYY format. 

select date_format(orderdate, '%d-%m-%Y') as dates
from orders; 

-- 114.	Display the order month and year in "Month YYYY" format.

select date_format(orderdate, '%m-%Y') as dates
from orders; 
 
-- 115.	Display monthly revenue generated from completed payments. 

select 
	monthname(paymentdate) as month__name,
	sum(amount) as revenue
from payments
where paymentstatus = "success"
group by month__name;
	

-- 116.	Display the daily order count. 

select date(orderdate) as dates ,count(orderdate) as no_of_orders
from orders
group by dates;

-- 117.	Display the total number of orders placed each month. 

select monthname(orderdate) as months ,count(orderdate) as no_of_orders
from orders
group by months;

-- 118.	Display the total number of orders placed on each weekday. 

select weekday(orderdate) as week_day ,count(orderdate) as no_of_orders
from orders
group by week_day;

-- 119.	Display the average delivery time in minutes. 

select avg(timediff(estimateddelivery,orderdate)) as avg_delivery_time
from orders;

-- 120.	Prepare a monthly business summary showing total orders, revenue, and average order value. 

select 
		monthname(orderdate) as months ,
		count(orderdate) as no_of_orders,
        sum(Totalamount) as revenue,
        avg(Totalamount) as avg_order_value
from orders
-- where paymentstatus = "success"
group by months;

-- PART E – Advanced SQL (Questions 121–150)
-- 121.	Display all customers with a row number based on their total spending. 

select 
	row_number() over( order by(sum(o.totalamount)) desc) as row_rank,
	c.customerID,
    concat(c.firstname,c.lastname) as customer_name,
    sum(o.totalamount) as total_spending
from orders as o
inner join customers as c
	on c.customerID = o.customerID
group by o.customerID;

-- 122.	Rank restaurants according to total revenue. 

select 
	rank() over( order by(sum(o.totalamount)) desc) as row_rank,
	r.restaurantID,
    r.restaurantname,
    sum(o.totalamount) as revenue
from orders as o
inner join restaurants as r
	on r.restaurantID = o.restaurantID
group by o.restaurantID;

-- 123.	Assign a dense rank to customers based on lifetime spending. 

select 
	dense_rank() over( order by(sum(o.totalamount)) desc) as row_rank,
	c.customerID,
    concat(c.firstname,c.lastname) as customer_name,
    sum(o.totalamount) as life_time_spending
from orders as o
inner join customers as c
	on c.customerID = o.customerID
group by o.customerID;

-- 124.	Divide customers into four spending groups using NTILE(). 

select 
	ntile(4) over( order by(sum(o.totalamount)) desc) as row_rank,
	c.customerID,
    concat(c.firstname,c.lastname) as customer_name,
    sum(o.totalamount) as total_spending
from orders as o
inner join customers as c
	on c.customerID = o.customerID
group by o.customerID;
	
-- 125.	Display each payment along with the previous payment amount.

select
    c.firstname,
    p.paymentID,
    p.amount as current_payment,
    LAG(p.amount) over (
        partition by c.customerID
        order by p.paymentID
    ) as previous_payment      
from customers c
inner join orders o
    on c.customerID = o.customerID
join payments p
    on p.orderID = o.orderID;
 
-- 126.	Display each payment along with the next payment amount. 

select
    c.firstname,
    p.paymentID,
    p.amount as current_payment,
    LEAD(p.amount) over (
        partition by c.customerID
        order by p.paymentdate
    ) as Next_payment
from customers as  c
inner join orders as o
    on c.customerID = o.customerID
inner join payments as p
    on p.orderID = o.orderID;

-- 127.	Calculate the running total of completed payments. 

select
    paymentID,
    amount,
    sum(amount) over (
        order by paymentdate
    ) as running_total_payments
from payments
where paymentstatus = "Success";

-- 128.	Calculate the moving average of payment amounts. 

select
    p1.paymentid,
    p1.amount,
    (
        select avg(p2.amount)
        from payments as p2
        where p2.paymentid 
        between (p1.paymentid - 2) and (p1.paymentid)
    ) as moving_average
from payments as p1;

-- 129.	Using a Common Table Expression (CTE), display restaurants with revenue greater than ₹20,000. 

with restaurant_table as(
select 
	r.restaurantname,
    sum(o.totalamount) as revenue
from orders as o
inner join restaurants as r
	on r.restaurantID = o.restaurantID
group by r.restaurantname)
select * from restaurant_table
where revenue > 20000;

-- 130.	Using a Common Table Expression (CTE), display customer-wise total spending. 

with customer_table as (
select
	concat(c.firstname,c.lastname) as customer_name,
    sum(o.Totalamount) as total_spending
from orders as o
inner join customers as c
	on c.customerID = o.customerID
group by customer_name)
select *
from customer_table
order by customer_name;    	

-- 131.	Display customers whose total spending is greater than the average customer spending. 

with customer_table as(
select
	concat(c.firstname,c.lastname) as customer_name,
    sum(o.Totalamount) as total_spending
from orders as o
inner join customers as c
	on c.customerID = o.customerID
group by customer_name)
select *
from customer_table
where total_spending >  (select avg(total_spending) from customer_table); 

-- 132.	Display orders whose value is greater than the average order value of the same restaurant. 

with restaurant_new as(
select 
	restaurantID,
    sum(totalamount) as revenue
from orders 
group by restaurantID
)
select 
	r.RestaurantID,
    r.restaurantname,
    rn.revenue
from restaurants as r
inner join restaurant_new as rn
	on rn.restaurantID = r.restaurantID
where rn.revenue > (select avg(revenue) from restaurant_new);

-- 133.	Categorize orders as Low, Medium, or High value using the CASE statement. 

select orderID,
	case 
		when Totalamount < 300 then 'Low'
        when Totalamount between 300 and 900 then 'Medium'
        when Totalamount > 900 then 'High'
	end as category
from orders;

-- 134.	Display the total number of completed, pending, failed, and refunded payments using conditional aggregation. 

select paymentstatus,
	case 
		when paymentstatus ="Success" then count(paymentstatus)
        when paymentstatus ="pending" then count(paymentstatus)  
        when paymentstatus ="failed" then count(paymentstatus)  
	end as paymentstatus_count
from payments
group by paymentstatus;

-- 135.	Display customers who have placed at least one order. 

 select 
	c.customerID,
	concat(c.firstname,c.lastname) as custoemrname,
    count(o.customerID) as order_count
from orders as o
inner join customers as c
	on c.customerID = o.customerID
group by o.customerID;

-- 136.	Display customers who have never placed any order. 

 select 
	c.customerID,
	concat(c.firstname,c.lastname) as customername,
    count(o.customerID) as order_count
from orders as o
inner join customers as c
	on c.customerID = o.customerID
group by o.customerID
having order_count = 0;

-- 137.	Display the top five restaurants based on revenue. 

select r.restaurantname,sum(o.totalamount) as revenue
from orders as o
inner join restaurants as r
	on r.restaurantID = o.restaurantID
group by r.restaurantname
order by revenue desc
limit 5;

-- 138.	Display the top ten customers based on lifetime spending. 

select
	concat(c.firstname,c.lastname) as customer_name,
    sum(o.Totalamount) as total_spending
from orders as o
inner join customers as c
	on c.customerID = o.customerID
group by customer_name
order by total_spending desc
limit 10;    

-- 139.	Display restaurants having an average customer rating greater than 4.5.

select 
	r.restaurantID as ID,
	r.restaurantname,
    avg(rr.foodrating) as avg_food_rating
from restaurants as r
inner join reviews as rr
	on r.restaurantID = rr.restaurantID
group by ID
having avg(rr.foodrating) > 4.5;
 
-- 140.	Calculate the Customer Lifetime Value (CLV) for every customer. 

WITH Metrics AS
(
    SELECT 
    CustomerID,
    SUM(TotalAmount) AS cus_spent,
    AVG(TotalAmount) AS spent_avg,
    COUNT(OrderID) AS orders_count,
    DATEDIFF(MAX(OrderDate),MIN(OrderDate)) As days_existing
FROM Orders
GROUP BY CustomerID
),
Cus_cte As
(
    SELECT 
    *,
    ROUND(spent_avg * (orders_count / GREATEST(days_existing, 1)) * 365 ) AS CLV
FROM Metrics
)
SELECT 
    c.CustomerID,
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    cte.*
FROM Customers AS c 
JOIN Cus_cte AS cte 
    ON c.CustomerID = cte.CustomerID
ORDER BY cte.CLV DESC;

-- 141.	Display monthly revenue generated through completed payments.

select 
	monthname(paymentdate) as months,
    sum(amount)
from payments
group by months
having PaymentStatus = "Success";
 
-- 142.	Display the total number of orders placed during each hour of the day. 

select 
	hour(orderdate) as hours,
    count(*) as total
from orders
group by hours
order by hours;

-- 143.	Display the average delivery time for each delivery partner.

with delivery_table as(
select
	dp.partnerId,
    dp.partnername,
    timediff(d.deliverytime,d.assignedtime) as deliverytime
from delivery as d
inner join Deliverypartners as dp
	on dp.partnerID = d.partnerId)
select partnerID,partnername,avg(deliverytime) as avg_time_to_delivery
from delivery_table
group by partnerID;
 
-- 144.	Identify the delivery partner with the lowest average delivery time. 

with delivery_table as(
select
	dp.partnerId,
    dp.partnername,
    timediff(d.deliverytime,d.assignedtime) as deliverytime
from delivery as d
inner join Deliverypartners as dp
	on dp.partnerID = d.partnerId)
select partnerID,partnername,avg(deliverytime) as avg_time_to_delivery
from delivery_table
group by partnerID
order by avg_time_to_delivery
limit 1;

-- 145.	Rank payment methods based on completed transactions. 

with rank_table as(
select 
        paymentmethod,
        paymentstatus,
        count(paymentmethod) as pay_count
from payments
group by paymentmethod,paymentstatus
having paymentstatus = "Success")
select rank() over(order by pay_count desc) as ranks, paymentmethod ,pay_count
from rank_table;

-- 146.	Display each restaurant's revenue along with its percentage contribution to total revenue.

SELECT 
    RestaurantID,
    SUM(TotalAmount) AS total_revenue,
    (
        (SUM(TotalAmount) /
        (SELECT SUM(TotalAmount) 
        FROM Orders))
        * 100)  As contribution_percent
FROM Orders
GROUP BY RestaurantID;

-- verification
WITH cont_perc AS 
(SELECT 
    RestaurantID,
    SUM(TotalAmount) AS total_revenue,
    (
        (SUM(TotalAmount) /
        (SELECT SUM(TotalAmount) 
        FROM Orders))
        * 100)  As contribution_percent
FROM Orders
GROUP BY RestaurantID)

SELECT 
    SUM(contribution_percent)
FROM cont_perc;
 
-- 147.	Display customers who have placed more than five orders. 

select
	concat(c.firstname,c.lastname) as customer_name,
    count(o.customerID) as orders_placed
from orders as o
inner join customers as c
	on c.customerID = o.customerID
group by o.customerID
having orders_placed > 5;
    
-- 148.	Display customers who have ordered from more than one restaurant. 

with customer_restaurant as(
select
	concat(c.firstname,c.lastname) as customer_name,
    r.restaurantname 
from orders as o
inner join customers as c
	on c.customerID = o.customerID
inner join restaurants as r
	on r.restaurantID = o.restaurantID
group by o.customerID,r.restaurantname
order by customer_name)
select 
	customer_name,
    count(customer_name) as order_restaurant_count
from customer_restaurant
group by customer_name
having order_restaurant_count > 1;

-- 149.	Prepare a KPI dashboard showing 
-- total customers, 
-- restaurants, 
-- orders, 
-- completed payments, and 
-- reviews. 

with cus_tab AS
(select
    count(*) AS cus_count
from Customers),
res_tab AS
(select
    count(*) AS res_count
from Restaurants),
order_tab AS
(select
    count(*) AS orders_count
from Orders),
payment_tab AS 
(select
    count(*) AS completed_payments
from Payments
where PaymentStatus = "Success"),
rew_tab AS
(select
    COUNT(*) As review_count
FROM Reviews)
select * from 
cus_tab,res_tab,order_tab,payment_tab,rew_tab;

-- 150.	Prepare an executive business report showing restaurant name, total orders, total revenue, average customer rating, and average delivery time.

select 
	r.restaurantname,
    count(o.orderID) as no_of_order,
    sum(o.totalamount) as revenue,
    avg(r.rating) as avg_rating,
    sec_to_time(avg(time_to_sec(timediff(d.deliverytime,d.assignedtime)))) as average_time
from orders as o
inner join restaurants as r
	on r.restaurantID = o.restaurantID
inner join delivery as d
	on d.orderID = o.orderID
group by o.restaurantID;