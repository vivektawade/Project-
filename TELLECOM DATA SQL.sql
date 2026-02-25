CREATE TABLE telecom (
    customerID TEXT,
    gender TEXT,
    SeniorCitizen INT,
    Partner TEXT,
    Dependents TEXT,
    tenure INT,
    PhoneService TEXT,
    MultipleLines TEXT,
    InternetService TEXT,
    OnlineSecurity TEXT,
    OnlineBackup TEXT,
    DeviceProtection TEXT,
    TechSupport TEXT,
    StreamingTV TEXT,
    StreamingMovies TEXT,
    Contract TEXT,
    PaperlessBilling TEXT,
    PaymentMethod TEXT,
    MonthlyCharges NUMERIC,
    TotalCharges VARCHAR(20),
    Churn TEXT
);

DROP TABLE telecom


SELECT * FROM TELECOM


UPDATE telecom
SET TotalCharges = NULL
WHERE TotalCharges = '';





SELECT 
COUNT(*) total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) churned,
ROUND(100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) / COUNT(*),2) churn_rate
FROM telecom


SELECT Contract,
COUNT(*) total,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) churned
FROM telecom
GROUP BY Contract
ORDER BY churned DESC;



SELECT SUM(MonthlyCharges) lost_revenue
FROM telecom
WHERE Churn='Yes';

