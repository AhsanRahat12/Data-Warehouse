USE DataWarehouse;
GO
CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
    DECLARE @start_time DATETIME, @end_time DATETIME,
            @batch_start DATETIME, @batch_end DATETIME;
    BEGIN TRY
        SET @batch_start = GETDATE();
        PRINT 'Loading Bronze Layer';

        PRINT '--- CRM ---';
        SET @start_time = GETDATE();
        PRINT '>> Loading bronze.crm_cust_info';
        TRUNCATE TABLE bronze.crm_cust_info;
        BULK INSERT bronze.crm_cust_info
        FROM 'C:\Users\ThousandSunny\Desktop\SQL\source_crm\cust_info.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        SET @end_time = GETDATE();
        PRINT '   Seconds: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR);

        SET @start_time = GETDATE();
        PRINT '>> Loading bronze.crm_prd_info';
        TRUNCATE TABLE bronze.crm_prd_info;
        BULK INSERT bronze.crm_prd_info
        FROM 'C:\Users\ThousandSunny\Desktop\SQL\source_crm\prd_info.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        SET @end_time = GETDATE();
        PRINT '   Seconds: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR);

        SET @start_time = GETDATE();
        PRINT '>> Loading bronze.crm_sales_details';
        TRUNCATE TABLE bronze.crm_sales_details;
        BULK INSERT bronze.crm_sales_details
        FROM 'C:\Users\ThousandSunny\Desktop\SQL\source_crm\sales_details.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        SET @end_time = GETDATE();
        PRINT '   Seconds: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR);

        PRINT '--- ERP ---';
        SET @start_time = GETDATE();
        PRINT '>> Loading bronze.erp_cust_az12';
        TRUNCATE TABLE bronze.erp_cust_az12;
        BULK INSERT bronze.erp_cust_az12
        FROM 'C:\Users\ThousandSunny\Desktop\SQL\source_erp\CUST_AZ12.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        SET @end_time = GETDATE();
        PRINT '   Seconds: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR);

        SET @start_time = GETDATE();
        PRINT '>> Loading bronze.erp_loc_a101';
        TRUNCATE TABLE bronze.erp_loc_a101;
        BULK INSERT bronze.erp_loc_a101
        FROM 'C:\Users\ThousandSunny\Desktop\SQL\source_erp\LOC_A101.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        SET @end_time = GETDATE();
        PRINT '   Seconds: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR);

        SET @start_time = GETDATE();
        PRINT '>> Loading bronze.erp_px_cat_g1v2';
        TRUNCATE TABLE bronze.erp_px_cat_g1v2;
        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'C:\Users\ThousandSunny\Desktop\SQL\source_erp\PX_CAT_G1V2.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
        SET @end_time = GETDATE();
        PRINT '   Seconds: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR);

        SET @batch_end = GETDATE();
        PRINT 'Bronze done. Total seconds: ' + CAST(DATEDIFF(second, @batch_start, @batch_end) AS NVARCHAR);
    END TRY
    BEGIN CATCH
        PRINT 'ERROR LOADING BRONZE';
        PRINT 'Message: ' + ERROR_MESSAGE();
        PRINT 'Number: ' + CAST(ERROR_NUMBER() AS NVARCHAR);
        PRINT 'State: ' + CAST(ERROR_STATE() AS NVARCHAR);
    END CATCH
END
GO
