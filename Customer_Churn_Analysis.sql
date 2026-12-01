/*
PROJECT: Customer Churn & Retention Analysis
DATASET: IBM Telco Customer Churn
DATABASE: customer_churn_analysis
TABLE: customers

*/


CREATE DATABASE customer_churn_analysis;
SHOW DATABASES;
USE customer_churn_analysis;
SELECT DATABASE();

CREATE TABLE customers (
CustomerID VARCHAR(20) PRIMARY KEY,
gender VARCHAR(10),
SeniorCitizen INT,
Partner VARCHAR(5),
Dependents VARCHAR(5),
tenure INT,
PhoneService VARCHAR(5),
MultipleLines VARCHAR(30),
InternetService VARCHAR(20),
OnlineSecurity VARCHAR(20),
OnlineBackup VARCHAR(20),
DetectiveProtection VARCHAR(20),
TechSupport VARCHAR(20),
StreamingTV VARCHAR(20),
StreamingMovies VARCHAR(20),
Contract VARCHAR(30),
PaperlessBilling VARCHAR(5),
PaymentMethod VARCHAR(40),
MonthlyCharges DECIMAL(10,2),
TotalCharges DECIMAL(10,2),
Churn VARCHAR(5)
);

USE customer_churn_analysis;


/* =========================================================
   1. DATA VALIDATION
   ========================================================= */


-- 1.1 Total number of customer records
SELECT COUNT(*) AS Total_Customers FROM customers;

-- 1.2 Preview the dataset
SELECT * FROM customers LIMIT 10;

-- 1.3 Customer count by churn status
SELECT 
Churn,
COUNT(*) AS Customer_Count
FROM customers
GROUP BY Churn;


/* =========================================================
   2. OVERALL BUSINESS KPIs
   ========================================================= */

-- 2.1 Total customers, churned customers, retained customers, churn rate
SELECT 
COUNT(*) AS Total_Customers,
SUM(Churn = 'Yes') AS Churned_Customers,
ROUND(
 SUM(Churn = 'Yes') * 100.0 / COUNT(*),2
)AS Churn_Rate
FROM customers;

SELECT 
gender,
Churn,
COUNT(*) AS Customer_Count
FROM customers
GROUP BY gender,Churn
ORDER BY gender,Churn;


SELECT SeniorCitizen,
Churn,
COUNT(*) AS Customer_Count
FROM customers
GROUP BY SeniorCitizen , Churn 
ORDER BY SeniorCitizen , Churn;


/* =========================================================
   3. CHURN ANALYSIS BY INDIVIDUAL CUSTOMER DIMENSIONS
   Each query calculates customer count and churn rate.
   ========================================================= */


-- 3.1 Churn by contract type
SELECT 
Contract,
Churn,
COUNT(*) AS Customer_Count
FROM customers
GROUP BY Contract, Churn
ORDER BY Contract, Churn;


-- 3.2 Churn by internet service
SELECT
    InternetService,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY InternetService, Churn
ORDER BY InternetService, Churn;


-- 3.3 Churn by payment method
SELECT
    PaymentMethod,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY PaymentMethod, Churn
ORDER BY PaymentMethod, Churn;

-- 3.4 Churn by tenure group
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS Tenure_Group,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY Tenure_Group, Churn
ORDER BY
    CASE Tenure_Group
        WHEN '0-12 Months' THEN 1
        WHEN '13-24 Months' THEN 2
        WHEN '25-48 Months' THEN 3
        WHEN '49-72 Months' THEN 4
    END,
    Churn;
    
    -- 3.5 Churn by monthly charge group
    SELECT
    CASE
        WHEN MonthlyCharges < 35 THEN 'Low Charges'
        WHEN MonthlyCharges < 70 THEN 'Medium Charges'
        ELSE 'High Charges'
    END AS Charge_Group,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY Charge_Group, Churn
ORDER BY Charge_Group, Churn;


-- 3.6 Churn by partner status
SELECT
    Partner,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY Partner, Churn
ORDER BY Partner, Churn;

-- 3.7 Churn by dependents
SELECT
    Dependents,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY Dependents, Churn
ORDER BY Dependents, Churn;

-- 3.8 Churn by paperless billing
SELECT
    PaperlessBilling,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY PaperlessBilling, Churn
ORDER BY PaperlessBilling, Churn;

-- 3.9 Churn by phone service
SELECT
    PhoneService,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY PhoneService, Churn
ORDER BY PhoneService, Churn;


-- 3.10 Churn by online security
SELECT
    OnlineSecurity,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY OnlineSecurity, Churn
ORDER BY OnlineSecurity, Churn;

-- 3.11 Churn by tech support
SELECT
    TechSupport,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY TechSupport, Churn
ORDER BY TechSupport, Churn;


