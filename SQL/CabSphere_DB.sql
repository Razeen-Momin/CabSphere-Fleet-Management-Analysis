-- =====================================================
-- Database Creation
-- =====================================================

CREATE DATABASE CabSphere_DB;
USE CabSphere_DB;

-- =====================================================
-- Table Creation
-- =====================================================

CREATE TABLE Fact_Rides (
    Ride_ID INT PRIMARY KEY,
    Date_ID INT NOT NULL,
    Customer_ID INT NOT NULL,
    Driver_ID INT NOT NULL,
    Vehicle_ID INT NOT NULL,
    Location_ID INT NOT NULL,
    Payment_ID INT NOT NULL,
    Ride_Status_ID INT NOT NULL,
    Time_ID INT NOT NULL,
    Promotion_ID INT NOT NULL,
    Maintenance_ID INT NOT NULL,
    Ride_Distance_KM DECIMAL(8,2),
    Ride_Duration_Min INT,
    Fare_Amount DECIMAL(10,2),
    Fuel_Cost DECIMAL(10,2),
    Driver_Earnings DECIMAL(10,2),
    Company_Commission DECIMAL(10,2),
    Waiting_Time_Min INT,
    Cancellation_Fee DECIMAL(10,2),
    Customer_Rating DECIMAL(3,2),
    Driver_Rating DECIMAL(3,2)
);

CREATE TABLE Fact_Finance (
    Finance_ID INT PRIMARY KEY,
    Date_ID INT,
    Ride_ID INT,
    Driver_ID INT,
    Vehicle_ID INT,
    Location_ID INT,
    Revenue DECIMAL(12,2),
    Discount DECIMAL(10,2),
    GST DECIMAL(10,2),
    Driver_Payout DECIMAL(12,2),
    Fuel_Expense DECIMAL(12,2),
    Maintenance_Expense DECIMAL(12,2),
    Platform_Fee DECIMAL(10,2),
    Toll_Charges DECIMAL(10,2),
    Other_Expenses DECIMAL(10,2),
    Net_Profit DECIMAL(12,2)
);

CREATE TABLE Fact_Maintenance (
    Maintenance_Record_ID INT PRIMARY KEY,
    Vehicle_ID INT,
    Maintenance_ID INT,
    Date_ID INT,
    Service_Cost DECIMAL(10,2),
    Parts_Cost DECIMAL(10,2),
    Labour_Cost DECIMAL(10,2),
    Downtime_Days INT,
    Next_Service_KM INT,
    Next_Service_Date DATE,
    Warranty_Claim_Amount DECIMAL(10,2)
);

CREATE TABLE Fact_Driver_Performance (
    Performance_ID INT PRIMARY KEY,
    Driver_ID INT NOT NULL,
    Date_ID INT NOT NULL,
    Location_ID INT NOT NULL,
    Total_Rides INT,
    Completed_Rides INT,
    Cancelled_Rides INT,
    Ride_Acceptance_Rate DECIMAL(5,2),
    Ride_Completion_Rate DECIMAL(5,2),
    Driver_Earnings DECIMAL(10,2),
    Online_Hours DECIMAL(5,2),
    Idle_Hours DECIMAL(5,2),
    Average_Rating DECIMAL(3,2),
    Incentive DECIMAL(10,2)
);

CREATE TABLE Fact_Customer_Analytics (
    Customer_Analytics_ID INT PRIMARY KEY,
    Customer_ID INT NOT NULL,
    Date_ID INT NOT NULL,
    Total_Rides INT,
    Total_Spend DECIMAL(12,2),
    Average_Fare DECIMAL(10,2),
    Loyalty_Points INT,
    Referral_Count INT,
    Coupons_Used INT,
    Average_Rating_Given DECIMAL(3,2),
    Lifetime_Value DECIMAL(12,2),
    Last_Ride_Days_Ago INT
);

CREATE TABLE Fact_Vehicle_Utilization (
    Utilization_ID INT PRIMARY KEY,
    Vehicle_ID INT NOT NULL,
    Date_ID INT NOT NULL,
    Trips_Per_Day INT,
    Distance_Driven_KM DECIMAL(10,2),
    Running_Hours DECIMAL(5,2),
    Idle_Hours DECIMAL(5,2),
    Fuel_Consumed_Liters DECIMAL(8,2),
    Occupancy_Rate DECIMAL(5,2),
    Revenue_Generated DECIMAL(12,2),
    Maintenance_Hours DECIMAL(5,2)
);

