/*===================================================================================================================================*/
-- Data cleansing
/*====================================================================================================================================*/

-- *** crm_cust info ***

/*========================================================*/
-- Step 1: check for nulls or duplicates in primary key 
/*========================================================*/
-- Expected result: none
-- Quality check : A primary key must be unique and notnull

select 
	cst_id,
	count(*)
from bronze.crm_cust_info
group by cst_id
having count(*)>1 or cst_id is null;

-- we have 6 duplicates 
/*================*/
-- Solution
/*================*/
-- Windows function row_number()

select * from(
	select
		*,
		ROW_NUMBER()over(partition by cst_id order by cst_create_date desc)as flag_last
	from bronze.crm_cust_info
	where cst_id is not null)t
where flag_last =1

/*========================================================*/
-- Step 2: check for unwanted spaces 
/*========================================================*/
-- EXPECTATIONS: no result

-- checking firstname
select 
	cst_firstname
from bronze.crm_cust_info
where cst_firstname!= trim(cst_firstname)
-- *** 15 values need to be cleaned

-- checking lastname
select 
	cst_lastname
from bronze.crm_cust_info
where cst_lastname!= trim(cst_lastname)
-- *** 17 values need to be cleaned

/*================*/
-- Solution
/*================*/
-- trim() function
select 
	cst_id,
	cst_key,
	trim(cst_firstname),
	trim(cst_lastname),
	cst_marital_status,
	cst_gndr,
	cst_create_date,
	flag_last
from(select
		*,
		ROW_NUMBER()over(partition by cst_id order by cst_create_date desc)as flag_last
	from bronze.crm_cust_info
	where cst_id is not null)t
where flag_last =1

-- checking gender
select 
	cst_gndr
from bronze.crm_cust_info
where cst_gndr!= trim(cst_gndr)
-- *** clean column 

-- checking marital status
select 
	cst_marital_status
from bronze.crm_cust_info
where cst_marital_status!= trim(cst_marital_status)
-- *** clean column

/*========================================================*/
-- Step 3: Data standardization and consistency
/*========================================================*/
-- we have M/F/Null for gender & M/S/Null for marital status let's change it to easily readable values
-- using case when,trim,upper
select 
	cst_id,
	cst_key,
	trim(cst_firstname),
	trim(cst_lastname),
	case when trim(upper(cst_gndr)) ='M' then 'Married'
	     when trim(upper(cst_gndr)) ='S' then 'Single'
		 else 'No Data'
	end cst_marital_status,
	case when trim(upper(cst_gndr)) ='F' then 'Female'
	     when trim(upper(cst_gndr)) ='M' then 'Male'
		 else 'Unknown'
	end cst_gndr,
	cst_create_date,
	flag_last
from(select
		*,
		ROW_NUMBER()over(partition by cst_id order by cst_create_date desc)as flag_last
	from bronze.crm_cust_info
	where cst_id is not null)t
where flag_last =1
