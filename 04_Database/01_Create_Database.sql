USE master;
IF DB_ID('Nexora_Insurance') IS NOT NULL THROW 51000, 'Target database already exists. Stop and inspect.', 1;
GO
CREATE DATABASE Nexora_Insurance;
GO
USE Nexora_Insurance;
GO
SET XACT_ABORT ON;
BEGIN TRAN;
EXEC('CREATE SCHEMA raw');
EXEC('CREATE SCHEMA curated');
CREATE TABLE raw.Customers (RowID int PRIMARY KEY, CustomerID int NULL, NationalID varchar(30), FullName varchar(100), Email varchar(150), Phone varchar(30), BirthDate date, Status varchar(20), CreatedAt date, UpdatedAt date);
CREATE TABLE raw.Policies (RowID int PRIMARY KEY, PolicyID int, CustomerID int, CoverageStart date, CoverageEnd date, Premium decimal(12,2), Status varchar(20));
CREATE TABLE raw.Claims (RowID int PRIMARY KEY, ClaimID int, PolicyID int, LossDate date, ReportedAt date, ClaimAmount decimal(12,2), Status varchar(20));
CREATE TABLE curated.Customers (RowID int PRIMARY KEY, CustomerID int NULL, NationalID varchar(30), FullName varchar(100), Email varchar(150), Phone varchar(30), BirthDate date, Status varchar(20), CreatedAt date, UpdatedAt date);
CREATE TABLE curated.Policies (RowID int PRIMARY KEY, PolicyID int, CustomerID int, CoverageStart date, CoverageEnd date, Premium decimal(12,2), Status varchar(20));
CREATE TABLE curated.Claims (RowID int PRIMARY KEY, ClaimID int, PolicyID int, LossDate date, ReportedAt date, ClaimAmount decimal(12,2), Status varchar(20));
COMMIT;
GO