CREATE TABLE Fact_Daily_Operations (
    Operation_ID INT PRIMARY KEY,
    Date_ID INT NOT NULL,
    Location_ID INT NOT NULL,
    Total_Bookings INT,
    Completed_Bookings INT,
    Cancelled_Bookings INT,
    Active_Drivers INT,
    Active_Vehicles INT,
    Revenue DECIMAL(12,2),
    Average_Wait_Time DECIMAL(5,2),
    Peak_Hour_Bookings INT
);

CREATE TABLE Ride_Demand_Forecast (
    Forecast_ID INT PRIMARY KEY,
    Month VARCHAR(20),
    Predicted_Rides INT,
    Actual_Rides INT,
    Forecast_Accuracy DECIMAL(5,2)
);

CREATE TABLE Monthly_KPIs (
    KPI_ID INT PRIMARY KEY,
    Year INT,
    Month VARCHAR(20),
    Total_Rides INT,
    Completed_Rides INT,
    Cancelled_Rides INT,
    Total_Revenue DECIMAL(12,2),
    Total_Profit DECIMAL(12,2),
    Average_Fare DECIMAL(10,2),
    Average_Rating DECIMAL(3,2),
    Customer_Growth_Percentage DECIMAL(5,2),
    Driver_Growth_Percentage DECIMAL(5,2)
);

CREATE TABLE Vehicle_Performance (
    Record_ID INT PRIMARY KEY,
    Vehicle_ID INT,
    Utilization_Percentage DECIMAL(5,2),
    Fuel_Efficiency_KMPL DECIMAL(6,2),
    Avg_Rating DECIMAL(3,2),
    Performance_Band VARCHAR(20)
);
CREATE TABLE Driver_Risk_Metrics (
    Risk_ID INT PRIMARY KEY,
    Driver_ID INT NOT NULL,
    Total_Speeding_Events INT,
    Harsh_Braking INT,
    Rapid_Acceleration INT,
    Night_Driving_Hours DECIMAL(6,2),
    Accident_Count INT,
    Traffic_Violations INT,
    Risk_Score DECIMAL(5,2),
    Risk_Level VARCHAR(20)
);

CREATE TABLE Historical_Trends (

    Trend_ID INT PRIMARY KEY,

    Month VARCHAR(20),

    Trips INT,

    Avg_Fare DECIMAL(10,2),

    Avg_Distance_KM DECIMAL(8,2),

    Avg_Duration_Min DECIMAL(8,2)

);

CREATE TABLE Location_Master (
    Location_ID INT PRIMARY KEY,
    City VARCHAR(100),
    State VARCHAR(100),
    Latitude DECIMAL(9,6),
    Longitude DECIMAL(9,6),
    Zone VARCHAR(30)
);

-- =====================================================
-- Primary Key Constraints
-- =====================================================

DESCRIBE Fact_Rides;

DESCRIBE Fact_Maintenance;

-- =====================================================
-- Foreign Key Constraints
-- =====================================================

ALTER TABLE Fact_Finance
ADD CONSTRAINT FK_FactFinance_FactRides
FOREIGN KEY (Ride_ID)
REFERENCES Fact_Rides(Ride_ID)
ON UPDATE CASCADE
ON DELETE RESTRICT;

-- =====================================================
-- INDEXES
-- =====================================================

-- Fact_Rides
CREATE INDEX IDX_FactRides_DateID
ON Fact_Rides(Date_ID);

CREATE INDEX IDX_FactRides_CustomerID
ON Fact_Rides(Customer_ID);

CREATE INDEX IDX_FactRides_DriverID
ON Fact_Rides(Driver_ID);

CREATE INDEX IDX_FactRides_VehicleID
ON Fact_Rides(Vehicle_ID);

CREATE INDEX IDX_FactRides_LocationID
ON Fact_Rides(Location_ID);

CREATE INDEX IDX_FactRides_RideStatusID
ON Fact_Rides(Ride_Status_ID);

-- Fact_Finance
CREATE INDEX IDX_FactFinance_RideID
ON Fact_Finance(Ride_ID);

CREATE INDEX IDX_FactFinance_DateID
ON Fact_Finance(Date_ID);

CREATE INDEX IDX_FactFinance_DriverID
ON Fact_Finance(Driver_ID);

-- Fact_Maintenance
CREATE INDEX IDX_FactMaintenance_VehicleID
ON Fact_Maintenance(Vehicle_ID);

CREATE INDEX IDX_FactMaintenance_DateID
ON Fact_Maintenance(Date_ID);

