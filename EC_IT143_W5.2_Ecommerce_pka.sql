/*****************************************************************************************************************
NAME: Brazilian E-Commerce Public Dataset by Olist
PURPOSE: How to translate My Communities data set questions into SQL statements?...

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     05/23/2022   JJAUSSI       1. Built this script for EC IT440


RUNTIME: 
1s

NOTES: 
This is where find answers to the questions I and other students created about My E-commerce Community data sets...
 
******************************************************************************************************************/

/* Q1: Which product categories generated the highest total payment value across all completed orders? 
	   I would like to see the product category name, total payment value, and number of orders contributing 
	   to the revenue so we can identify our strongest product lines.

Author: Jason De Ocampo */


SELECT TOP 1
       Products.product_category_name,
       SUM(Payments.payment_value) AS total_payment_value,
       COUNT(DISTINCT Orders.order_id) AS number_of_orders
FROM Products
    INNER JOIN Orders
       ON Products.product_id = Orders.product_id
    INNER JOIN Order_Tracking
       ON Orders.order_id = Order_tracking.order_id
    INNER JOIN Payments
       ON Orders.order_id = Payments.order_id
WHERE Order_tracking.order_status = 'delivered'
GROUP BY
       Products.product_category_name
ORDER BY
       total_payment_value DESC;

	

/* Q2: Which customer states experience the longest average delivery times for completed orders? Please include the customer state, 
       average delivery days, and total orders so we can identify regions with potential shipping challenges.
       
   Author: Me */

SELECT
    Customers.customer_state,
    AVG(DATEDIFF(DAY,
        Order_tracking.order_purchase_timestamp,
        Order_tracking.order_delivered_customer_date)) AS average_delivery_days,
    COUNT(*) AS total_orders
FROM Customers
    INNER JOIN Order_Tracking
        ON Customers.customer_id = Order_tracking.customer_id
WHERE Order_tracking.order_status = 'delivered'
GROUP BY Customers.customer_state
ORDER BY average_delivery_days DESC;



/* Q3: Which customers have placed the highest number of orders on the platform? Please provide the customer identifier,
order count, and customer state so we can better understand our most active customer segments.
       
   Author: Me */

SELECT TOP 10
       Customers.customer_id,
       Customers.customer_state,
       COUNT(Order_tracking.order_id) AS order_count
FROM Customers
    INNER JOIN Order_Tracking
     ON Customers.customer_id = Order_tracking.customer_id
GROUP BY
       Customers.customer_id,
       Customers.customer_state
ORDER BY
       order_count DESC;


/* Q4: Which payment methods account for the largest share of sales value across the marketplace? 
       Please report payment type, total payment amount, and number of transactions to help evaluate 
       customer purchasing preferences.
       
   Author: Me */

 
SELECT TOP 1
    payment_type,
    SUM(payment_value) AS total_payment_amount,
    COUNT(order_id) AS number_of_transactions
FROM Payments
GROUP BY payment_type
ORDER BY total_payment_amount DESC;