
/* ===== 1. BUSINESS OVERVIEW ===== */
--Total customers
select count(*) as total_customers
from customers;
--Total Resutrants
select count(restaurant_id) as total_restaurants
from RESTURANTS;
--Total orders
select count(*) as total_orders
from orders;
--Total cancel orders
select count(*) as Cancelled_orders
from orders
where order_status = 'Cancelled';
--Total menu
select count(*) as Total_menu_items from items;

/* ===== 2. REVENUE ANALYSIS (definition: payment_status = 'Paid') ===== */

-- Gross order value (before filtering) vs paid revenue
select sum(price*quantity) as gross_order_value from order_items;

--Total Revenue based on payment status
select sum(amount) as total_revenue from payments
where payment_status ='Paid';

--revenue by item
select i.item_name,sum(oi.price*oi.quantity) as total_revenue
from items i
join order_items oi on i.item_id = oi.item_id
join orders o on o.order_id = oi.ORDER_ID
join payments p on p.order_id = o.order_id
where p.payment_status ='Paid'
group by item_name
order by total_revenue Desc;

-- Revenue by category
select c.category_name, sum(oi.PRICE*oi.QUANTITY) as total_revenue
from CATEGORIES c
join items i on c.category_id = i.CATEGORY_ID
join order_items oi on i.ITEM_ID = oi.ITEM_ID
join payments p on p.order_id = oi.ORDER_ID
where p.payment_status ='Paid'
group by c.category_name
order by total_revenue Desc;

---Revenue by payment_method
select payment_method , sum(amount) as total_revenue
from payments
where PAYMENT_STATUS ='Paid'
group by PAYMENT_METHOD
order by total_revenue Desc;

/* ===== 3. ITEM PERFORMANCE ===== */

--count of orders by category and items
select c.category_name,i.item_name, sum(oi.quantity) as total_quantity_order
from CATEGORIES c
join items i on c.CATEGORY_ID = i.CATEGORY_ID
join order_items oi on i.item_id = oi.ITEM_ID
group by c.CATEGORY_NAME,i.ITEM_NAME
order by total_quantity_order Desc;

--Top 5 selling items using CTE.
With items_sold as(
select i.item_name,sum(oi.quantity) as total_items_sold
from ORDER_ITEMS oi
join items i on oi.item_id = i.ITEM_ID
group by i.ITEM_NAME
order by total_items_sold DESC)

select * from items_sold
where ROWNUM <=5;

/* ===== 4. CUSTOMER ANALYSIS ===== */
---customer with most orders
select c.user_id,c.first_name ||' '||c.last_name as customer_name,count(o.order_id) as total_orders
from customers c
join orders o on c.user_id = o.user_id
group by c.user_id,c.first_name,c.last_name
order by total_orders Desc;

/* ===== 5. PAYMENTS AND CANCELLATIONS ===== */
---total orders based on payment status
select p.payment_status , count(o.order_id) as total_orders
from payments p
join ORDERS o on p.ORDER_ID =o.order_id
group by p.PAYMENT_STATUS
order by total_orders Desc;

/* ===== 6. TIME TRENDS ===== */
---Monthly orders
SELECT TO_CHAR(TO_DATE(order_date,'MM-DD-YYYY'),'YYYY-MM') AS month,
       COUNT(*) AS orders
FROM orders
GROUP BY TO_CHAR(TO_DATE(order_date,'MM-DD-YYYY'),'YYYY-MM')
ORDER BY month;


/* ===== 7. ADVANCED ANALYSIS ===== */
---Top restaurant per city based on revenue(window function)
With top_resturant as(
select r.city,r.restaurant_name,sum(p.amount) as total_revenue,
Rank() over(partition by r.city order by sum(p.amount)Desc) as Rnk
from payments p 
join ORDERS o on p.order_id = o.order_id
join RESTURANTS r on r.restaurant_id = o.restaurant_id
where p.payment_status ='Paid'
group by r.city, r.restaurant_name
)
select* from top_resturant
where Rnk = 1;

--- Month-over-month growth

WITH CTE as(
select TO_CHAR(TO_DATE(order_date,'MM-DD-YYYY'),'YYYY-MM') AS Month,
count(*)as total_orders
from orders 
group by TO_CHAR(TO_DATE(order_date,'MM-DD-YYYY'),'YYYY-MM')

)
select Month, total_orders , lag (total_orders) over(order by Month) as Previous_month_order,
round(100*(total_orders-lag (total_orders) over(order by Month))/lag (total_orders) over(order by Month),2) as Month_growth_percent
from CTE
order by Month;

