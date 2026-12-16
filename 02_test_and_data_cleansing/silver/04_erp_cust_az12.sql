-- data cleansing 
/*=================================*/
--  *** erp_cust_az12 ***

select * from bronze.erp_cust_az12

/*========================================================*/
-- Step 1: check for foreign key length and remove unwanted 
/*========================================================*/
-- remove the nas using substring
select * from bronze.erp_cust_az12
where cid like '%AW00011000%'
-- Quality check

select 
	case when cid like 'NAS%' then substring(cid,4,len(cid))
	else cid
	end cid,
	bdate,
	gen
from bronze.erp_cust_az12
where case when cid like 'NAS%' then substring(cid,4,len(cid))
	else cid
	end  not in (select distinct cst_key from silver.crm_cust_info)
-- clean data

/*========================================================*/
-- Step 2:Identify out of range dates  
/*========================================================*/
-- birthday cannot be in future
-- birthday cannot be a 150 years old it will become outdated data
select distinct
	bdate
from bronze.erp_cust_az12
where bdate < '1924-12-31' or bdate > GETDATE()
-- 33 data needs to be cleaned use case when

/*========================================================*/
-- Step 3:Data standardization and consistency 
/*========================================================*/
select distinct  gen from bronze.erp_cust_az12

-- we have M,male,F,female, null, empty
-- use case when
