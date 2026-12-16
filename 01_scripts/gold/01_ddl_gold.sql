/*
===============================================================================
DDL Script: Create Gold Views
===============================================================================
Script Purpose:
    This script creates views for the Gold layer in the data warehouse. 
    The Gold layer represents the final dimension and fact tables (Star Schema)

    Each view performs transformations and combines data from the Silver layer 
    to produce a clean, enriched, and business-ready dataset.

Usage:
    - These views can be queried directly for analytics and reporting.
===============================================================================*/

-- =============================================================================
-- Create Dimension: gold.dim_customers
-- =============================================================================
IF OBJECT_ID('gold.dim_customers', 'V') IS NOT NULL
    DROP VIEW gold.dim_customers;
create view gold.dim_customers as
select 
	row_number()over(order by cst_id) as customer_key,-- surrogate key
	ci.cst_id as customer_id,
	ci.cst_key as customer_number,
	ci.cst_firstname as firstname,
	ci.cst_lastname as lastname,
	la.CNTRY as country,
	ca.BDATE as birthdate,
	ci.cst_marital_status as marital_status,
	case when ci.cst_gndr !='Unknown' then ci.cst_gndr -- crm is primary source
	else coalesce(ca.gen,'n/a')
	end as gender,
	ci.cst_create_date as create_date
from silver.crm_cust_info as ci
left join silver.erp_cust_az12 as ca
on ci.cst_key= ca.cid
left join silver.erp_loc_a101 as la
on ci.cst_key=la.cid


-- =============================================================================
-- Create Dimension: gold.dim_products
-- =============================================================================
IF OBJECT_ID('gold.dim_products', 'V') IS NOT NULL
    DROP VIEW gold.dim_products;

create view gold.dim_products as
select
row_number()over(order by prd_start_dt,prd_id) as product_key,
	inf.prd_id as product_id,	
	inf.prd_key as product_number,
	inf.prd_line as product_line,
	inf.prd_nm as product_name,
	ca.MAINTENANCE as maintenance,
	inf.prd_cost as product_cost,	
	inf.prd_start_dt as product_start_date,
	inf.cat_id as category_id,
	ca.cat as category,
	ca.SUBCAT as sub_category	
from silver.crm_prd_info as inf
left join silver.erp_px_cat_g1v2 as ca
on inf.cat_id=ca.id
where prd_end_dt is null

-- =============================================================================
-- Create Fact Table: gold.fact_sales
-- =============================================================================
IF OBJECT_ID('gold.fact_sales', 'V') IS NOT NULL
    DROP VIEW gold.fact_sales;

create view gold.fact_sales as
select 
	sd.sls_ord_num as order_number, 
	pd.product_key,
	cu.customer_key,
	sd.sls_order_dt as order_date,
	sd.sls_ship_dt as shipment_date,
	sd.sls_due_dt as due_date,
	sd.sls_price as price,
	sd.sls_quantity as quantity,
	sd.sls_sales as sales	
from silver.crm_sales_details as sd
left join gold.dim_customers as cu
on sd.sls_cust_id=cu.customer_id
left join gold.dim_products as pd
on sd.sls_prd_key= pd.product_number
