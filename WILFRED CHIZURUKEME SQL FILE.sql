USE megasupermarket;

SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;

-- Creating Employees table
CREATE TABLE Employees_full
LIKE employees;
-- uploading the employees data set
LOAD DATA LOCAL INFILE
"C:/Users/user/OneDrive/Desktop/RDAMP Mentorship Program/Week 2/data/data/Employees.csv"
INTO TABLE Employees_full
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(EmployeeID, SourceRecordID, StoreID, Department, JobTitle, Gender, BirthDate, HireDate, AgeYears, 
	LengthOfServiceYears, EmploymentType, HourlyRateCAD, Task1ScheduledHours2025, Task1AbsentHours, 
    Task1AbsenceRate, Task2ScheduledHours2025, Task2AbsentHours2025, AbsenceValueBasis);


-- Temporarily store Task1AbsentHours and Task1AbsenceRate values in user variables
-- to handle empty CSV cells before inserting them into the table.
-- NULLIF() converts empty strings ('') to NULL to preserve missing values.
TRUNCATE TABLE Employees_full;

LOAD DATA LOCAL INFILE
'C:/Users/user/OneDrive/Desktop/RDAMP Mentorship Program/Week 2/data/data/Employees.csv'
INTO TABLE Employees_full
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
EmployeeID, SourceRecordID, StoreID, Department, JobTitle,
Gender, BirthDate, HireDate, AgeYears, LengthOfServiceYears,
EmploymentType, HourlyRateCAD, Task1ScheduledHours2025,
@Task1AbsentHours, @Task1AbsenceRate,
Task2ScheduledHours2025, Task2AbsentHours2025, AbsenceValueBasis
)
SET
Task1AbsentHours = NULLIF(@Task1AbsentHours, ''),
Task1AbsenceRate = NULLIF(@Task1AbsenceRate, '');


-- Creating SalesLineItems Table
CREATE TABLE SalesLineItems_full
LIKE SalesLineItems;

-- Loading the existing table into the created table.
LOAD DATA LOCAL INFILE
"C:/Users/user/OneDrive/Desktop/RDAMP Mentorship Program/Week 2/data/data/SalesLineItems.csv"
INTO TABLE SalesLineItems_full
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(SalesLineID, TransactionID, ProductID, Quantity, UnitPriceCAD, DiscountAmountCAD,
	UnitCostAtSaleCAD, OriginalSalesLineID);

-- Creating Sales Transaction table.
CREATE TABLE SalesTransactions_Full
LIKE SalesTransactions;

-- Loading the existing table into the created table.
LOAD DATA LOCAL INFILE
'C:/Users/user/OneDrive/Desktop/RDAMP Mentorship Program/Week 2/data/data/SalesTransactions.csv'
INTO TABLE SalesTransactions_Full
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(TransactionID, StoreID, TransactionDateTime, TransactionType, OriginalTransactionID);

-- Creating Staff Shift table.
CREATE TABLE StaffShift (
    ShiftID INT,
    EmployeeID INT,
    StoreID INT,
    ShiftDate DATE,
    StartTime TIME,
    EndTime TIME,
    ScheduledHours DECIMAL(8,2),
    WorkedHours DECIMAL(8,2),
    AbsentHours DECIMAL(8,2),
    OvertimeHours DECIMAL(8,2),
    LabourCostCAD DECIMAL(12,2)
);

-- Loading the existing table into the created table.
LOAD DATA LOCAL INFILE
"C:/Users/user/OneDrive/Desktop/RDAMP Mentorship Program/Week 2/data/data/StaffShifts.csv"
INTO TABLE StaffShift
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(ShiftID, EmployeeID, StoreID, ShiftDate, StartTime, EndTime, ScheduledHours, WorkedHours, AbsentHours, OvertimeHours, LabourCostCAD);

-- Removing the rows of the table in order to correct the data type
TRUNCATE TABLE StaffShift;

-- Applying the correct data types.
ALTER TABLE StaffShift
MODIFY ShiftID VARCHAR(20),
MODIFY EmployeeID VARCHAR(20),
MODIFY StoreID VARCHAR(10),
MODIFY ShiftDate DATE,
MODIFY StartTime TIME,
MODIFY EndTime TIME,
MODIFY ScheduledHours DECIMAL(5,2),
MODIFY WorkedHours DECIMAL(5,2),
MODIFY AbsentHours DECIMAL(5,2),
MODIFY OvertimeHours DECIMAL(5,2),
MODIFY LabourCostCAD DECIMAL(10,2);

CREATE TABLE Storefootfall(
	StoreID VARCHAR(11),
    ObservationDate DATE,
    HourOfDay TIME,
    VisitorCount INT
);