-- 3.12 Churn by online backup
SELECT
    OnlineBackup,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY OnlineBackup, Churn
ORDER BY OnlineBackup, Churn;


-- 3.13 Churn by detective protection
SELECT
    DetectiveProtection,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY DetectiveProtection, Churn
ORDER BY DetectiveProtection, Churn;


-- 3.14 Churn by multiple lines
SELECT
    MultipleLines,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY MultipleLines, Churn
ORDER BY MultipleLines, Churn;

-- 3.15 Churn by Streaming TV
SELECT
    StreamingTV,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY StreamingTV, Churn
ORDER BY StreamingTV, Churn;

-- 3.16 Churn by Streaming Movies
SELECT
    StreamingMovies,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY StreamingMovies, Churn
ORDER BY StreamingMovies, Churn;

/* =========================================================
   4. OVERALL BUSINESS KPIs
   ========================================================= */

-- 4.1 Average monthly charges by churn status
SELECT
    Churn,
    COUNT(*) AS Customer_Count,
    ROUND(AVG(MonthlyCharges), 2) AS Average_Monthly_Charges
FROM customers
GROUP BY Churn;

-- 4.2 Average tenure by churn status
SELECT
    Churn,
    COUNT(*) AS Customer_Count,
    ROUND(AVG(tenure), 2) AS Average_Tenure_Months
FROM customers
GROUP BY Churn;

-- 4.3 Average total revenue by churn status
SELECT
    Churn,
    COUNT(*) AS Customer_Count,
    ROUND(SUM(TotalCharges), 2) AS Total_Revenue
FROM customers
GROUP BY Churn;

-- 4.4 Average total charges by churn status
SELECT
    Churn,
    COUNT(*) AS Customer_Count,
    ROUND(AVG(TotalCharges), 2) AS Average_Total_Charges
FROM customers
GROUP BY Churn;


SELECT
    customerID,
    tenure,
    MonthlyCharges,
    TotalCharges,
    Churn
FROM customers
ORDER BY TotalCharges DESC
LIMIT 10;


SELECT
    customerID,
    tenure,
    MonthlyCharges,
    TotalCharges,
    Churn
FROM customers
ORDER BY MonthlyCharges DESC
LIMIT 10;


SELECT
    Contract,
    Churn,
    COUNT(*) AS Customer_Count,
    ROUND(AVG(MonthlyCharges), 2) AS Average_Monthly_Charges
FROM customers
GROUP BY Contract, Churn
ORDER BY Contract, Churn;

SELECT
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,
    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate
FROM customers
GROUP BY Contract
ORDER BY Churn_Rate DESC;

SELECT
    InternetService,
    Contract,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY InternetService, Contract, Churn
ORDER BY InternetService, Contract, Churn;

SELECT
    SeniorCitizen,
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,
    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate
FROM customers
GROUP BY SeniorCitizen, Contract
ORDER BY Churn_Rate DESC;

SELECT
    PaymentMethod,
    Contract,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY PaymentMethod, Contract, Churn
ORDER BY PaymentMethod, Contract, Churn;

SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS Tenure_Group,
    Contract,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY Tenure_Group, Contract, Churn
ORDER BY Tenure_Group, Contract, Churn;

SELECT
    Contract,
    CASE
        WHEN MonthlyCharges < 35 THEN 'Low Charges'
        WHEN MonthlyCharges < 70 THEN 'Medium Charges'
        ELSE 'High Charges'
    END AS Charge_Group,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY Contract, Charge_Group, Churn
ORDER BY Contract, Charge_Group, Churn;

SELECT
    Partner,
    Contract,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY Partner, Contract, Churn
ORDER BY Partner, Contract, Churn;

SELECT
    Dependents,
    Contract,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY Dependents, Contract, Churn
ORDER BY Dependents, Contract, Churn;

SELECT
    PaperlessBilling,
    Contract,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY PaperlessBilling, Contract, Churn
ORDER BY PaperlessBilling, Contract, Churn;

SELECT
    OnlineSecurity,
    Contract,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY OnlineSecurity, Contract, Churn
ORDER BY OnlineSecurity, Contract, Churn;

SELECT
    TechSupport,
    Contract,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY TechSupport, Contract, Churn
ORDER BY TechSupport, Contract, Churn;

SELECT
    OnlineBackup,
    Contract,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY OnlineBackup, Contract, Churn
ORDER BY OnlineBackup, Contract, Churn;

SELECT
    DetectiveProtection,
    Contract,
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY DetectiveProtection, Contract, Churn
ORDER BY DetectiveProtection, Contract, Churn;

SELECT
    MultipleLines,
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM customers
GROUP BY MultipleLines, Contract
ORDER BY MultipleLines, Contract;
