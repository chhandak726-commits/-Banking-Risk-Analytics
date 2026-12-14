-- ==========================================
-- BANKING RISK ANALYTICS PROJECT
-- SQL ANALYSIS QUERIES
-- Author: Chhandak Das
-- Database: banking_risk_analytics
-- ==========================================

USE banking_risk_analytics;


-- 1. Total Customer Records
SELECT COUNT(*) AS total_customer_records
FROM banking_clients;


-- 2. Unique Client IDs
SELECT COUNT(DISTINCT client_id) AS unique_client_ids
FROM banking_clients;


-- 3. Total Bank Loans
SELECT SUM(bank_loans) AS total_bank_loans
FROM banking_clients;


-- 4. Total Bank Deposits
SELECT SUM(bank_deposits) AS total_bank_deposits
FROM banking_clients;


-- 5. Loan-to-Deposit Ratio
SELECT
    ROUND(
        SUM(bank_loans) / NULLIF(SUM(bank_deposits), 0) * 100,
        1
    ) AS loan_to_deposit_ratio_percentage
FROM banking_clients;


-- 6. Average Customer Age
SELECT ROUND(AVG(age), 2) AS average_customer_age
FROM banking_clients;


-- 7. Average Risk Weighting
SELECT ROUND(AVG(risk_weighting), 2) AS average_risk_weighting
FROM banking_clients;


-- 8. Customer Distribution by Risk Weighting
SELECT
    risk_weighting,
    COUNT(*) AS total_customers
FROM banking_clients
GROUP BY risk_weighting
ORDER BY risk_weighting;


-- 9. Loan Exposure by Risk Weighting
SELECT
    risk_weighting,
    COUNT(*) AS total_records,
    SUM(bank_loans) AS total_bank_loans
FROM banking_clients
GROUP BY risk_weighting
ORDER BY risk_weighting;


-- 10. Customer Distribution by Age Group
SELECT
    age_group,
    COUNT(*) AS total_customers
FROM banking_clients
GROUP BY age_group
ORDER BY age_group;


-- 11. Customer Distribution by Gender
SELECT
    g.gender,
    COUNT(*) AS total_customers
FROM banking_clients bc
JOIN gender g
    ON bc.genderid = g.genderid
GROUP BY g.gender;


-- 12. Customer Distribution by Banking Relationship
SELECT
    br.banking_relationship,
    COUNT(*) AS total_customers
FROM banking_clients bc
JOIN banking_relationships br
    ON bc.brid = br.brid
GROUP BY br.banking_relationship;


-- 13. Occupation-wise Risk Analysis
SELECT
    occupation,
    risk_weighting,
    COUNT(*) AS total_records,
    SUM(bank_loans) AS total_bank_loans
FROM banking_clients
GROUP BY occupation, risk_weighting
ORDER BY occupation, risk_weighting;


-- 14. Average Income and Bank Loans by Occupation
SELECT
    occupation,
    ROUND(AVG(estimated_income), 2) AS average_income,
    SUM(bank_loans) AS total_bank_loans
FROM banking_clients
GROUP BY occupation
ORDER BY average_income DESC;


-- 15. Average Income and Deposits by Age Group
SELECT
    age_group,
    ROUND(AVG(estimated_income), 2) AS average_income,
    ROUND(AVG(bank_deposits), 2) AS average_bank_deposits
FROM banking_clients
GROUP BY age_group
ORDER BY age_group;


-- 16. Duplicate Client ID Analysis
SELECT
    client_id,
    COUNT(*) AS record_count
FROM banking_clients
GROUP BY client_id
HAVING COUNT(*) > 1
ORDER BY record_count DESC;