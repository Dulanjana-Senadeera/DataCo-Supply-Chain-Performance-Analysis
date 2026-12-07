USE ecommercesales;

-- Business question 01: What are the top revenue generated product categories ? --
-- Objective: We have to find out the product categories having the highest total sales and their contribution to the company's total revanue as a percentage -
SELECT  `category name` , round(sum(sales),2) as sales_revenue, round(100*sum(sales)/(select sum(sales) FROM datacosupplychainfinal),1) as revenue_as_a_percentage
from datacosupplychainfinal
group by `category name`
order by sales_revenue desc ;

-- ============================= --

-- Business Question 02: What are the sub categories performing the most profit and which're the problem items? --
-- Objective: Find out which categories make the highest profit and which leads for the money loss. --
select  `category name` , round(sum(sales),2) as sales_revenue,round(sum(`benefit per order`),2) as total_benefit,
round(sum(`benefit per order`) / sum(sales) * 100,2) as profitability_percentage
from datacosupplychainfinal
group by `category name`
order by total_benefit desc;

-- ============================= --

-- Bussiness Question 03: Identify the  performance of shipping and the late delivery risks across the regions --
-- Objective: To improve the reliabity of the supply chain, we have to find out the delivery performance across the regions -- 
with shipping_regions as(
select `Order Region`  ,count(`order id`) as total_order_count,
sum(case
when`Delivery Status` = 'Late delivery' then 1 else 0 
end) as `late_order_count`
from datacosupplychainfinal
group by `order region`)

select `order region` , `total_order_count`,`late_order_count`,
round((`late_order_count`/`total_order_count`)* 100,1) as late_delivery_rate 
from shipping_regions
order by late_delivery_rate desc;

-- ============================= --

-- Business Question 04: What are the categories & products having the overall lowest margin of profit? --
-- Objective: We have to identify all the products having the lowest profit margins, to minimize the risk of the bussiness--
SELECT `Category Name`, `Product Name`, round(sum(`Sales per customer`),2) as sales_revenue,
round(sum(`Benefit per order`),2) as total_benefit
from datacosupplychainfinal
group by `Product Name`,`Category Name`
order by total_benefit asc
limit 10;


