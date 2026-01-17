/*
Invoice Aging KPI Summary
Purpose:
- Measure overall overdue exposure
- Used by AP managers for risk monitoring
*/

SELECT
    COUNT(*) AS total_invoices,

    SUM(invoice_amount) AS total_invoice_amount,

    -- Overdue invoices count
    SUM(
        CASE
            WHEN DATEDIFF(CURDATE(), due_date) > 0 THEN 1
            ELSE 0
        END
    ) AS overdue_invoice_count,

    -- Overdue invoice amount
    SUM(
        CASE
            WHEN DATEDIFF(CURDATE(), due_date) > 0 THEN invoice_amount
            ELSE 0
        END
    ) AS overdue_invoice_amount,

    -- Percentage of overdue invoices
    ROUND(
        SUM(
            CASE
                WHEN DATEDIFF(CURDATE(), due_date) > 0 THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS overdue_invoice_percentage,

    -- Percentage of overdue amount
    ROUND(
        SUM(
            CASE
                WHEN DATEDIFF(CURDATE(), due_date) > 0 THEN invoice_amount
                ELSE 0
            END
        ) * 100.0 / SUM(invoice_amount),
        2
    ) AS overdue_amount_percentage

FROM invoices;