LOAD DATA LOCAL INFILE
"C:/Users/user/OneDrive/Desktop/RDAMP Mentorship Program/Week 2/data/data/StoreFootfall.csv"
INTO TABLE Storefootfall
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(StoreID, ObservationDate, HourOfDay, VisitorCount);

-- We'll re-import the file and tell MySQL to convert empty VisitorCount values to NULL
TRUNCATE TABLE Storefootfall;
-- Re-loading the file to correct the null value appearance.
LOAD DATA LOCAL INFILE
'C:/Users/user/OneDrive/Desktop/RDAMP Mentorship Program/Week 2/data/data/StoreFootfall.csv'
INTO TABLE Storefootfall
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(StoreID, ObservationDate, HourOfDay, @VisitorCount)
SET VisitorCount = NULLIF(@VisitorCount, '');


SELECT *
FROM salestransactions_full;

SELECT *
FROM StaffShift;

SELECT *
FROM Storefootfall
LIMIT 1000;

SELECT *
FROM Saleslineitems_full;

SELECT *
FROM salestransactions_full;

SELECT *
FROM stores;

-- Counting number of rows in all the datasets
SELECT 'stores' AS table_name, COUNT(*) AS row_count FROM stores
UNION ALL SELECT 'employees_full', COUNT(*) FROM employees_full
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'salestransactions_full', COUNT(*) FROM salestransactions_full
UNION ALL SELECT 'saleslineitems_full', COUNT(*) FROM saleslineitems_full
UNION ALL SELECT 'staffshift', COUNT(*) FROM staffshift
UNION ALL SELECT 'storefootfall', COUNT(*) FROM storefootfall;


-- Checking for Data Quality

USE megasupermarket;
-- Checking for missing values in Employees Table
SELECT COUNT(*) AS Totalrows,
	sum(EmployeeID IS NULL) AS Missing_employee_values,
    SUM(SourceRecordID IS NULL) AS Missing_source_record_values,
    SUM(StoreID IS NULL) AS Missing_storeID,
    SUM(Department IS NULL) AS Missing_Department,
    SUM(JobTitle IS NULL) AS Missing_jobtitle,
    SUM(Gender IS NULL) AS Missing_gender,
    SUM(BirthDate IS NULL) AS Missing_Birthday,
    SUM(HireDate IS NULL) AS Missing_hiredates,
    SUM(AgeYears IS NULL) AS Missing_ageyear,
    SUM(LengthOfServiceYears IS NULL) AS Missing_lengthof_service_year,
    SUM(EmploymentType IS NULL) AS Missing_employmenttype,
    SUM(HourlyRateCAD IS NULL) AS Missing_hourlyratecad
FROM Employees_full;

-- Checking for missing values in products table
SELECT COUNT(*) AS Totalrows,
	SUM(ProductID IS NULL) AS Missing_productID,
    SUM(ProductName IS NULL) AS Missing_productname,
    SUM(Category IS NULL) AS Missing_category,
    SUM(StandardUnitCostCAD IS NULL) AS Missing_standardunitcost,
    SUM(ListPriceCAD IS NULL) AS Missing_listpricecad
FROM products;

-- Checking for missing values in saleslineitems table
SELECT
    COUNT(*) AS TotalRows,
    SUM(SalesLineID IS NULL) AS Missing_SalesLineID,
    SUM(TransactionID IS NULL) AS Missing_TransactionID,
    SUM(ProductID IS NULL) AS Missing_ProductID,
    SUM(Quantity IS NULL) AS Missing_Quantity,
    SUM(UnitPriceCAD IS NULL) AS Missing_UnitPriceCAD,
    SUM(DiscountAmountCAD IS NULL) AS Missing_DiscountAmountCAD,
    SUM(UnitCostAtSaleCAD IS NULL) AS Missing_UnitCostAtSaleCAD,
    SUM(OriginalSalesLineID IS NULL) AS Missing_OriginalSalesLineID
FROM saleslineitems_full;

-- Checking for missing values in salestransaction table
SELECT
    COUNT(*) AS TotalRows,
    SUM(TransactionID IS NULL) AS Missing_SalesLineID,
    SUM(StoreID IS NULL) AS Missing_TransactionID,
    SUM(TransactionDateTime IS NULL) AS Missing_ProductID,
    SUM(TransactionType IS NULL) AS Missing_Quantity,
    SUM(OriginalTransactionID IS NULL) AS Missing_UnitPriceCAD
FROM salestransactions_full;

