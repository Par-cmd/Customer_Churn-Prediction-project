USE customer_churn_analytics;

-- 1. Total customers
SELECT COUNT(*) AS total_customers FROM customers;

-- 2. Churned vs retained customers
SELECT churn, COUNT(*) AS customer_count
FROM customers
GROUP BY churn
ORDER BY churn;

-- 3. Overall churn rate
SELECT ROUND(100.0 * AVG(churn), 2) AS churn_rate_pct
FROM customers;

-- 4. Missing values by field
SELECT
  SUM(customer_id IS NULL OR customer_id = '') AS missing_customer_id,
  SUM(gender IS NULL OR gender = '') AS missing_gender,
  SUM(age IS NULL) AS missing_age,
  SUM(city IS NULL OR city = '') AS missing_city,
  SUM(subscription_type IS NULL OR subscription_type = '') AS missing_subscription_type,
  SUM(signup_date IS NULL) AS missing_signup_date,
  SUM(monthly_income IS NULL) AS missing_monthly_income,
  SUM(tenure_months IS NULL) AS missing_tenure_months,
  SUM(monthly_spend IS NULL) AS missing_monthly_spend,
  SUM(support_calls IS NULL) AS missing_support_calls,
  SUM(late_payments IS NULL) AS missing_late_payments,
  SUM(payment_method IS NULL OR payment_method = '') AS missing_payment_method,
  SUM(churn IS NULL) AS missing_churn
FROM customers;

-- 5. Duplicate customer IDs
SELECT customer_id, COUNT(*) AS occurrences
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 6. Numeric column summary statistics
SELECT
  MIN(age) AS min_age, MAX(age) AS max_age, ROUND(AVG(age), 2) AS avg_age,
  MIN(monthly_income) AS min_income, MAX(monthly_income) AS max_income, ROUND(AVG(monthly_income), 2) AS avg_income,
  MIN(tenure_months) AS min_tenure, MAX(tenure_months) AS max_tenure, ROUND(AVG(tenure_months), 2) AS avg_tenure,
  MIN(monthly_spend) AS min_spend, MAX(monthly_spend) AS max_spend, ROUND(AVG(monthly_spend), 2) AS avg_spend
FROM customers;

-- 7. Customer counts by gender
SELECT gender, COUNT(*) AS customer_count
FROM customers
GROUP BY gender
ORDER BY customer_count DESC;

-- 8. Churn rate by gender
SELECT gender, COUNT(*) AS customers, SUM(churn) AS churned,
       ROUND(100.0 * AVG(churn), 2) AS churn_rate_pct
FROM customers
GROUP BY gender
ORDER BY churn_rate_pct DESC;

-- 9. Customer counts by city
SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
ORDER BY customer_count DESC;

-- 10. Churn rate by city
SELECT city, COUNT(*) AS customers, SUM(churn) AS churned,
       ROUND(100.0 * AVG(churn), 2) AS churn_rate_pct
FROM customers
GROUP BY city
ORDER BY churn_rate_pct DESC;

-- 11. Customer counts by subscription type
SELECT subscription_type, COUNT(*) AS customer_count
FROM customers
GROUP BY subscription_type
ORDER BY customer_count DESC;

-- 12. Churn rate by subscription type
SELECT subscription_type, COUNT(*) AS customers, SUM(churn) AS churned,
       ROUND(100.0 * AVG(churn), 2) AS churn_rate_pct
FROM customers
GROUP BY subscription_type
ORDER BY churn_rate_pct DESC;

-- 13. Churn rate by payment method
SELECT COALESCE(payment_method, 'Missing') AS payment_method,
       COUNT(*) AS customers, SUM(churn) AS churned,
       ROUND(100.0 * AVG(churn), 2) AS churn_rate_pct
FROM customers
GROUP BY COALESCE(payment_method, 'Missing')
ORDER BY churn_rate_pct DESC;

-- 14. Signup counts by year and month
SELECT DATE_FORMAT(signup_date, '%Y-%m') AS signup_month,
       COUNT(*) AS signups
FROM customers
WHERE signup_date IS NOT NULL
GROUP BY DATE_FORMAT(signup_date, '%Y-%m')
ORDER BY signup_month;

