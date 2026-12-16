-- data cleansing 
/*=================================*/
--  *** crm_sales_details ***

select * from bronze.crm_sales_details

/*========================================================*/
-- Step 1: check for unwanted spaces 
/*========================================================*/
-- EXPECTATIONS: no result
-- checking ord_num
select 
	sls_ord_num
from bronze.crm_sales_details
where sls_ord_num != trim(sls_ord_num)
-- *** clean data

/*========================================================*/
-- Step 2: check for nulls or duplicates in primary key 
/*========================================================*/
-- we need prd_key and cst_id for joining 
-- cross check using subquery

-- checking prd_key
select *
from bronze.crm_sales_details
where sls_prd_key not in (select prd_key from silver.crm_prd_info)
-- clean data

-- checking cust_id

select *
from bronze.crm_sales_details
where sls_cust_id not in (select cst_id from silver.crm_cust_info)
-- clean data

/*========================================================*/
-- Step 3: check for invalid date orders
/*========================================================*/
-- end date must not be earlier than the start date
-- negative numbers or zeros cant be cast to a date

-- checking orderdate
select 
*
-- nullif(sls_order_dt,0)sls_order_dt -- replacing zero with nulls
from bronze.crm_sales_details
where sls_order_dt <=0
or len(sls_order_dt)<8 -- checking the length of the integers 
or sls_order_dt > 20501231
or sls_order_dt < 19001231

-- checking shipping date
select 
*
--nullif(sls_order_dt,0)sls_order_dt -- replacing zero with nulls
from bronze.crm_sales_details
where sls_ship_dt <=0
or len(sls_ship_dt)<8 -- checking the length of the integers 
or sls_ship_dt > 20501231
or sls_ship_dt < 19001231

-- checking due date
select 
*
--nullif(sls_order_dt,0)sls_order_dt -- replacing zero with nulls
from bronze.crm_sales_details
where sls_due_dt <=0
or len(sls_due_dt)<8 -- checking the length of the integers 
or sls_due_dt > 20501231
or sls_due_dt < 19001231

/*=====================*/
-- solution

select 
	case when sls_order_dt <=0 or len(sls_order_dt)!=8 then Null
	else cast( cast(sls_order_dt as varchar) as date) 
	end sls_order_dt
from bronze.crm_sales_details

-- as per logic the order date should be less than shipping and due date right we might check that as well
select * from 
bronze.crm_sales_details
where sls_order_dt>sls_due_dt or sls_order_dt>sls_ship_dt
-- clean data
/*========================================================*/
-- Step 4: Check the sales, Quantity,price rules
/*========================================================*/
-- Business rule: sales= Qty*price

/* Rules:
   1. if sales is negative,zero or null derieve it using qty and price
   2. if price is negative and zero derieve it using sales and quantity
   3. if price is negative convert it into positive*/

select
	sls_sales,
	sls_quantity,
	sls_price
from bronze.crm_sales_details
where sls_sales<=0 or sls_sales is null or sls_sales != sls_quantity*abs(sls_price)
or sls_quantity is null or sls_quantity<=0
or sls_price is null or sls_price<=0
-- 35 rows need to be cleaned 
-- use case when
