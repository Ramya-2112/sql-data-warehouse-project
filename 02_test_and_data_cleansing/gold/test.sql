
/*
===============================================================================
Quality Checks
===============================================================================
Script Purpose:
    This script performs quality checks to validate the integrity, consistency, 
    and accuracy of the Gold Layer. These checks ensure:
    - Uniqueness of surrogate keys in dimension tables.
    - Referential integrity between fact and dimension tables.
    - Validation of relationships in the data model for analytical purposes.

Usage Notes:
    - Investigate and resolve any discrepancies found during the checks.
===============================================================================
*/

/*=========================================================================
step 1: joining all information regarding customer from both crm and erp tables
=======================================================================*/
-- check if any duplicates were introduced by the join logic

select cst_id,count(*) from
	(select 
		ci.cst_id,
		ci.cst_key,
		ci.cst_firstname,
		ci.cst_lastname,
		ci.cst_marital_status,
		ci.cst_gndr,
		ci.cst_create_date,
		ca.BDATE,
		ca.gen,
		la.CNTRY
	from silver.crm_cust_info as ci
	left join silver.erp_cust_az12 as ca
	on ci.cst_key= ca.cid
	left join silver.erp_loc_a101 as la
	on ci.cst_key=la.cid) t
group by cst_id 
having count(*)>1


/*=========================================================================
Step 2: Data integration 
===========================================================================*/
-- we have 2 different gender infos
-- ask source department which table resoure is primary and deal accordingly
select distinct 
	ci.cst_gndr,
	ca.gen,
	case when ci.cst_gndr !='Unknown' then ci.cst_gndr
	else coalesce(ca.gen,'n/a')
	end as New_gender_info
from silver.crm_cust_info as ci
left join silver.erp_cust_az12 as ca
on ci.cst_key= ca.cid
left join silver.erp_loc_a101 as la
on ci.cst_key=la.cid
order by 1,2

/*=========================================================================
Step 3: final check on dimension
===========================================================================*/
 select * from gold.dim_customers;

 select distinct gender from gold.dim_customers

 -- ====================================================================
-- Checking 'gold.dim_customers'
-- ====================================================================
-- Check for Uniqueness of Customer Key in gold.dim_customers
-- Expectation: No results 
SELECT 
    customer_key,
    COUNT(*) AS duplicate_count
FROM gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1;

----------------------------------------------------------------------------------------------------------------------------------------

-- ====================================================================
-- Checking 'gold.product_key'
-- ====================================================================
-- Check for Uniqueness of Product Key in gold.dim_products
-- Expectation: No results 
SELECT 
    product_key,
    COUNT(*) AS duplicate_count
FROM gold.dim_products
GROUP BY product_key
HAVING COUNT(*) > 1;

-- ====================================================================
-- Checking 'gold.fact_sales'
-- ====================================================================
-- Check the data model connectivity between fact and dimensions
SELECT * 
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
ON c.customer_key = f.customer_key
LEFT JOIN gold.dim_products p
ON p.product_key = f.product_key
WHERE p.product_key IS NULL OR c.customer_key IS NULL  



