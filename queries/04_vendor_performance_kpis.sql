-- Vendor Performance KPIs
-- Objective: Identify vendors contributing to overdue risk

-- KPI 1: Vendor-wise Outstanding Amount
SELECT
    v.vendor_id,
    v.vendor_name,
    SUM(i.invoice_amount) AS total_invoice_amount,
    SUM(
        CASE
            WHEN DATEDIFF(CURDATE(), i.due_date) > 0 THEN i.invoice_amount
            ELSE 0
        END
    ) AS overdue_amount
FROM vendors v
JOIN invoices i
    ON v.vendor_id = i.vendor_id
GROUP BY v.vendor_id, v.vendor_name
ORDER BY overdue_amount DESC;


-- KPI 2: Vendor-wise Invoice Count
SELECT
    v.vendor_name,
    COUNT(i.invoice_id) AS invoice_count
FROM vendors v
JOIN invoices i
    ON v.vendor_id = i.vendor_id
GROUP BY v.vendor_name
ORDER BY invoice_count DESC;
