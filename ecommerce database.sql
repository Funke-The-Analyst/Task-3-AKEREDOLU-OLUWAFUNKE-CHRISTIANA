-- ============================================================
-- DECODELABS PROJECT 3 — SQL DATA ANALYSIS
-- Dataset: E-Commerce Orders (1,200 records)
-- Table: orders
-- Analyst: Funke Akeredolu
-- ============================================================
create database Ecommercedbsystems;
use Ecommercedbsystems;

CREATE TABLE orders (
    OrderID VARCHAR(15) PRIMARY KEY,
    OrderDate DATE,
    CustomerID VARCHAR(10),
    Product VARCHAR(20),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    ShippingAddress VARCHAR(50),
    PaymentMethod VARCHAR(20),
    OrderStatus VARCHAR(20),
    TrackingNumber VARCHAR(20),
    ItemsInCart INT,
    ReferralSource VARCHAR(20),
    TotalPrice DECIMAL(10,2),
    CleanedCouponCode VARCHAR(20)
    );
    select * from orders;
    
    --  what it total revenue, total order, and average order value of the complete sales
    select
    sum(totalprice) as total_revenue,
    count(orderid) as total_orders,
    avg(totalprice) as average_order_value
    from orders;
    
    -- Q1: What does the first 10 orders in the dataset look like?
-- Purpose: Preview the data to confirm import and understand structure    
    
    select  * from orders
    limit 10;
    
    -- Q2: Which columns contain information about how a customer placed and paid for their order?
-- Purpose: Isolate payment and channel-related fields only
    SELECT 
    OrderID,
    CustomerID,
    PaymentMethod,
    ReferralSource,
    CleanedCouponCode,
    OrderStatus
FROM orders
LIMIT 10;

-- Q3: Which orders were cancelled, and how many are there?
-- Purpose: Identify loss/churn risk orders    
    select
    orderID, 
    customerID,
    orderdate,
    product,
    orderstatus,
    totalprice
    from orders
    where orderstatus='cancelled'
    order by totalprice desc;
    
    -- Q4: Which orders had a TotalPrice above 1000 — who are the high-value customers?
-- Purpose: Segment premium customers for targeted retention
select
orderid,
customerid,
product,
orderstatus,
paymentmethod,
totalprice
from orders
where totalprice >1000
order by totalprice desc;

-- Q5: Which orders came through Instagram referrals only?
-- Purpose: Measure Instagram channel performance
select
orderid,
customerid,
product,
orderstatus,
totalprice,
referralsource
from orders
where referralsource= 'instagram'
order by totalprice desc;

-- Q6: Which orders used no coupon at all?
-- Purpose: Understand full-price buyers (no discount applied)
select
orderid,
customerid,
product,
orderstatus,
totalprice,
cleanedcouponcode
from orders
where cleanedcouponcode= 'no coupon'
order by totalprice desc;

-- Q7: What are the top 10 highest-value orders ever placed?
-- Purpose: Identify biggest individual transactions.
SELECT 
    OrderID,
    CustomerID,
    Product,
    Quantity,
    UnitPrice,
    TotalPrice,
    PaymentMethod
FROM orders
ORDER BY TotalPrice DESC
LIMIT 10;

-- Q8: What are the 10 most recent orders by date?
-- Purpose: See the latest activity on the platform
SELECT 
    OrderID,
    OrderDate,
    CustomerID,
    Product,
    TotalPrice,
    OrderStatus
FROM orders
ORDER BY OrderDate DESC
LIMIT 10;

-- Q9: Which orders had the most items in cart, ranked highest to lowest?
-- Purpose: Identify bulk buyers / high-engagement customers
SELECT 
    OrderID,
    CustomerID,
    Product,
    ItemsInCart,
    TotalPrice,
    OrderStatus
FROM orders
ORDER BY ItemsInCart DESC
LIMIT 10;

