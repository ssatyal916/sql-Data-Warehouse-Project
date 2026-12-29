
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
ALTER  PROCEDURE [bronze].[load_bronze] as
BEGIN
    DECLARE @bronzeload_starttime DATETIME, @bronzeload_Endtime DATETIME;
    DECLARE @Start_time DATETIME, @End_time DATETIME;

    BEGIN TRY
        SET @bronzeload_starttime = GETDATE();
        PRINT'============================================='
        PRINT('Loading Bronze Layer');
        PRINT'============================================='
        /*-----------------CRM Data Source----------------------*/
        PRINT'---------------------------------------------';
        PRINT('Loading CRM Tables');
        PRINT'---------------------------------------------';

        SET @Start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.crm_cust_info';
        TRUNCATE TABLE bronze.crm_cust_info;

        PRINT '>> Inserting data into: bronze.crm_cust_info';
        BULK INSERT bronze.crm_cust_info
        FROM '/opt/mssql/sql-data-warehouse-project/01_datasets/source_crm/cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK

        );
        SET @End_time = GETDATE();
        PRINT('Load Duration:'+CAST(DATEDIFF(second, @Start_time,@End_time) AS NVARCHAR)+ ' seconds')

        PRINT'============================================='
        SET @Start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.crm_prd_info';
        TRUNCATE TABLE bronze.crm_prd_info;

        PRINT '>> Inserting data into: bronze.crm_prd_info';
        BULK INSERT bronze.crm_prd_info
        FROM '/opt/mssql/sql-data-warehouse-project/01_datasets/source_crm/prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @End_time = GETDATE();
        PRINT('Load Duration:'+CAST(DATEDIFF(second, @Start_time,@End_time) AS NVARCHAR)+ ' seconds')

        PRINT'============================================='
        SET @Start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.crm_sales_details';
        TRUNCATE TABLE bronze.crm_sales_details;

        PRINT '>> Inserting data into: bronze.crm_sales_details';
        BULK INSERT bronze.crm_sales_details
        FROM '/opt/mssql/sql-data-warehouse-project/01_datasets/source_crm/sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @End_time = GETDATE();
        PRINT('Load Duration:'+CAST(DATEDIFF(second, @Start_time,@End_time) AS NVARCHAR)+ ' seconds')

        /*-----------------ERP Data Source----------------------*/
        PRINT'--------------------------------';
        PRINT('Loading ERP Tables');
        PRINT'--------------------------------';

        PRINT'============================================='
        SET @Start_time = GETDATE();
        PRINT '>> Truncating Table: erp.erp_loc_a101';
        TRUNCATE TABLE bronze.erp_loc_a101;

        PRINT '>> Inserting data into: bronze.erp_loc_a101';
        BULK INSERT bronze.erp_loc_a101
        FROM '/opt/mssql/sql-data-warehouse-project/01_datasets/source_erp/loc_a101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK

        );
        SET @End_time = GETDATE();
        PRINT('Load Duration:'+CAST(DATEDIFF(second, @Start_time,@End_time) AS NVARCHAR)+ ' seconds')

        PRINT'============================================='
        SET @Start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.erp_cust_az12';
        TRUNCATE TABLE bronze.erp_cust_az12;

        PRINT '>> Inserting data into: bronze.erp_cust_az12';
        BULK INSERT bronze.erp_cust_az12
        FROM '/opt/mssql/sql-data-warehouse-project/01_datasets/source_erp/cust_az12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @End_time = GETDATE();
        PRINT('Load Duration:'+CAST(DATEDIFF(second, @Start_time,@End_time) AS NVARCHAR)+ ' seconds')

        PRINT'============================================='
        SET @Start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.erp_px_cat_g1v2';
        TRUNCATE TABLE bronze.erp_px_cat_g1v2;

        PRINT '>> Inserting data into: bronze.erp_px_cat_g1v2';
        BULK INSERT bronze.erp_px_cat_g1v2
        FROM '/opt/mssql/sql-data-warehouse-project/01_datasets/source_erp/px_cat_g1v2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @End_time = GETDATE();
        PRINT('Load Duration:'+CAST(DATEDIFF(second, @Start_time,@End_time) AS NVARCHAR)+ ' seconds')
        
        SET @bronzeload_Endtime = GETDATE();
        PRINT('Loading Bronze Layer Completed!!!');
        PRINT('Total Load Duration:'+CAST(DATEDIFF(second, @bronzeload_starttime,@bronzeload_Endtime) AS NVARCHAR)+ ' seconds');
        END TRY
    BEGIN CATCH
        PRINT '================================';
        PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER';
        PRINT 'Error Message' + ERROR_MESSAGE();
        PRINT 'Error Message' + CAST(Error_Number() AS NVARCHAR);
        PRINT 'Error Message' + CAST(Error_STATE() AS NVARCHAR);
        PRINT '================================';
    END CATCH;
END;

GO
