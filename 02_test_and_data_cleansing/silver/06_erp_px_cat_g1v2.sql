-- data cleansing 
/*=================================*/
--  *** erp_px_cat_g1v2 ***

select * from bronze.erp_px_cat_g1v2

/*========================================================*/
-- Step 1: check for unwanted spaces 
/*========================================================*/
-- cat id is clean
select 
	* 
from bronze.erp_px_cat_g1v2
where cat!=trim(cat)

-- checking subcat
select 
	* 
from bronze.erp_px_cat_g1v2
where subcat!=trim(subcat)

-- checking maintenance
select 
	* 
from bronze.erp_px_cat_g1v2
where maintenance!=trim(maintenance)

/*========================================================*/
-- Step 2: Data standardization and consistency 
/*========================================================*/

-- checking cat
select distinct
	cat
from bronze.erp_px_cat_g1v2

-- checking subcat
select distinct
	subcat
from bronze.erp_px_cat_g1v2

-- checking maintenance
select distinct
	maintenance
from bronze.erp_px_cat_g1v2