-- Checking for missing values in staffshift table
SELECT
    COUNT(*) AS TotalRows,
    SUM(ShiftID IS NULL) AS Missing_ShiftID,
    SUM(EmployeeID IS NULL) AS Missing_EmployeeID,
    SUM(StoreID IS NULL) AS Missing_StoreID,
    SUM(ShiftDate IS NULL) AS Missing_ShiftDate,
    SUM(StartTime IS NULL) AS Missing_StartTime,
    SUM(EndTime IS NULL) AS Missing_EndTime,
    SUM(ScheduledHours IS NULL) AS Missing_ScheduledHours,
    SUM(WorkedHours IS NULL) AS Missing_WorkedHours,
    SUM(AbsentHours IS NULL) AS Missing_AbsentHours,
    SUM(OvertimeHours IS NULL) AS Missing_OvertimeHours,
    SUM(LabourCostCAD IS NULL) AS Missing_LabourCostCAD
FROM StaffShift;

-- Checking for missing values in storefootfall table
SELECT
    COUNT(*) AS TotalRows,
    SUM(StoreID IS NULL) AS Missing_StoreID,
    SUM(ObservationDate IS NULL) AS Missing_ObservationDate,
    SUM(HourOfDay IS NULL) AS Missing_HourOfDay,
    SUM(VisitorCount IS NULL) AS Missing_VisitorCount
FROM Storefootfall;

-- Checking for missing values in stores table
SELECT
    COUNT(*) AS TotalRows,
    SUM(StoreID IS NULL) AS Missing_StoreID,
    SUM(StoreName IS NULL) AS Missing_ObservationDate,
    SUM(City IS NULL) AS Missing_HourOfDay,
    SUM(Province IS NULL) AS Missing_VisitorCount,
	SUM(BusinessUnit IS NULL) AS Missing_VisitorCount,
	SUM(Division IS NULL) AS Missing_VisitorCount,
    SUM(FloorAreaSqFt IS NULL) AS Missing_VisitorCount,
    SUM(OpeningHour IS NULL) AS Missing_VisitorCount,
	SUM(ClosingHour IS NULL) AS Missing_VisitorCount
FROM stores;

-- Checking for duplicates values in employees table
SELECT
    EmployeeID,
    COUNT(EmployeeID) AS DuplicateCount
FROM employees_full
GROUP BY
    EmployeeID
HAVING COUNT(EmployeeID) > 1; -- No duplicate found.

-- Checking for duplicates values in products table
SELECT
    ProductID,
    COUNT(ProductID) AS DuplicateCount
FROM products
GROUP BY
    ProductID
HAVING COUNT(ProductID) > 1; -- no duplicates found

-- Checking for duplicates values in saleslineitem table
SELECT
    SalesLineID,
    COUNT(SalesLineID) AS DuplicateCount
FROM saleslineitems_full
GROUP BY
    SalesLineID
HAVING COUNT(SalesLineID) > 1; -- no duplicate values found

-- Checking for duplicates values in salestransaction table
SELECT
    TransactionID,
    COUNT(TransactionID) AS DuplicateCount
FROM salestransactions_full
GROUP BY
    TransactionID
HAVING COUNT(TransactionID) > 1; -- Duplicate values was found.

-- Checking for duplicates values in staffshift table
SELECT
	ShiftID,
    COUNT(ShiftID) AS DuplicateCount
FROM staffshift
GROUP BY
    ShiftID
HAVING COUNT(ShiftID) > 1; -- no duplicate was found

-- Checking for duplicates values in storefootfall table
SELECT
    StoreID, HourOfDay, ObservationDate, VisitorCount,
    COUNT(*) AS DuplicateCount
FROM storefootfall
GROUP BY
    StoreID,HourOfDay, ObservationDate, VisitorCount
HAVING COUNT(*) > 1; -- duplicate values was found

-- Checking for duplicates values in stores table
SELECT
	StoreID,
    COUNT(StoreID) AS DuplicateCount
FROM stores
GROUP BY
    StoreID
HAVING COUNT(StoreID) > 1; -- no duplicate values found

-- Addressing duplicate in storefootfall table
SELECT *
FROM Storefootfall
WHERE StoreID = 'ST01'
AND ObservationDate = '2025-04-11'
AND HourOfDay = '00:00:08';

-- checking what column is the primary key
SHOW KEYS FROM Storefootfall WHERE Key_name = 'PRIMARY';

-- creating a temporary table in other to remove duplicates values in storefootfall. 
-- Adding row numbers to identify duplicate rows
CREATE TEMPORARY TABLE Footfall_Clean AS
SELECT *,
       ROW_NUMBER() OVER (
           PARTITION BY StoreID, ObservationDate, HourOfDay, VisitorCount
           ORDER BY StoreID
       ) AS RowNum
FROM Storefootfall;

