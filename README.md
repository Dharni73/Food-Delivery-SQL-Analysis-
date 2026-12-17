# Food-Delivery-SQL-Analysis-
## Project overview

Analysis of a food delivery database (customers, restaurants, items, orders, payments)
using Oracle SQL, to understand revenue, item performance, customer behaviour and order trends.

Note: The dataset is synthetic (randomly generated for practice), not real Zomato data.

## Tools
Oracle Database XE, Oracle SQL Developer, Excel (data import)

## Database schema
<img width="2273" height="1735" alt="zomato_er_diagram" src="https://github.com/user-attachments/assets/7503290e-8ff4-4b8b-bd55-5d3c3bfab7b0" />

Zomato dataset – summary	
	
Total customers	500
Total restaurants	10
Total menu items	30
Total orders	5,000
Cancelled orders	404
Cancellation rate	8.1%
Total order lines	10,035
Revenue (Paid)	28,62,815
<img width="453" height="246" alt="image" src="https://github.com/user-attachments/assets/6035c3c2-8193-4fc6-b0b3-4b9c5e5a524f" />

## Key analysis performed

**Revenue**: total revenue, and revenue by item, category and payment method (paid orders only)
**Customer analysis**: orders per customer, and identifying the highest-value customers
**Item performance**: quantity ordered by category and by item, and the top 5 selling items
**Payment insights**: number of orders by payment status and payment method
**Operational metrics**: cancelled orders, monthly order trends and month-over-month growth
**Restaurant performance**: top-earning restaurant in each city

**SQL concepts used**: multi-table JOINs, aggregate functions (COUNT, SUM), GROUP BY, ORDER BY,
CTEs (WITH), window functions (RANK, LAG), subqueries.

## Key findings
1. **UPI is the most used payment method**, contributing **35.1%** (₹1,005,840) of the
   ₹2,862,815 paid revenue, followed by GPay (20.1%). Together, digital payments
   (UPI, GPay, cards) account for about 85% of revenue, while cash is only 14.8%.
2. **Non-Vegetarian is the top revenue category** with ₹1,195,032 (41.7%), followed by
   Vegetarian (37.5%). Vegan is third with 12.1%.
3. **Pepperoni Pizza is the best-selling item** with 796 units, followed by Filter Coffee (751),
   Mirchi Ka Salan (730), Pasta Alfredo (726) and Chocolate Cake (725). The top 5 are
   very close, so no single item dominates.
4. **High volume does not always mean high revenue.** Filter Coffee is the 2nd most ordered item,
   but the Beverage category earns only ₹26,400 (0.9% of revenue) because of its low price (₹40).
5. **Monthly orders are stable**, ranging from 188 (Feb 2023) to 246 (Jul and Nov 2023). Month-over-month
   growth swings between **-17.07%** and **+25.53%**, with no clear long-term upward or downward trend.

## Recommendations
- Promote UPI and GPay offers, since they drive most of the revenue.
- Bundle low-priced items such as Filter Coffee with high-priced mains to raise order value.
- Investigate the months with sharp drops (Aug 2023, Jan 2024) for operational causes.
  
## How to run
1. Run `01_create_tables.sql`
2. Import `data/zomato_dataset.xlsx` sheet by sheet (order: categories, restaurants,
   customers, items, orders, order_items, payments)
3. Run queries from `Zomato.sql`