-- Fact_Driver_Performance
CREATE INDEX IDX_DriverPerformance_DriverID
ON Fact_Driver_Performance(Driver_ID);

CREATE INDEX IDX_DriverPerformance_DateID
ON Fact_Driver_Performance(Date_ID);

-- Fact_Customer_Analytics
CREATE INDEX IDX_CustomerAnalytics_CustomerID
ON Fact_Customer_Analytics(Customer_ID);

-- Fact_Vehicle_Utilization
CREATE INDEX IDX_VehicleUtilization_VehicleID
ON Fact_Vehicle_Utilization(Vehicle_ID);

-- Fact_Daily_Operations
CREATE INDEX IDX_DailyOperations_DateID
ON Fact_Daily_Operations(Date_ID);

CREATE INDEX IDX_DailyOperations_LocationID
ON Fact_Daily_Operations(Location_ID);

-- Ride_Demand_Forecast
CREATE INDEX IDX_Forecast_DateID
ON Ride_Demand_Forecast(Date_ID);

CREATE INDEX IDX_Forecast_LocationID
ON Ride_Demand_Forecast(Location_ID);

-- Vehicle_Performance
CREATE INDEX IDX_VehiclePerformance_VehicleID
ON Vehicle_Performance(Vehicle_ID);

-- Driver_Risk_Metrics
CREATE INDEX IDX_DriverRisk_DriverID
ON Driver_Risk_Metrics(Driver_ID);

-- Historical_Trends
CREATE INDEX IDX_HistoricalTrends_DateID
ON Historical_Trends(Date_ID);

-- =====================================================
-- VIEWS
-- =====================================================

-- VIEW 1 : Monthly Revenue

CREATE VIEW vw_Monthly_Business_Summary AS
SELECT
    Month,
    Year,
    SUM(Total_Revenue) AS Revenue,
    SUM(Total_Profit) AS Profit
FROM Monthly_KPIs
GROUP BY Year, Month;
SELECT * FROM vw_Monthly_Business_Summary;

-- VIEW 2 : Top Drivers

CREATE VIEW vw_Top_Driver_Performance AS
SELECT
    Driver_ID,
    SUM(Completed_Rides) AS Completed_Rides,
    SUM(Driver_Earnings) AS Total_Earnings,
    AVG(Average_Rating) AS Driver_Rating
FROM Fact_Driver_Performance
GROUP BY Driver_ID;
SELECT * FROM vw_Top_Driver_Performance;

-- VIEW 3 : Vehicle Performance

CREATE VIEW vw_Vehicle_Utilization AS
SELECT
    Vehicle_ID,
    Utilization_Percentage,
    Fuel_Efficiency_KMPL,
    Avg_Rating,
    Performance_Band
FROM Vehicle_Performance;
SELECT * FROM vw_Vehicle_Utilization;

-- VIEW 4 : Customer Lifetime Value

CREATE VIEW vw_Customer_Lifetime_Value AS
SELECT
    Customer_ID,
    Total_Rides,
    Total_Spend,
    Lifetime_Value,
    Loyalty_Points
FROM Fact_Customer_Analytics;
SELECT * FROM vw_Customer_Lifetime_Value;

-- VIEW 5 : Daily Operations Summary

CREATE VIEW vw_Daily_Operations_Summary AS
SELECT
    Date_ID,
    Total_Bookings,
    Completed_Bookings,
    Cancelled_Bookings,
    Revenue,
    Active_Drivers,
    Active_Vehicles
FROM Fact_Daily_Operations;
SELECT * FROM vw_Daily_Operations_Summary;

-- VIEW 5 : Ride Demand Forecast

CREATE VIEW vw_Ride_Demand_Forecast AS
SELECT
    Month,
    Predicted_Rides,
    Actual_Rides,
    Forecast_Accuracy
FROM Ride_Demand_Forecast;
SELECT * FROM vw_Ride_Demand_Forecast;

-- VIEW 6 : Historical Trends

CREATE VIEW vw_Historical_Trends AS
SELECT
    Month,
    Trips,
    Avg_Fare,
    Avg_Distance_KM,
    Avg_Duration_Min
FROM Historical_Trends;
SELECT * FROM vw_Historical_Trends;

-- Verify All Views

SHOW FULL TABLES
WHERE TABLE_TYPE = 'VIEW';

-- =====================================================
-- BUSINESS QUERIES
-- =====================================================

-- BATCH 1 : BASIC BUSINESS ANALYTICS

-- Query 1 : Total Number of Rides

SELECT COUNT(*) AS Total_Rides
FROM Fact_Rides;

