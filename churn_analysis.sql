
use churn_db;
show tables;
CREATE TABLE telco_churn (
    customerID VARCHAR(20),
    gender VARCHAR(10),
    SeniorCitizen INT,
    Partner VARCHAR(10),
    Dependents VARCHAR(10),
    tenure INT,
    PhoneService VARCHAR(10),
    MultipleLines VARCHAR(20),
    InternetService VARCHAR(20),
    OnlineSecurity VARCHAR(20),
    OnlineBackup VARCHAR(20),
    DeviceProtection VARCHAR(20),
    TechSupport VARCHAR(20),
    StreamingTV VARCHAR(20),
    StreamingMovies VARCHAR(20),
    Contract VARCHAR(20),
    PaperlessBilling VARCHAR(10),
    PaymentMethod VARCHAR(30),
    MonthlyCharges DECIMAL(10,2),
    TotalCharges VARCHAR(20),
    Churn VARCHAR(10)
);
USE churn_db;
SELECT COUNT(*) AS total_rows FROM telco_churn;
SET SQL_SAFE_UPDATES = 0;
USE churn_db;

SELECT COUNT(*) AS total_rows FROM telco_churn;

DELETE FROM telco_churn WHERE TotalCharges = ' ' OR TotalCharges IS NULL OR TotalCharges = '';

SELECT COUNT(*) AS total_customers,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM telco_churn;

SELECT Contract, COUNT(*) AS total,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM telco_churn
GROUP BY Contract
ORDER BY churn_rate DESC;

SELECT InternetService, COUNT(*) AS total,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM telco_churn
GROUP BY InternetService
ORDER BY churn_rate DESC;

SELECT CASE WHEN tenure <= 12 THEN '0-12 Months' WHEN tenure <= 24 THEN '13-24 Months' WHEN tenure <= 48 THEN '25-48 Months' ELSE '49+ Months' END AS tenure_group,
COUNT(*) AS total,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM telco_churn
GROUP BY tenure_group
ORDER BY churn_rate DESC;

SELECT PaymentMethod, COUNT(*) AS total,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM telco_churn
GROUP BY PaymentMethod
ORDER BY churn_rate DESC;

SELECT SUM(MonthlyCharges) AS monthly_revenue_lost
FROM telco_churn
WHERE Churn = 'Yes';