SELECT *
FROM Footfall_Clean
WHERE RowNum = 1;

SELECT COUNT(*) AS CleanRecordCount
FROM Footfall_Clean
WHERE RowNum = 1;

SELECT COUNT(*) AS CleanRecordCount
FROM Footfall_Clean
WHERE RowNum > 1;

-- Creating another table in order to permanently store the cleaned storefootfall table
CREATE TABLE Storefootfall_Clean AS
SELECT
    StoreID,
    ObservationDate,
    HourOfDay,
    VisitorCount
FROM Footfall_Clean
WHERE RowNum = 1;

SELECT
    StoreID,
    ObservationDate,
    HourOfDay,
    VisitorCount,
    COUNT(*) AS DuplicateCount
FROM Storefootfall_Clean
GROUP BY
    StoreID,
    ObservationDate,
    HourOfDay,
    VisitorCount
HAVING COUNT(*) > 1;

CREATE TEMPORARY TABLE salestransac_clean AS
	SELECT *,
    ROW_NUMBER() OVER( PARTITION BY TransactionID
		ORDER BY TransactionID) AS DUPLICATE_NUMBER
	FROM salestransactions_full;

SELECT *
FROM salestransac_clean
WHERE DUPLICATE_NUMBER > 1;

-- Creating a new salestransaction table to replace the raw duplicated table
CREATE TABLE salestransaction AS
	SELECT TransactionID, StoreID, TransactionDateTime, TransactionType, OriginalTransactionID
    FROM salestransac_clean
    WHERE DUPLICATE_NUMBER = 1;

-- comfirming that there is no duplicates again.
SELECT TransactionID, COUNT(TransactionID) AS duplicate_value
FROM salestransaction
GROUP BY TransactionID
HAVING COUNT(TransactionID) > 1;


-- CHECKING FOR DATA TYPES
DESCRIBE Employees_full; -- incorrect datetime data type

SELECT BirthDate, HireDate
FROM Employees_full; -- Both birthdate and hiredate is a string data type and needs conversion to date type

-- checking for rows with missing or null values that will alter are date type conversion
SELECT *
FROM Employees_full
WHERE
    (BirthDate IS NOT NULL
     AND BirthDate <> ''
     AND STR_TO_DATE(BirthDate, '%Y-%m-%d') IS NULL)
OR
    (HireDate IS NOT NULL
     AND HireDate <> ''
     AND STR_TO_DATE(HireDate, '%Y-%m-%d') IS NULL);
 
 -- Doing the date type conversion properly.
ALTER TABLE Employees_full
MODIFY BirthDate DATE NULL,
MODIFY HireDate DATE NULL;

DESCRIBE products; -- data type are in order
DESCRIBE saleslineitems_full; -- Data types are in order
DESCRIBE salestransaction; -- Incorrect transactiondatetime data type


SELECT *
FROM salestransaction
WHERE 
	(TransactionDateTime IS NOT NULL
	AND TransactionDateTime <> ''
	AND STR_TO_DATE(TransactionDateTime, '%Y-%m-%d %H:%i:%s') IS NULL
    );

SELECT *
FROM SalesTransaction
WHERE TransactionID IN ('TX00000251', 'TX00000901');

SELECT TransactionDateTime, TransactionID
FROM salestransaction;

UPDATE salesTransaction
SET TransactionDateTime = NULL
WHERE TransactionID IN ('TX00000251', 'TX00000901');

ALTER TABLE SalesTransaction
MODIFY TransactionDateTime DATETIME NULL;

DESCRIBE staffshift;
DESCRIBE storefootfall_clean;
DESCRIBE stores;

-- investigating the openning and closing hour data type
SELECT OpeningHour, ClosingHour
FROM Stores
LIMIT 10;

SELECT StartTime, EndTime
FROM staffshift
LIMIT 10;

SELECT HourOfDay
FROM storefootfall_clean
LIMIT 10;

SELECT DISTINCT HourOfDay
FROM Storefootfall_Clean
ORDER BY HourOfDay
LIMIT 30;

UPDATE Storefootfall_Clean
SET HourOfDay = MAKETIME(SECOND(HourOfDay), 0, 0)
WHERE HourOfDay IS NOT NULL;

ALTER TABLE stores
MODIFY OpeningHour TIME NULL,
MODIFY ClosingHour TIME NULL;

UPDATE stores
SET OpeningHour = MAKETIME(SECOND(OpeningHour),0,0)
WHERE OpeningHour IS NOT NULL;
UPDATE stores
SET ClosingHour = MAKETIME(SECOND(ClosingHour),0,0)
WHERE ClosingHour IS NOT NULL;