-- Q10: How many orders were placed per product category?
-- Purpose: Understand product demand volume
 select
 product,
 count( orderid) as total_order
 from orders
 group by product
 order by total_order desc;
 
 -- Q11: What is the total revenue generated per product?
-- Purpose: Identify top revenue-generating products
select product,
sum(totalprice) as Revenue
from orders
group by product
order by revenue desc;

SELECT 
    Product,
    SUM(TotalPrice) AS TotalRevenue,
    COUNT(*) AS TotalOrders
FROM orders
GROUP BY Product
ORDER BY TotalRevenue DESC;

-- Q12: What is the average order value per payment method?
-- Purpose: Understand which payment channel attracts higher spenders
 SELECT 
    PaymentMethod,
    AVG(TotalPrice) AS AvgOrderValue,
    COUNT(*) AS TotalOrders
FROM orders
GROUP BY PaymentMethod
ORDER BY AvgOrderValue DESC;
 
 -- Q13: Which referral source brings in the most orders?
-- Purpose: Evaluate marketing channel effectiveness
 SELECT
 referralsource,
 count(*) as totalorders
 from orders
 group by referralsource
 order by totalorders desc;
 
 SELECT
 referralsource,
 count(*) as totalorders,
 sum(totalprice) as totalrevenue
 from orders
 group by referralsource
 order by totalorders desc;
 
 -- Q14: What is the total revenue and order count per order status?
-- Purpose: Understand how much revenue is lost to cancellations/returns
SELECT
orderstatus,
count(*) as totalorders,
sum(totalprice) as totalrevenue,
AVG(TotalPrice) AS AvgOrderValue
from orders
group by orderstatus
order by totalorders desc;

select * FROM ORDERS;
 
 -- Q15: Which coupon code generates the highest total revenue?
-- Purpose: Measure coupon effectiveness on sales
SELECT
CleanedCouponCode,
sum(totalprice) as totalrevenue,
AVG(TotalPrice) AS AvgOrderValue
from orders
group by CleanedCouponCode
order by totalrevenue desc;

-- Q16: What is the monthly revenue trend across 2023–2025?
-- Purpose: Spot seasonal peaks and growth patterns over time
 
SELECT 
    YEAR(OrderDate) AS Year,
    MONTH(OrderDate) AS MonthNum,
    DATE_FORMAT(OrderDate, '%b %Y') AS Month,
    COUNT(*) AS TotalOrders,
    SUM(TotalPrice) AS TotalRevenue
FROM orders
GROUP BY YEAR(OrderDate), MONTH(OrderDate), DATE_FORMAT(OrderDate, '%b %Y')
ORDER BY YEAR(OrderDate), MONTH(OrderDate);

-- Q17: Which payment method has the highest average cart size?
-- Purpose: Link payment behaviour to browsing/buying depth
SELECT 
    PaymentMethod,
    AVG(ItemsInCart) AS AvgItemsInCart,
    COUNT(*) AS TotalOrders
FROM orders
GROUP BY PaymentMethod
ORDER BY AvgItemsInCart DESC;
use ecommercedbsystems;

-- Q18: Which product has the highest cancellation rate?
-- Purpose: Flag fulfilment or quality issues per product
 
SELECT 
    Product,
    COUNT(*) AS TotalOrders,
    SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) AS CancelledOrders,
    ROUND(
        SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS CancellationRate_Pct
FROM orders
GROUP BY Product
ORDER BY CancellationRate_Pct DESC;
 
-- Q19: Do orders with coupons have a higher average TotalPrice than those without?
-- Purpose: Measure whether discounts attract higher or lower spenders
 
SELECT 
    CASE 
        WHEN CleanedCouponCode = 'NO COUPON' THEN 'No Coupon'
        ELSE 'Used Coupon'
    END AS CouponUsage,
    COUNT(*) AS TotalOrders,
    AVG(TotalPrice) AS AvgOrderValue,
    SUM(TotalPrice) AS TotalRevenue
FROM orders
GROUP BY CouponUsage
ORDER BY AvgOrderValue DESC;
 