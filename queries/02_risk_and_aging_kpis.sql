-- Risk & Aging KPIs
-- Objective: Identify overdue exposure and aging risk

-- KPI 5: Total Overdue Invoice Amount
SELECT 
    SUM(invoice_amount) AS overdue_amount
FROM invoices
WHERE due_date < CURDATE();

-- KPI 6: Invoice Aging Buckets
SELECT
    CASE
        WHEN DATEDIFF(CURDATE(), due_date) <= 0 THEN 'Not Due'
        WHEN DATEDIFF(CURDATE(), due_date) BETWEEN 1 AND 30 THEN '1–30 Days'
        WHEN DATEDIFF(CURDATE(), due_date) BETWEEN 31 AND 60 THEN '31–60 Days'
        ELSE '60+ Days'
    END AS aging_bucket,
    COUNT(*) AS invoice_count,
    SUM(invoice_amount) AS total_amount
FROM invoices
GROUP BY aging_bucket
ORDER BY aging_bucket;

-- KPI 7: Percentage of Overdue Invoices
SELECT 
    ROUND(
        SUM(CASE WHEN due_date < CURDATE() THEN 1 ELSE 0 END) * 100.0 
        / COUNT(*),
        2
    ) AS overdue_invoice_percentage
FROM invoices;