-- 15. Churn rate by signup year and month
SELECT DATE_FORMAT(signup_date, '%Y-%m') AS signup_month,
       COUNT(*) AS customers, SUM(churn) AS churned,
       ROUND(100.0 * AVG(churn), 2) AS churn_rate_pct
FROM customers
WHERE signup_date IS NOT NULL
GROUP BY DATE_FORMAT(signup_date, '%Y-%m')
ORDER BY signup_month;

-- 16. Churn rate by age band
SELECT CASE
         WHEN age < 20 THEN 'Under 20'
         WHEN age < 30 THEN '20-29'
         WHEN age < 40 THEN '30-39'
         WHEN age < 50 THEN '40-49'
         ELSE '50+'
       END AS age_band,
       COUNT(*) AS customers, SUM(churn) AS churned,
       ROUND(100.0 * AVG(churn), 2) AS churn_rate_pct
FROM customers
WHERE age IS NOT NULL
GROUP BY age_band
ORDER BY MIN(age);

-- 17. Churn rate by tenure band
SELECT CASE
         WHEN tenure_months < 12 THEN 'Under 1 year'
         WHEN tenure_months < 24 THEN '1-2 years'
         WHEN tenure_months < 48 THEN '2-4 years'
         ELSE '4+ years'
       END AS tenure_band,
       COUNT(*) AS customers, SUM(churn) AS churned,
       ROUND(100.0 * AVG(churn), 2) AS churn_rate_pct
FROM customers
WHERE tenure_months IS NOT NULL
GROUP BY tenure_band
ORDER BY MIN(tenure_months);

-- 18. Average customer metrics by churn status
SELECT churn, COUNT(*) AS customers,
       ROUND(AVG(age), 2) AS avg_age,
       ROUND(AVG(monthly_income), 2) AS avg_income,
       ROUND(AVG(tenure_months), 2) AS avg_tenure_months,
       ROUND(AVG(monthly_spend), 2) AS avg_monthly_spend,
       ROUND(AVG(support_calls), 2) AS avg_support_calls,
       ROUND(AVG(late_payments), 2) AS avg_late_payments
FROM customers
GROUP BY churn;

-- 19. Churn rate by support call count
SELECT support_calls, COUNT(*) AS customers, SUM(churn) AS churned,
       ROUND(100.0 * AVG(churn), 2) AS churn_rate_pct
FROM customers
GROUP BY support_calls
ORDER BY support_calls;

-- 20. Churn rate by late payment count
SELECT late_payments, COUNT(*) AS customers, SUM(churn) AS churned,
       ROUND(100.0 * AVG(churn), 2) AS churn_rate_pct
FROM customers
GROUP BY late_payments
ORDER BY late_payments;

-- 21. Churn rate by support calls and late payments
SELECT support_calls, late_payments, COUNT(*) AS customers,
       ROUND(100.0 * AVG(churn), 2) AS churn_rate_pct
FROM customers
GROUP BY support_calls, late_payments
ORDER BY support_calls, late_payments;

-- 22. Churn rate by subscription type and payment method
SELECT subscription_type, COALESCE(payment_method, 'Missing') AS payment_method,
       COUNT(*) AS customers, ROUND(100.0 * AVG(churn), 2) AS churn_rate_pct
FROM customers
GROUP BY subscription_type, COALESCE(payment_method, 'Missing')
ORDER BY subscription_type, churn_rate_pct DESC;

-- 23. Churn rate by city and subscription type
SELECT city, subscription_type, COUNT(*) AS customers,
       ROUND(100.0 * AVG(churn), 2) AS churn_rate_pct
FROM customers
GROUP BY city, subscription_type
ORDER BY city, churn_rate_pct DESC;

-- 24. Monthly income outliers and negative values
SELECT customer_id, monthly_income, churn
FROM customers
WHERE monthly_income < 0
   OR monthly_income > (SELECT AVG(monthly_income) + 3 * STDDEV_POP(monthly_income)
                        FROM customers WHERE monthly_income IS NOT NULL)
ORDER BY monthly_income;

-- 25. Monthly spend outliers and negative values
SELECT customer_id, monthly_spend, churn
FROM customers
WHERE monthly_spend < 0
   OR monthly_spend > (SELECT AVG(monthly_spend) + 3 * STDDEV_POP(monthly_spend)
                       FROM customers WHERE monthly_spend IS NOT NULL)
ORDER BY monthly_spend;
