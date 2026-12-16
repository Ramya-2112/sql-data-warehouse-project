
-- data cleansing 
/*=================================*/
--  *** crm_prd_info ***

select * from bronze.crm_prd_info
/*========================================================*/
-- Step 1: check for nulls or duplicates in primary key 
/*========================================================*/
-- Expected result: none
-- Quality check : A primary key must be unique and notnull

select 
	prd_id,
	count(*)
from bronze.crm_prd_info
group by prd_id
having count(*)>1 or prd_id is null;
-- *** clean data

/*========================================================*/
-- Step 2: Extracting part info for joining purposes
/*========================================================*/
-- extracting category id from prd_key
-- replacing '-' to '_' like erp table
-- using sub string and replace

-- CO-RF-FR-R92B-58  >> CO_RF   first part
select
	prd_key,
	replace(SUBSTRING(prd_key,1,5),'-','_') as cat_id
from bronze.crm_prd_info  -- cross checking data from erp table
where replace(SUBSTRING(prd_key,1,5),'-','_') not in
(select distinct id from bronze.erp_px_cat_g1v2) -- filters unmatched data after transformation

-- CO-RF-FR-R92B-58  >> FR-R92B-58   second part
select
	prd_key,
	SUBSTRING(prd_key,7,len(prd_key))as prd_key
from bronze.crm_prd_info  -- cross checking data from erp table
where SUBSTRING(prd_key,7,len(prd_key)) in
(select distinct sls_prd_key from Bronze.crm_sales_details) -- filters matching data after transformation

/*========================================================*/
-- Step 3: check for unwanted spaces 
/*========================================================*/
-- EXPECTATIONS: no result
-- checking prd_nm
select 
	prd_nm
from bronze.crm_prd_info
where prd_nm!= trim(prd_nm)
-- *** clean data

/*========================================================*/
-- Step 4: check for Nulls and negative numbers
/*========================================================*/
-- EXPECTATIONS: no result
-- checking prd_cost
select 
	prd_cost
from bronze.crm_prd_info
where prd_cost < 0 or prd_cost is null
-- need to clean 2 null values
-- solution is isnull to replace with zero
select 
	isnull(prd_cost,0) prd_cost
from bronze.crm_prd_info


/*========================================================*/
-- Step 5: Data standardization and consistency
/*========================================================*/
-- we have M/R/S/T/NULL replace these abbreviations with case when, trim,uppper
select distinct prd_line
from bronze.crm_prd_info

select
	case when upper(trim(prd_line)) ='M' then 'Mountain'
	     when upper(trim(prd_line)) ='R' then 'Road'
		 when upper(trim(prd_line)) ='S' then 'Others'
		 when upper(trim(prd_line)) ='T' then 'Touring'
	     else 'Not Availabe'
	End prd_line
from bronze.crm_prd_info

/*========================================================*/
-- Step 6: check for invalid date orders
/*========================================================*/
-- end date must not be earlier than the start date
select 
 *
from bronze.crm_prd_info
where prd_end_dt < prd_start_dt

-- choosing 2 prd_key for cleaning data
select 
	prd_key,
	prd_start_dt,
	prd_end_dt,
	lead(prd_start_dt)over(partition by prd_key order by prd_start_dt) -1 as prd_start_dt_test
from bronze.crm_prd_info
where prd_key in ('AC-HE-HL-U509-R', 'AC-HE-HL-U509')


/*========================================================*/
-- Step 7: Update silver ddl for prd_info
/*========================================================*/

-- to add additional column we created in data cleaning