-- Check for negative values in numerical columns.
-- Negative working hours, scheduled hours, overtime, absence hours,
-- or labour costs may indicate data quality issues requiring investigation.
SELECT *
FROM staffshift
WHERE
    ScheduledHours < 0
    OR WorkedHours < 0
    OR AbsentHours < 0
    OR OvertimeHours < 0
    OR LabourCostCAD < 0;
    

-- Confirming wether the worked and absent hours tally with the scheduled hours and 
-- to comfirm any inconsistence in the calculation.
SELECT *
FROM StaffShift
WHERE AbsentHours >= 0
AND ABS(ScheduledHours - (WorkedHours - OvertimeHours + AbsentHours)) > 0.01; -- There is no inconsistency

-- Check for shifts where the end time is earlier than or equal to the start time.
SELECT *
FROM StaffShift
WHERE EndTime <= StartTime;


USE megasupermarket;

SHOW TABLES;

DESCRIBE Employees_full;
DESCRIBE products;
DESCRIBE saleslineitems_full;
DESCRIBE salestransaction;
DESCRIBE staffshift;
DESCRIBE storefootfall_Clean;
DESCRIBE Stores;

SHOW TABLE STATUS
WHERE Name IN (
    'Employees_full',
    

    'Products',
    'SalesLineItems_full',
    'SalesTransaction',
    'StaffShift',
    'StoreFootfall_Clean',
    'Stores'
);

ALTER TABLE Stores
MODIFY StoreID VARCHAR(20);

ALTER TABLE Employees_full
MODIFY EmployeeID VARCHAR(20);

ALTER TABLE Employees_full
MODIFY StoreID VARCHAR(20);

CREATE INDEX idx_stores_storeid
ON Stores(StoreID);

-- 1. Employees to Stores
ALTER TABLE Employees_full
ADD CONSTRAINT fk_employees_store
FOREIGN KEY (StoreID) REFERENCES Stores(StoreID);

ALTER TABLE SalesTransaction
MODIFY StoreID VARCHAR(20);

-- 2. Sales transactions to Stores
ALTER TABLE SalesTransaction
ADD CONSTRAINT fk_transaction_store
FOREIGN KEY (StoreID) REFERENCES Stores(StoreID);

ALTER TABLE SalesLineItems_full
MODIFY TransactionID VARCHAR(30);

CREATE INDEX idx_transaction_id
ON SalesTransaction(TransactionID);

ALTER TABLE SalesTransaction
MODIFY TransactionID VARCHAR(30);

-- 3. Sales line items to Sales transactions
ALTER TABLE SalesLineItems_full
ADD CONSTRAINT fk_salesline_transaction
FOREIGN KEY (TransactionID) REFERENCES SalesTransaction(TransactionID);

ALTER TABLE Products
MODIFY ProductID VARCHAR(30);

ALTER TABLE SalesLineItems_full
MODIFY ProductID VARCHAR(30);

CREATE INDEX idx_products_productid
ON Products(ProductID);

SELECT DISTINCT s.ProductID
FROM SalesLineItems_full s
LEFT JOIN Products p
    ON s.ProductID = p.ProductID
WHERE p.ProductID IS NULL;

SELECT COUNT(*) AS UnmatchedSalesLines
FROM SalesLineItems_full
WHERE ProductID = 'PR9999';
SELECT *
FROM Products
WHERE ProductID = 'PR9999';

INSERT INTO Products
(ProductID, ProductName, Category, StandardUnitCostCAD, ListPriceCAD)
VALUES
('PR9999', 'Unknown Product', 'Unclassified', NULL, NULL);

-- 4. Sales line items to Products
ALTER TABLE SalesLineItems_full
ADD CONSTRAINT fk_salesline_product
FOREIGN KEY (ProductID) REFERENCES Products(ProductID);


CREATE INDEX idx_employees_employeeid
ON Employees_full(EmployeeID);

-- 5. Staff shifts to Employees
ALTER TABLE StaffShift
ADD CONSTRAINT fk_staffshift_employee
FOREIGN KEY (EmployeeID) REFERENCES Employees_full(EmployeeID);

-- 6. Staff shifts to Stores
ALTER TABLE StaffShift
ADD CONSTRAINT fk_staffshift_store
FOREIGN KEY (StoreID) REFERENCES Stores(StoreID);

-- 7. Store footfall to Stores
ALTER TABLE StoreFootfall_Clean
ADD CONSTRAINT fk_footfall_store
FOREIGN KEY (StoreID) REFERENCES Stores(StoreID);

WITH RECURSIVE Hours AS (
    SELECT 0 AS HourOfDay
    UNION ALL
    SELECT HourOfDay + 1
    FROM Hours
    WHERE HourOfDay < 23
),