-- Query 2 : Total Revenue

SELECT
    ROUND(SUM(Revenue),2) AS Total_Revenue
FROM Fact_Finance;

-- Query 3 : Total Net Profit

SELECT
    ROUND(SUM(Net_Profit),2) AS Total_Net_Profit
FROM Fact_Finance;

-- Query 4 : Total Customers

SELECT
    COUNT(DISTINCT Customer_ID) AS Total_Customers
FROM Fact_Rides;

-- Query 5 : Total Drivers

SELECT
    COUNT(DISTINCT Driver_ID) AS Total_Drivers
FROM Fact_Rides;

-- Query 6 : Total Vehicles

SELECT
    COUNT(DISTINCT Vehicle_ID) AS Total_Vehicles
FROM Fact_Rides;

-- Query 7 : Average Fare

SELECT
    ROUND(AVG(Fare_Amount),2) AS Average_Fare
FROM Fact_Rides;

-- Query 8 : Highest Fare

SELECT
    MAX(Fare_Amount) AS Highest_Fare
FROM Fact_Rides;

-- Query 9 : Lowest Fare

SELECT
    MIN(Fare_Amount) AS Lowest_Fare
FROM Fact_Rides;

-- Query 10 : Average Ride Distance

SELECT
    ROUND(AVG(Ride_Distance_KM),2) AS Average_Ride_Distance
FROM Fact_Rides;

-- Query 11 : Total Revenue by Driver

SELECT
    Driver_ID,
    ROUND(SUM(Revenue),2) AS Total_Revenue
FROM Fact_Finance
GROUP BY Driver_ID
ORDER BY Total_Revenue DESC;

-- Query 12 : Total Revenue by Vehicle

SELECT
    Vehicle_ID,
    ROUND(SUM(Revenue),2) AS Total_Revenue
FROM Fact_Finance
GROUP BY Vehicle_ID
ORDER BY Total_Revenue DESC;

-- Query 13 : Total Revenue by Location

SELECT
    Location_ID,
    ROUND(SUM(Revenue),2) AS Total_Revenue
FROM Fact_Finance
GROUP BY Location_ID
ORDER BY Total_Revenue DESC;

-- Query 14 : Total GST Collected

SELECT
    ROUND(SUM(GST),2) AS Total_GST
FROM Fact_Finance;

-- Query 15 : Average Discount Given

SELECT
    ROUND(AVG(Discount),2) AS Average_Discount
FROM Fact_Finance;

-- Query 16 : Total Fuel Expense

SELECT
    ROUND(SUM(Fuel_Expense),2) AS Total_Fuel_Expense
FROM Fact_Finance;

-- Query 17 : Total Maintenance Expense

SELECT
    ROUND(SUM(Maintenance_Expense),2) AS Total_Maintenance_Expense
FROM Fact_Finance;

-- Query 18 : Average Revenue Per Ride

SELECT
    ROUND(AVG(Revenue),2) AS Average_Revenue_Per_Ride
FROM Fact_Finance;

-- Query 19 : Top 10 Highest Revenue Rides

SELECT
    Ride_ID,
    Revenue
FROM Fact_Finance
ORDER BY Revenue DESC
LIMIT 10;

-- Query 20 : Top 10 Highest Profit Rides

SELECT
    Ride_ID,
    Net_Profit
FROM Fact_Finance
ORDER BY Net_Profit DESC
LIMIT 10;

-- Query 21 : Top 10 Drivers by Earnings

SELECT
    Driver_ID,
    Driver_Earnings
FROM Fact_Driver_Performance
ORDER BY Driver_Earnings DESC
LIMIT 10;

-- Query 22 : Highest Rated Drivers

SELECT
    Driver_ID,
    Average_Rating
FROM Fact_Driver_Performance
ORDER BY Average_Rating DESC
LIMIT 10;

-- Query 23 : Drivers with Highest Completed Rides

SELECT
    Driver_ID,
    Completed_Rides
FROM Fact_Driver_Performance
ORDER BY Completed_Rides DESC
LIMIT 10;

-- Query 24 : Drivers with Highest Incentives

SELECT
    Driver_ID,
    Incentive
FROM Fact_Driver_Performance
ORDER BY Incentive DESC
LIMIT 10;

-- Query 25 : Driver Performance Summary

SELECT
    Driver_ID,
    Driver_Earnings,
    Average_Rating,
    Ride_Acceptance_Rate,
    Ride_Completion_Rate
FROM Fact_Driver_Performance
ORDER BY Driver_Earnings DESC;

