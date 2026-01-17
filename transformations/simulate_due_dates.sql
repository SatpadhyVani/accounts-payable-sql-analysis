-- Purpose:
-- Simulate realistic invoice aging scenarios
-- by modifying due dates across different invoices
-- to enable multi-bucket aging analysis.

-- Not Due invoices (future due dates)
UPDATE invoices
SET due_date = CURDATE() + INTERVAL 10 DAY
WHERE invoice_id IN (1,2,3,4);

-- 1–30 Days overdue
UPDATE invoices
SET due_date = CURDATE() - INTERVAL 15 DAY
WHERE invoice_id IN (5,6,7,8);

-- 31–45 Days overdue
UPDATE invoices
SET due_date = CURDATE() - INTERVAL 40 DAY
WHERE invoice_id IN (9,10,11);

-- 60+ Days overdue
UPDATE invoices
SET due_date = CURDATE() - INTERVAL 75 DAY
WHERE invoice_id IN (12,13,14,15);
