/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    Creates a new database named 'DataWarehouse' after checking if it already exists.
    If it exists, it is dropped and recreated. Then creates three schemas:
    'bronze', 'silver' and 'gold'.

WARNING:
    Running this script drops the entire 'DataWarehouse' database if it exists.
    All data in it will be permanently deleted. Proceed with caution and make
    sure you have proper backups before running it.
*/

USE master;
GO

-- Drop and recreate the 'DataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END;
GO

-- Create the 'DataWarehouse' database
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Create schemas
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