-- -----------------------------------------------------------------------------------------------------
-- BATCH 2 : CUSTOMER, VEHICLE & MAINTENANCE ANALYTICS

-- Query 26 : Total Customers

SELECT
    COUNT(*) AS Total_Customers
FROM Fact_Customer_Analytics;

-- Query 27 : Top 10 Customers by Total Spend

SELECT
    Customer_ID,
    Total_Spend
FROM Fact_Customer_Analytics
ORDER BY Total_Spend DESC
LIMIT 10;

-- Query 28 : Top 10 Customers by Lifetime Value

SELECT
    Customer_ID,
    Lifetime_Value
FROM Fact_Customer_Analytics
ORDER BY Lifetime_Value DESC
LIMIT 10;

-- Query 29 : Average Customer Spend

SELECT
    ROUND(AVG(Total_Spend),2) AS Average_Customer_Spend
FROM Fact_Customer_Analytics;

-- Query 30 : Average Customer Lifetime Value

SELECT
    ROUND(AVG(Lifetime_Value),2) AS Average_Lifetime_Value
FROM Fact_Customer_Analytics;

-- Query 31 : Customers with Highest Loyalty Points

SELECT
    Customer_ID,
    Loyalty_Points
FROM Fact_Customer_Analytics
ORDER BY Loyalty_Points DESC
LIMIT 10;

-- Query 32 : Average Loyalty Points

SELECT
    ROUND(AVG(Loyalty_Points),2) AS Average_Loyalty_Points
FROM Fact_Customer_Analytics;

-- Query 33 : Customers with More Than 100 Rides

SELECT
    Customer_ID,
    Total_Rides
FROM Fact_Customer_Analytics
WHERE Total_Rides > 100
ORDER BY Total_Rides DESC;

-- Query 34 : Top Rated Customers

SELECT
    Customer_ID,
    Customer_Rating
FROM Fact_Customer_Analytics
ORDER BY Customer_Rating DESC
LIMIT 10;

-- Query 35 : Customer Referral Analysis

SELECT
    SUM(Referral_Count) AS Total_Referrals
FROM Fact_Customer_Analytics;

-- VEHICLE UTILIZATION

-- Query 36 : Vehicle Generating Highest Revenue

SELECT
    Vehicle_ID,
    Revenue_Generated
FROM Fact_Vehicle_Utilization
ORDER BY Revenue_Generated DESC
LIMIT 10;

-- Query 37 : Average Occupancy Rate

SELECT
    ROUND(AVG(Occupancy_Rate),2) AS Average_Occupancy_Rate
FROM Fact_Vehicle_Utilization;

-- Query 38 : Vehicles with Highest Trips Per Day

SELECT
    Vehicle_ID,
    Trips_Per_Day
FROM Fact_Vehicle_Utilization
ORDER BY Trips_Per_Day DESC
LIMIT 10;

-- Query 39 : Average Running Hours

SELECT
    ROUND(AVG(Running_Hours),2) AS Average_Running_Hours
FROM Fact_Vehicle_Utilization;

-- Query 40 : Average Idle Hours

SELECT
    ROUND(AVG(Idle_Hours),2) AS Average_Idle_Hours
FROM Fact_Vehicle_Utilization;

-- Query 41 : Total Distance Driven

SELECT
    ROUND(SUM(Distance_Driven_KM),2) AS Total_Distance
FROM Fact_Vehicle_Utilization;

-- Query 42 : Average Fuel Consumption

SELECT
    ROUND(AVG(Fuel_Consumed_Liters),2) AS Average_Fuel_Consumed
FROM Fact_Vehicle_Utilization;

-- MAINTENANCE ANALYSIS

-- Query 43 : Total Service Cost

SELECT
    ROUND(SUM(Service_Cost),2) AS Total_Service_Cost
FROM Fact_Maintenance;

-- Query 44 : Total Parts Cost

SELECT
    ROUND(SUM(Parts_Cost),2) AS Total_Parts_Cost
FROM Fact_Maintenance;

-- Query 45 : Total Labour Cost

SELECT
    ROUND(SUM(Labour_Cost),2) AS Total_Labour_Cost
FROM Fact_Maintenance;

-- Query 46 : Average Downtime

SELECT
    ROUND(AVG(Downtime_Days),2) AS Average_Downtime
FROM Fact_Maintenance;

-- Query 47 : Highest Warranty Claim

SELECT
    Vehicle_ID,
    Warranty_Claim_Amount
FROM Fact_Maintenance
ORDER BY Warranty_Claim_Amount DESC
LIMIT 10;

