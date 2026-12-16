/*===============================================================================
DDL Script: Create Bronze Tables
===============================================================================*/

use master;

create database Datawarehouse;

use Datawarehouse;

-- creating schemas
create schema Bronze;
create schema silver;
create schema gold;

-- creating crm_cust_info_table
create table bronze.crm_cust_info(
	cst_id int,
	cst_key varchar(50),
	cst_firstname varchar(50),
	cst_lastname varchar(50),
	cst_marital_status char(10),
	cst_gndr char(10),
	cst_create_date date);

-- creating crm_prd_info_table
IF OBJECT_ID('bronze.crm_prd_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_prd_info; 

create table bronze.crm_prd_info(
	prd_id int,
	prd_key nvarchar(50),
	prd_nm varchar(50),
	prd_cost int,
	prd_line varchar(50),
	prd_start_dt datetime,
	prd_end_dt datetime);

-- creating crm.sales_details
create table bronze.crm_sales_details(
	sls_ord_num varchar(50),
	sls_prd_key varchar(50),
	sls_cust_id int,
	sls_order_dt int,
	sls_ship_dt int,
	sls_due_dt int,
	sls_sales int,
	sls_quantity int,
	sls_price int);

-- creating erp_cust_az12
create table bronze.erp_cust_az12(
	CID varchar(50),
	BDATE date,
	GEN varchar(50));

-- creating table erp_loc_a101
create table bronze.erp_loc_a101(
	CID varchar(50),
	CNTRY varchar(50));

-- creating table erp_px_cat_g1v2
create table bronze.erp_px_cat_g1v2(
	ID varchar(50),
	CAT varchar (50),
	SUBCAT varchar(50),
	MAINTENANCE varchar(50));

