Footfall AS (
    SELECT
        StoreID,
        HOUR(HourOfDay) AS HourOfDay,
        SUM(VisitorCount) AS TotalVisitors
    FROM StoreFootfall_Clean
    GROUP BY StoreID, HOUR(HourOfDay)
),

StaffCoverage AS (
    SELECT
        ss.StoreID,
        h.HourOfDay,
        COUNT(*) AS ScheduledStaffCount
    FROM StaffShift ss
    JOIN Hours h
        ON ss.StartTime <= MAKETIME(h.HourOfDay, 0, 0)
        AND ss.EndTime > MAKETIME(h.HourOfDay, 0, 0)
    GROUP BY ss.StoreID, h.HourOfDay
)

SELECT
    f.StoreID,
    f.HourOfDay,
    f.TotalVisitors,
    COALESCE(sc.ScheduledStaffCount, 0) AS ScheduledStaffCount
FROM Footfall f
LEFT JOIN StaffCoverage sc
    ON f.StoreID = sc.StoreID
    AND f.HourOfDay = sc.HourOfDay
ORDER BY
    f.StoreID,
    f.HourOfDay;

SELECT
    StoreID,
    HOUR(HourOfDay) AS FootfallHour,
    SUM(VisitorCount) AS TotalVisitors
FROM StoreFootfall_Clean
GROUP BY
    StoreID,
    HOUR(HourOfDay)
ORDER BY
    StoreID,
    TotalVisitors DESC;
    
WITH DailySales AS (
    SELECT
        st.StoreID,
        DATE(st.TransactionDateTime) AS SalesDate,
        SUM(
            sl.Quantity * sl.UnitPriceCAD - sl.DiscountAmountCAD
        ) AS NetSalesCAD
    FROM SalesLineItems_full sl
    JOIN SalesTransaction st
        ON sl.TransactionID = st.TransactionID
    GROUP BY
        st.StoreID,
        DATE(st.TransactionDateTime)
),

DailyLabour AS (
    SELECT
        StoreID,
        ShiftDate,
        SUM(WorkedHours) AS TotalWorkedHours,
        SUM(AbsentHours) AS TotalAbsentHours,
        SUM(OvertimeHours) AS TotalOvertimeHours,
        SUM(LabourCostCAD) AS TotalLabourCostCAD
    FROM StaffShift
    GROUP BY StoreID, ShiftDate
)

SELECT
    s.StoreID,
    s.SalesDate,
    s.NetSalesCAD,
    l.TotalWorkedHours,
    l.TotalAbsentHours,
    l.TotalOvertimeHours,
    l.TotalLabourCostCAD
FROM DailySales s
JOIN DailyLabour l
    ON s.StoreID = l.StoreID
    AND s.SalesDate = l.ShiftDate
ORDER BY
    s.StoreID,
    s.SalesDate;

WITH DailyFootfall AS (
    SELECT
        StoreID,
        ObservationDate,
        SUM(VisitorCount) AS TotalVisitors
    FROM StoreFootfall_Clean
    GROUP BY StoreID, ObservationDate
),

DailyTransactions AS (
    SELECT
        StoreID,
        DATE(TransactionDateTime) AS TransactionDate,
        COUNT(DISTINCT TransactionID) AS TotalTransactions
    FROM SalesTransaction
    GROUP BY StoreID, DATE(TransactionDateTime)
)

SELECT
    f.StoreID,
    f.ObservationDate,
    f.TotalVisitors,
    COALESCE(t.TotalTransactions, 0) AS TotalTransactions,
    ROUND(
        COALESCE(t.TotalTransactions, 0) * 100.0
        / NULLIF(f.TotalVisitors, 0),
        2
    ) AS TransactionToFootfallRatio
FROM DailyFootfall f
LEFT JOIN DailyTransactions t
    ON f.StoreID = t.StoreID
    AND f.ObservationDate = t.TransactionDate
WHERE f.TotalVisitors >= 100
ORDER BY TransactionToFootfallRatio ASC
LIMIT 20;

WITH SalesMetrics AS (
    SELECT
        MONTH(st.TransactionDateTime) AS SalesMonth,
        MONTHNAME(st.TransactionDateTime) AS MonthName,
        sl.Quantity * sl.UnitPriceCAD - sl.DiscountAmountCAD AS NetSales,
        sl.Quantity * sl.UnitCostAtSaleCAD AS NetCost
    FROM SalesLineItems_full sl
    JOIN SalesTransaction st
        ON sl.TransactionID = st.TransactionID
)

SELECT
    SalesMonth,
    MonthName,
    SUM(NetSales) AS NetSalesCAD,
    SUM(NetSales - NetCost) AS GrossProfitCAD