-- Query 48 : Vehicles Due for Service Soon

SELECT
    Vehicle_ID,
    Next_Service_KM,
    Next_Service_Date
FROM Fact_Maintenance
ORDER BY Next_Service_KM ASC;

-- Query 49 : Total Maintenance Cost Per Vehicle

SELECT
    Vehicle_ID,
    (Service_Cost + Parts_Cost + Labour_Cost) AS Total_Maintenance_Cost
FROM Fact_Maintenance
ORDER BY Total_Maintenance_Cost DESC;

-- Query 50 : Average Total Maintenance Cost

SELECT
    ROUND(AVG(Service_Cost + Parts_Cost + Labour_Cost),2)
    AS Average_Maintenance_Cost
FROM Fact_Maintenance;


-- -----------------------------------------------------------------------------------------------------
-- BATCH 3 : FORECAST, TRENDS & ADVANCED JOINS

-- FORECAST ANALYSIS

-- Query 51 : Forecast vs Actual Rides

SELECT
    Month,
    Predicted_Rides,
    Actual_Rides,
    Forecast_Accuracy
FROM Ride_Demand_Forecast;

-- Query 52 : Month with Highest Forecast Accuracy

SELECT
    Month,
    Forecast_Accuracy
FROM Ride_Demand_Forecast
ORDER BY Forecast_Accuracy DESC
LIMIT 1;

-- Query 53 : Month with Lowest Forecast Accuracy

SELECT
    Month,
    Forecast_Accuracy
FROM Ride_Demand_Forecast
ORDER BY Forecast_Accuracy ASC
LIMIT 1;

-- Query 54 : Forecast Error

SELECT
    Month,
    Predicted_Rides,
    Actual_Rides,
    ABS(Predicted_Rides-Actual_Rides) AS Forecast_Error
FROM Ride_Demand_Forecast;

-- Query 55 : Average Forecast Accuracy

SELECT
ROUND(AVG(Forecast_Accuracy),2) AS Average_Accuracy
FROM Ride_Demand_Forecast;

-- HISTORICAL TRENDS

-- Query 56 : Monthly Trips

SELECT
Month,
Trips
FROM Historical_Trends
ORDER BY Month;

-- Query 57 : Monthly Revenue Trend

SELECT
Month,
Revenue
FROM Historical_Trends
ORDER BY Month;

-- Query 58 : Monthly Average Fare

SELECT
Month,
Avg_Fare
FROM Historical_Trends
ORDER BY Month;

-- Query 59 : Longest Average Distance

SELECT
Month,
Avg_Distance_KM
FROM Historical_Trends
ORDER BY Avg_Distance_KM DESC
LIMIT 1;

-- Query 60 : Highest Average Ride Duration

SELECT
Month,
Avg_Duration_Min
FROM Historical_Trends
ORDER BY Avg_Duration_Min DESC
LIMIT 1;

-- INNER JOIN QUERIES

-- Query 61 : Ride Details with Revenue

SELECT
R.Ride_ID,
R.Customer_ID,
R.Driver_ID,
F.Revenue,
F.Net_Profit
FROM Fact_Rides R
INNER JOIN Fact_Finance F
ON R.Ride_ID = F.Ride_ID;

-- Query 62 : Driver Earnings with Revenue

SELECT
D.Driver_ID,
D.Driver_Earnings,
F.Revenue
FROM Fact_Driver_Performance D
INNER JOIN Fact_Finance F
ON D.Driver_ID = F.Driver_ID;

-- Query 63 : Customer Spend with Ride Fare

SELECT
C.Customer_ID,
C.Total_Spend,
R.Fare_Amount
FROM Fact_Customer_Analytics C
INNER JOIN Fact_Rides R
ON C.Customer_ID = R.Customer_ID;

-- Query 64 : Vehicle Revenue with Maintenance

SELECT
V.Vehicle_ID,
V.Revenue_Generated,
M.Service_Cost
FROM Fact_Vehicle_Utilization V
INNER JOIN Fact_Maintenance M
ON V.Vehicle_ID=M.Vehicle_ID;

-- Query 65 : Ride Revenue with Driver Earnings

SELECT
F.Ride_ID,
F.Driver_ID,
F.Revenue,
D.Driver_Earnings
FROM Fact_Finance F
INNER JOIN Fact_Driver_Performance D
ON F.Driver_ID=D.Driver_ID;

-- GROUP BY QUERIES

-- Query 66 : Revenue by Driver

