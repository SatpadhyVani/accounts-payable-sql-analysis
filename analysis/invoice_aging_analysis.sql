/*
Invoice Aging Bucket Analysis
Purpose:
- Categorize invoices into aging buckets based on due_date
- Used by Accounts Payable teams to monitor overdue risk
*/

SELECT
    CASE
        WHEN DATEDIFF(CURDATE(), due_date) < 0 THEN 'Not Due'
        WHEN DATEDIFF(CURDATE(), due_date) BETWEEN 0 AND 30 THEN '0–30 Days'
        WHEN DATEDIFF(CURDATE(), due_date) BETWEEN 31 AND 45 THEN '31–45 Days'
        WHEN DATEDIFF(CURDATE(), due_date) BETWEEN 46 AND 60 THEN '46–60 Days'
        ELSE '60+ Days'
    END AS aging_bucket,
    COUNT(*) AS invoice_count,
    SUM(invoice_amount) AS total_invoice_amount
FROM invoices
GROUP BY aging_bucket
ORDER BY
    CASE aging_bucket
        WHEN 'Not Due' THEN 1
        WHEN '0–30 Days' THEN 2
        WHEN '31–45 Days' THEN 3
        WHEN '46–60 Days' THEN 4
        ELSE 5
    END;
