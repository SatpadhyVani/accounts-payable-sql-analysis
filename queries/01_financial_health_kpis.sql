-- Financial Health KPIs
-- Objective: Measure invoice exposure and payment coverage

-- KPI 1: Total Invoice Amount
SELECT SUM(invoice_amount) AS total_invoice_amount
FROM invoices;

-- KPI 2: Total Paid Amount
SELECT SUM(paid_amount) AS total_paid_amount
FROM payments;

-- KPI 3: Total Outstanding Amount
SELECT 
    SUM(i.invoice_amount) - COALESCE(SUM(p.paid_amount), 0) AS total_outstanding_amount
FROM invoices i
LEFT JOIN payments p
    ON i.invoice_id = p.invoice_id;

-- KPI 4: Outstanding Amount by Vendor
SELECT 
    v.vendor_id,
    v.vendor_name,
    SUM(i.invoice_amount) - COALESCE(SUM(p.paid_amount), 0) AS outstanding_amount
FROM vendors v
JOIN invoices i
    ON v.vendor_id = i.vendor_id
LEFT JOIN payments p
    ON i.invoice_id = p.invoice_id
GROUP BY v.vendor_id, v.vendor_name
ORDER BY outstanding_amount DESC;