SELECT
Driver_ID,
SUM(Revenue) AS Total_Revenue
FROM Fact_Finance
GROUP BY Driver_ID
ORDER BY Total_Revenue DESC;

-- Query 67 : Revenue by Vehicle

SELECT
Vehicle_ID,
SUM(Revenue) AS Total_Revenue
FROM Fact_Finance
GROUP BY Vehicle_ID
ORDER BY Total_Revenue DESC;

-- Query 68 : Revenue by Location

SELECT
Location_ID,
SUM(Revenue) AS Total_Revenue
FROM Fact_Finance
GROUP BY Location_ID
ORDER BY Total_Revenue DESC;

-- Query 69 : Total Maintenance Cost by Vehicle

SELECT
Vehicle_ID,
SUM(Service_Cost+Parts_Cost+Labour_Cost)
AS Maintenance_Cost
FROM Fact_Maintenance
GROUP BY Vehicle_ID
ORDER BY Maintenance_Cost DESC;

-- Query 70 : Trips by Vehicle

SELECT
Vehicle_ID,
COUNT(*) AS Total_Rides
FROM Fact_Rides
GROUP BY Vehicle_ID
ORDER BY Total_Rides DESC;

-- HAVING CLAUSE

-- Query 71 : Drivers with Revenue Above ₹50,000

SELECT
Driver_ID,
SUM(Revenue) AS Revenue
FROM Fact_Finance
GROUP BY Driver_ID
HAVING SUM(Revenue)>50000;

-- Query 72 : Vehicles with Revenue Above ₹1,00,000

SELECT
Vehicle_ID,
SUM(Revenue) AS Revenue
FROM Fact_Finance
GROUP BY Vehicle_ID
HAVING SUM(Revenue)>100000;

-- Query 73 : Locations with More Than 100 Rides

SELECT
Location_ID,
COUNT(*) AS Total_Rides
FROM Fact_Rides
GROUP BY Location_ID
HAVING COUNT(*)>100;

-- Query 74 : Customers Spending Above ₹50,000

SELECT
Customer_ID,
SUM(Total_Spend) AS Total_Spend
FROM Fact_Customer_Analytics
GROUP BY Customer_ID
HAVING SUM(Total_Spend)>50000;

-- Query 75 : Drivers with Average Rating Above 4.5

SELECT
Driver_ID,
Average_Rating
FROM Fact_Driver_Performance
WHERE Average_Rating>4.5;


-- -----------------------------------------------------------------------------------------------------
-- BATCH 4 : ADVANCED SQL & DASHBOARD KPI

-- WINDOW FUNCTIONS

-- Query 76 : Rank Drivers by Earnings

SELECT
    Driver_ID,
    Driver_Earnings,
    RANK() OVER(ORDER BY Driver_Earnings DESC) AS Driver_Rank
FROM Fact_Driver_Performance;

-- Query 77 : Dense Rank Customers by Lifetime Value

SELECT
    Customer_ID,
    Lifetime_Value,
    DENSE_RANK() OVER(ORDER BY Lifetime_Value DESC) AS Customer_Rank
FROM Fact_Customer_Analytics;

-- Query 78 : Row Number for Vehicles by Revenue

SELECT
    Vehicle_ID,
    Revenue_Generated,
    ROW_NUMBER() OVER(ORDER BY Revenue_Generated DESC) AS Vehicle_Row
FROM Fact_Vehicle_Utilization;

-- Query 79 : Running Revenue

SELECT
    Month,
    Revenue,
    SUM(Revenue) OVER(ORDER BY Month) AS Running_Revenue
FROM Monthly_KPIs;

-- Query 80 : Running Net Profit

SELECT
    Month,
    Net_Profit,
    SUM(Net_Profit) OVER(ORDER BY Month) AS Running_Profit
FROM Monthly_KPIs;

-- COMMON TABLE EXPRESSIONS (CTE)

-- Query 81 : Drivers Above Average Earnings

WITH AvgDriver AS
(
    SELECT AVG(Driver_Earnings) AS Avg_Earning
    FROM Fact_Driver_Performance
)
SELECT
    Driver_ID,
    Driver_Earnings
FROM Fact_Driver_Performance, AvgDriver
WHERE Driver_Earnings > Avg_Earning;

-- Query 82 : Customers Above Average Spend

WITH AvgSpend AS
(
    SELECT AVG(Total_Spend) AS Avg_Spend
    FROM Fact_Customer_Analytics
)
SELECT
    Customer_ID,
    Total_Spend
FROM Fact_Customer_Analytics, AvgSpend
WHERE Total_Spend > Avg_Spend;