FROM SalesMetrics
GROUP BY SalesMonth, MonthName
ORDER BY SalesMonth;

WITH StoreSales AS (
    SELECT
        st.StoreID,
        SUM(
            sl.Quantity * sl.UnitPriceCAD - sl.DiscountAmountCAD
        ) AS NetSalesCAD
    FROM SalesLineItems_full sl
    JOIN SalesTransaction st
        ON sl.TransactionID = st.TransactionID
    GROUP BY st.StoreID
),

StoreLabour AS (
    SELECT
        StoreID,
        SUM(WorkedHours) AS TotalWorkedHours,
        SUM(LabourCostCAD) AS TotalLabourCostCAD,
        SUM(OvertimeHours) AS TotalOvertimeHours
    FROM StaffShift
    GROUP BY StoreID
)

SELECT
    s.StoreID,
    st.StoreName,
    s.NetSalesCAD,
    l.TotalWorkedHours,
    l.TotalLabourCostCAD,
    l.TotalOvertimeHours,
    s.NetSalesCAD / NULLIF(l.TotalWorkedHours, 0)
        AS SalesPerWorkedHourCAD
FROM StoreSales s
JOIN StoreLabour l
    ON s.StoreID = l.StoreID
JOIN Stores st
    ON s.StoreID = st.StoreID
ORDER BY SalesPerWorkedHourCAD DESC;

WITH RECURSIVE Hours AS (
    SELECT 0 AS HourOfDay

    UNION ALL

    SELECT HourOfDay + 1
    FROM Hours
    WHERE HourOfDay < 23
)

SELECT
    ss.StoreID,
    h.HourOfDay,
    COUNT(*) AS ScheduledStaffCount
FROM StaffShift ss
JOIN Hours h
    ON ss.StartTime <= MAKETIME(h.HourOfDay, 0, 0)
    AND ss.EndTime > MAKETIME(h.HourOfDay, 0, 0)
GROUP BY
    ss.StoreID,
    h.HourOfDay
ORDER BY
    ss.StoreID,
    h.HourOfDay;

SELECT
    TransactionType,
    COUNT(*) AS TransactionCount
FROM SalesTransaction
GROUP BY TransactionType;

SELECT
    TransactionType,
    COUNT(*) AS TransactionCount
FROM SalesTransaction
WHERE TransactionType = 'Return'
GROUP BY TransactionType;

SELECT *
FROM SalesTransaction
WHERE TransactionType = 'Return'
LIMIT 5;

SELECT
    st.TransactionID,
    st.OriginalTransactionID,
    sl.ProductID,
    sl.Quantity,
    sl.UnitPriceCAD,
    sl.DiscountAmountCAD,
    sl.UnitCostAtSaleCAD
FROM SalesTransaction AS st
JOIN SalesLineItems_full AS sl
    ON st.TransactionID = sl.TransactionID
WHERE st.TransactionType = 'Return'
LIMIT 10;

SELECT
    SalesLineID,
    Quantity,
    UnitPriceCAD,
    DiscountAmountCAD,
    (Quantity * UnitPriceCAD) AS GrossSales
FROM SalesLineItems_full
WHERE DiscountAmountCAD <> 0
AND Quantity > 0
LIMIT 10;


WITH SalesMetrics AS (
    SELECT
        st.StoreID,
        sl.ProductID,
        st.TransactionDateTime,
        sl.Quantity * sl.UnitPriceCAD - sl.DiscountAmountCAD AS NetSales,
        sl.Quantity * sl.UnitCostAtSaleCAD AS NetCost
    FROM SalesLineItems_full sl
    JOIN SalesTransaction st
        ON sl.TransactionID = st.TransactionID
)
SELECT
    sm.StoreID,
    s.StoreName,
    SUM(sm.NetSales) AS NetSalesCAD,
    SUM(sm.NetSales - sm.NetCost) AS GrossProfitCAD
FROM SalesMetrics sm
JOIN Stores s
    ON sm.StoreID = s.StoreID
GROUP BY sm.StoreID, s.StoreName
ORDER BY NetSalesCAD DESC;

SELECT
    SUM(Quantity * UnitPriceCAD - DiscountAmountCAD) AS NetSalesCAD,
    SUM(Quantity * UnitCostAtSaleCAD) AS NetCostCAD,
    SUM(
        (Quantity * UnitPriceCAD - DiscountAmountCAD)
        - (Quantity * UnitCostAtSaleCAD)
    ) AS GrossProfitCAD
FROM SalesLineItems_full;

