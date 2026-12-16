/*===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files. 
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.

Parameters:
    None. 
	  This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;
===============================================================================*/

-- creating stored procedure
create or alter procedure bronze.load_bronze as
begin
	declare @start_time datetime, @end_time datetime;
	begin try
		print'===============================================';
		print'Loading bronze layer';
		print'===============================================';
		print'------------------------------------------------';
		print'Loading crm tables';
		-- Bulk insert in crm_cust_info
		set @start_time = getdate();
		print'Truncating table:bronze.crm_cust_info';
		truncate table bronze.crm_cust_info
		print'Inserting data into:bronze.crm_cust_info';
		bulk insert bronze.crm_cust_info
		from 'C:\Users\sakth\OneDrive\Desktop\kaggle\New folder\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		with ( firstrow=2,
		fieldterminator=',',
		tablock
		);
		set @end_time = getdate();
		print'>> Loading duration : '+cast(datediff(second, @start_time,@end_time) as nvarchar)+ 'seconds';
		select * from bronze.crm_cust_info;

		-- bulk insert in crm_prd_info
		set @start_time = getdate();
		print'Truncating table:bronze.crm_prd_info';
		truncate table bronze.crm_prd_info
		print'Inserting data into:bronze.crm_prd_info';
		bulk insert bronze.crm_prd_info
		from 'C:\Users\sakth\OneDrive\Desktop\kaggle\New folder\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		with(firstrow=2,
		fieldterminator=',',
		tablock);
		set @end_time = getdate();
		print'>> Loading duration : '+cast(datediff(second, @start_time,@end_time) as nvarchar)+ 'seconds';
		select * from bronze.crm_prd_info;

		-- bulk insert in crm_sales_details
		set @start_time = getdate();
		print'Truncating table:bronze.crm_sales_details';
		truncate table bronze.crm_sales_details
		print'Inserting data into:bronze.crm_sales_details';
		bulk insert bronze.crm_sales_details
		from 'C:\Users\sakth\OneDrive\Desktop\kaggle\New folder\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		with(firstrow=2,
		fieldterminator=',',
		tablock);
		set @end_time = getdate();
		print'>> Loading duration : '+cast(datediff(second, @start_time,@end_time) as nvarchar)+ 'seconds';
		select * from bronze.crm_sales_details;

		print'===============================================';
		print'Loading erp tables'
		print'===============================================';

		-- bulk insert in erp_cust_az12
		set @start_time = getdate();
		print'Truncating table:bronze.erp_cust_az12';
		truncate table bronze.erp_cust_az12
		print'Inserting data into:bronze.erp_cust_az12';
		bulk insert bronze.erp_cust_az12
		from 'C:\Users\sakth\OneDrive\Desktop\kaggle\New folder\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
		with(firstrow=2,
		fieldterminator=',',
		tablock);
		set @end_time = getdate();
		print'>> Loading duration : '+cast(datediff(second, @start_time,@end_time) as nvarchar)+ 'seconds';
		select * from bronze.erp_cust_az12;

		-- bulk insert in erp_loc_a101
		set @start_time = getdate();
		print'Truncating table:bronze.erp_loc_a101';
		truncate table bronze.erp_loc_a101
		print'Inserting data into:bronze.erp_loc_a101';
		bulk insert bronze.erp_loc_a101
		from 'C:\Users\sakth\OneDrive\Desktop\kaggle\New folder\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
		with(firstrow=2,
		fieldterminator=',',
		tablock);
		set @end_time = getdate();
		print'>> Loading duration : '+cast(datediff(second, @start_time,@end_time) as nvarchar)+ 'seconds';
		select * from bronze.erp_loc_a101;

		-- bulk insert in erp_px_cat_g1v2
		set @start_time = getdate();
		print'Truncating table:bronze.erp_px_cat_g1v2';
		truncate table bronze.erp_px_cat_g1v2
		print'Inserting data into:bronze.erp_px_cat_g1v2';
		bulk insert bronze.erp_px_cat_g1v2
		from 'C:\Users\sakth\OneDrive\Desktop\kaggle\New folder\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
		with(firstrow=2,
		fieldterminator=',',
		tablock);
		set @end_time = getdate();
		print'>> Loading duration : '+cast(datediff(second, @start_time,@end_time) as nvarchar)+ 'seconds';
		select * from bronze.erp_px_cat_g1v2;
	end try
	begin catch
		print'===============================================';
		PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER'
		PRINT 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Message' + CAST (ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error Message' + CAST (ERROR_STATE() AS NVARCHAR);
		print'===============================================';
	end catch

End
