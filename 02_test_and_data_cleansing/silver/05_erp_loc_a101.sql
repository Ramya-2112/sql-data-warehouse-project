-- data cleansing 
/*=================================*/
--  *** erp_loc_a101 ***

select * from bronze.erp_loc_a101
/*========================================================*/
-- Step 1: foreign key check
/*========================================================*/
select
	replace(cid,'-','')cid,
	cntry
from bronze.erp_loc_a101
where replace(cid,'-','') not in
(select cst_key from silver.crm_cust_info)

/*========================================================*/
-- Step 2: Data standardization and consistency
/*========================================================*/
select distinct cntry from bronze.erp_loc_a101 order by cntry
-- we have abbreviations and full forms for same country and null values as well 
-- use trim and case when

select distinct
	case when trim(cntry) in ('US','USA') then 'United States'
		 when trim(cntry) = 'DE' then 'Germany'
		 when trim(cntry) = '' or cntry is null then 'n/a'
		 else trim(cntry)
	end	cntry
from bronze.erp_loc_a101 
order by cntry