WITH SalesMetrics AS (
    SELECT
        DAYOFWEEK(st.TransactionDateTime) AS WeekdayNumber,
        DAYNAME(st.TransactionDateTime) AS Weekday,
        sl.Quantity * sl.UnitPriceCAD - sl.DiscountAmountCAD AS NetSales,
        sl.Quantity * sl.UnitCostAtSaleCAD AS NetCost
    FROM SalesLineItems_full sl
    JOIN SalesTransaction st
        ON sl.TransactionID = st.TransactionID
)

SELECT
    WeekdayNumber,
    Weekday,
    SUM(NetSales) AS NetSalesCAD,
    SUM(NetSales - NetCost) AS GrossProfitCAD
FROM SalesMetrics
GROUP BY WeekdayNumber, Weekday
ORDER BY WeekdayNumber;

WITH SalesMetrics AS (
    SELECT
        p.Category,
        sl.Quantity * sl.UnitPriceCAD - sl.DiscountAmountCAD AS NetSales,
        sl.Quantity * sl.UnitCostAtSaleCAD AS NetCost
    FROM SalesLineItems_full sl
    JOIN Products p
        ON sl.ProductID = p.ProductID
)

SELECT
    Category,
    SUM(NetSales) AS NetSalesCAD,
    SUM(NetSales - NetCost) AS GrossProfitCAD
FROM SalesMetrics
GROUP BY Category
ORDER BY NetSalesCAD DESC;

WITH RECURSIVE Hours AS (
    SELECT 0 AS HourOfDay
    UNION ALL
    SELECT HourOfDay + 1
    FROM Hours
    WHERE HourOfDay < 23
),

Footfall AS (
    SELECT
        StoreID,
        HOUR(HourOfDay) AS HourOfDay,
        SUM(VisitorCount) AS TotalVisitors
    FROM StoreFootfall_Clean
    GROUP BY StoreID, HOUR(HourOfDay)
),

StaffCoverage AS (
    SELECT
        ss.StoreID,
        h.HourOfDay,
        COUNT(*) AS ScheduledStaffCount
    FROM StaffShift ss
    JOIN Hours h
        ON ss.StartTime <= MAKETIME(h.HourOfDay, 0, 0)
        AND ss.EndTime > MAKETIME(h.HourOfDay, 0, 0)
    GROUP BY ss.StoreID, h.HourOfDay
)

SELECT
    f.StoreID,
    f.HourOfDay,
    f.TotalVisitors,
    COALESCE(sc.ScheduledStaffCount, 0) AS ScheduledStaffCount
FROM Footfall f
LEFT JOIN StaffCoverage sc
    ON f.StoreID = sc.StoreID
    AND f.HourOfDay = sc.HourOfDay
ORDER BY
    f.StoreID,
    f.HourOfDay;

WITH SalesMetrics AS (
    SELECT
        HOUR(st.TransactionDateTime) AS SalesHour,
        sl.Quantity * sl.UnitPriceCAD - sl.DiscountAmountCAD AS NetSales,
        sl.Quantity * sl.UnitCostAtSaleCAD AS NetCost
    FROM SalesLineItems_full sl
    JOIN SalesTransaction st
        ON sl.TransactionID = st.TransactionID
)

SELECT
    SalesHour,
    SUM(NetSales) AS NetSalesCAD,
    SUM(NetSales - NetCost) AS GrossProfitCAD
FROM SalesMetrics
GROUP BY SalesHour
ORDER BY SalesHour;

WITH RECURSIVE Hours AS (
    SELECT 0 AS HourOfDay
    UNION ALL
    SELECT HourOfDay + 1
    FROM Hours
    WHERE HourOfDay < 23
),

Footfall AS (
    SELECT
        StoreID,
        HOUR(HourOfDay) AS HourOfDay,
        SUM(VisitorCount) AS TotalVisitors
    FROM StoreFootfall_Clean
    GROUP BY StoreID, HOUR(HourOfDay)
),

StaffCoverage AS (
    SELECT
        ss.StoreID,
        h.HourOfDay,
        COUNT(*) AS ScheduledStaffCount
    FROM StaffShift ss
    JOIN Hours h
        ON ss.StartTime <= MAKETIME(h.HourOfDay, 0, 0)
        AND ss.EndTime > MAKETIME(h.HourOfDay, 0, 0)
    GROUP BY ss.StoreID, h.HourOfDay
)

SELECT
    f.StoreID,
    f.HourOfDay,
    f.TotalVisitors,
    COALESCE(sc.ScheduledStaffCount, 0) AS ScheduledStaffCount
FROM Footfall f
LEFT JOIN StaffCoverage sc
    ON f.StoreID = sc.StoreID
    AND f.HourOfDay = sc.HourOfDay
ORDER BY
    f.StoreID,
    f.HourOfDay;