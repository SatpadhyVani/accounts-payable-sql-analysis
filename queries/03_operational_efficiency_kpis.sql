-- Operational Efficiency KPIs
-- Objective: Measure delays and process efficiency in Accounts Payable

-- KPI 1: Average Days Past Due
SELECT
    ROUND(AVG(DATEDIFF(CURDATE(), due_date)), 2) AS avg_days_past_due
FROM invoices
WHERE DATEDIFF(CURDATE(), due_date) > 0;


-- KPI 2: Maximum Days Past Due
SELECT
    MAX(DATEDIFF(CURDATE(), due_date)) AS max_days_past_due
FROM invoices;


-- KPI 3: Count of Invoices Delayed More Than 30 Days
SELECT
    COUNT(*) AS invoices_delayed_over_30_days
FROM invoices
WHERE DATEDIFF(CURDATE(), due_date) > 30;
