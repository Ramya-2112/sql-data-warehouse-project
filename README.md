# SQL Data Warehouse Project
Data Warehouse project using ETL processes and Medallion Architecture using sql server

## 📌 Project Overview

This project demonstrates the design and implementation of an end-to-end SQL Data Warehouse using SQL Server. It follows the Medallion Architecture (Bronze, Silver, and Gold layers) to build a structured data pipeline that transforms raw data into analytics-ready information.

The project focuses on implementing ETL processes, data cleansing, transformation, and data modelling to support analytical reporting.

## 🏗️ Data Architecture

The project follows a three-layer Medallion Architecture:
![Data Architecture](03_Documents/project_data_architecture.png)

### 1. Bronze Layer – Raw Data
- Data is ingested from CSV Files into SQL Server Database.
- Stores raw data from source systems (CRM,ERP).
- Loads data with minimal transformation.
- Maintains the original structure of source data.

### 2. Silver Layer – Cleansed Data
- Performs data cleansing and standardisation.
- Handles missing values and duplicates.
- Applies data transformation and validation.
- Integrates data from different source tables.

### 3. Gold Layer – Business-Ready Data
- Stores transformed data for analytical purposes.
- Implements a Star Schema data model.
- Contains fact and dimension tables.
- Supports reporting and business intelligence.

## 🛠️ Technologies Used

- SQL Server
- SQL Server Management Studio (SSMS)
- SQL
- Git & GitHub
- ETL Processes
- Medallion Architecture
- Data Modelling

## 📂 Repository Structure
```
sql-data-warehouse-project/
├── 01_scripts/                      (bronze, silver, and gold scripts)
├── 02_test_and_data_cleansing/      (quality checks and cleansing scripts)
├── 03_documents/                    (architecture diagram and notes)
└── README.md
```
## 🔄 ETL Process

1. Extract raw data from source files.
2. Load raw data into the Bronze layer.
3. Clean and transform data in the Silver layer.
4. Create business-ready views and models in the Gold layer.
5. Prepare the data for analytical reporting.

## 🎯 Project Objectives

- Understand Data Warehouse architecture.
- Implement ETL pipelines using SQL.
- Develop data cleansing and transformation techniques.
- Design fact and dimension tables.
- Understand Medallion Architecture.
- Gain practical experience in SQL-based Data Warehousing.

## 📖 Project Overview
 - Design the architecture: a modern data warehouse with three layers, bronze, silver and gold.
 - Build the ETL pipelines: load the source files and move the data through the layers.
 - Model the data: facts and dimensions, ready for reports.
 - Analyze it: answer business questions with SQL.

## 🙏 Acknowledgements

This project was developed as a hands-on learning exercise by following the tutorials and guidance provided by **Data with Baara** on YouTube.

I sincerely thank the creator for sharing valuable knowledge and providing guidance throughout this learning journey.

This repository represents my practical implementation, learning, and understanding of SQL Data Warehousing concepts.

**Original Learning Resource:** [![Built with Data With Baraa](https://img.shields.io/badge/Built_with-Data_With_Baraa-F5B301?style=for-the-badge)](https://github.com/DataWithBaraa/sql-data-warehouse-project)(https://youtu.be/SSKVgrwhzus)

## 👩‍💻 Author
Ramya.s
https://www.linkedin.com/in/ramya-s-41363226a
Created as part of my journey into Data Engineering and SQL Data Warehousing.