-- Query 83 : Vehicles Above Average Revenue

WITH AvgRevenue AS
(
    SELECT AVG(Revenue_Generated) AS Avg_Rev
    FROM Fact_Vehicle_Utilization
)
SELECT
    Vehicle_ID,
    Revenue_Generated
FROM Fact_Vehicle_Utilization, AvgRevenue
WHERE Revenue_Generated > Avg_Rev;

-- Query 84 : High Maintenance Vehicles

WITH AvgMaintenance AS
(
    SELECT AVG(Service_Cost + Parts_Cost + Labour_Cost) AS Avg_Cost
    FROM Fact_Maintenance
)
SELECT
    Vehicle_ID,
    (Service_Cost + Parts_Cost + Labour_Cost) AS Maintenance_Cost
FROM Fact_Maintenance, AvgMaintenance
WHERE (Service_Cost + Parts_Cost + Labour_Cost) > Avg_Cost;

-- Query 85 : Above Average Forecast Accuracy

WITH AvgAccuracy AS
(
    SELECT AVG(Forecast_Accuracy) AS Avg_Accuracy
    FROM Ride_Demand_Forecast
)
SELECT
    Month,
    Forecast_Accuracy
FROM Ride_Demand_Forecast, AvgAccuracy
WHERE Forecast_Accuracy > Avg_Accuracy;

-- DASHBOARD KPI QUERIES

-- Query 86 : Total Revenue

SELECT
SUM(Revenue) AS Total_Revenue
FROM Fact_Finance;

-- Query 87 : Total Net Profit

SELECT
SUM(Net_Profit) AS Total_Profit
FROM Fact_Finance;

-- Query 88 : Total Fuel Expense

SELECT
SUM(Fuel_Expense) AS Total_Fuel_Expense
FROM Fact_Finance;

-- Query 89 : Total Maintenance Expense

SELECT
SUM(Maintenance_Expense) AS Total_Maintenance_Expense
FROM Fact_Finance;

-- Query 90 : Total GST Collected

SELECT
SUM(GST) AS Total_GST
FROM Fact_Finance;

-- EXECUTIVE KPI

-- Query 91 : Total Customers

SELECT
COUNT(*) AS Total_Customers
FROM Fact_Customer_Analytics;

-- Query 92 : Total Drivers

SELECT
COUNT(*) AS Total_Drivers
FROM Fact_Driver_Performance;

-- Query 93 : Total Vehicles

SELECT
COUNT(*) AS Total_Vehicles
FROM Fact_Vehicle_Utilization;

-- Query 94 : Total Rides

SELECT
COUNT(*) AS Total_Rides
FROM Fact_Rides;

-- Query 95 : Average Customer Spend

SELECT
ROUND(AVG(Total_Spend),2) AS Average_Customer_Spend
FROM Fact_Customer_Analytics;

-- Query 96 : Average Driver Rating

SELECT
ROUND(AVG(Average_Rating),2) AS Average_Driver_Rating
FROM Fact_Driver_Performance;

-- Query 97 : Average Occupancy Rate

SELECT
ROUND(AVG(Occupancy_Rate),2) AS Average_Occupancy_Rate
FROM Fact_Vehicle_Utilization;

-- Query 98 : Total Warranty Claims

SELECT
SUM(Warranty_Claim_Amount) AS Total_Warranty_Claims
FROM Fact_Maintenance;

-- Query 99 : Total Distance Driven

SELECT
SUM(Distance_Driven_KM) AS Total_Distance
FROM Fact_Vehicle_Utilization;

-- Query 100 : Executive Dashboard Summary

SELECT
    (SELECT COUNT(*) FROM Fact_Rides) AS Total_Rides,
    (SELECT SUM(Revenue) FROM Fact_Finance) AS Total_Revenue,
    (SELECT SUM(Net_Profit) FROM Fact_Finance) AS Total_Net_Profit,
    (SELECT COUNT(*) FROM Fact_Customer_Analytics) AS Total_Customers,
    (SELECT COUNT(*) FROM Fact_Driver_Performance) AS Total_Drivers,
    (SELECT COUNT(*) FROM Fact_Vehicle_Utilization) AS Total_Vehicles,
    (SELECT ROUND(AVG(Occupancy_Rate),2) FROM Fact_Vehicle_Utilization) AS Avg_Occupancy_Rate,
    (SELECT SUM(Service_Cost + Parts_Cost + Labour_Cost) FROM Fact_Maintenance) AS Total_Maintenance_Cost;
