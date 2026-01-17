# Accounts Payable Analysis Project

## Project Overview
This project focuses on analyzing the **Accounts Payable (AP)** process using SQL to evaluate financial exposure, payment delays, vendor risk, and operational efficiency.  
The analysis simulates a real-world business environment where invoices, payments, vendors, and employees are tracked and evaluated using **key performance indicators (KPIs)**.

---

## Objective
The main objectives of this project are:
- Assess overall **financial health** of Accounts Payable
- Identify **overdue invoices** and aging risk
- Evaluate **vendor-wise outstanding exposure**
- Analyze **payment efficiency and approval delays**
- Generate **executive-level KPIs** for decision-making

---

## Tools & Technologies Used
- **MySQL** – Relational database for storing and managing AP data
- **SQL** – Used for querying, joins, aggregations, CASE logic, and KPI calculations
- **MySQL Workbench** – GUI tool for writing, executing, and validating SQL queries
- **VS Code** – Used for project organization and documentation

---

## Data Model
The project uses a relational schema including:
- **vendors** – Vendor master data
- **invoices** – Invoice details with due dates and amounts
- **payments** – Payment transactions linked to invoices
- **employees** – Employee details for approval workflow
- **invoice_approvals** – Invoice approval tracking

Primary and foreign keys are used to represent real business relationships.

---

## Data Preparation & Assumptions
To enable realistic aging and risk analysis:
- Invoice **due dates were intentionally adjusted using SQL UPDATE statements**
- This helped simulate:
  - Not-due invoices
  - 1–30 days overdue
  - 31–45 days overdue
  - 60+ days overdue

This mirrors real-world analytical scenarios where data is transformed for insight generation.

---

## Key Analysis & KPIs

### 1. Financial Health KPIs
- Total invoice amount
- Total paid amount
- Total outstanding amount

### 2. Risk & Invoice Aging KPIs
- Invoice aging buckets (Not Due, 1–30, 31–45, 46–60, 60+ days)
- Overdue invoice amount
- Percentage of overdue invoices

### 3. Operational Efficiency KPIs
- Average days past due
- Maximum delay in invoice payment
- Count of invoices delayed beyond SLA

### 4. Vendor Performance KPIs
- Vendor-wise invoice count
- Vendor-wise overdue exposure
- Identification of high-risk vendors

---

## Project Structure
Accounts_Payable_Analysis/
│
├── schema/ → Table creation scripts
├── data/ → Sample data insertion scripts
├── queries/ → KPI and analysis SQL queries
├── insights/ → Business findings
└── README.md → Project documentation

---

## Business Value
This analysis enables:
- Improved **payment prioritization**
- Better **cash flow visibility**
- Identification of **vendor risk concentration**
- Data-driven **management decision-making**

---

## Conclusion
This project demonstrates end-to-end SQL analytics capabilities, covering data modeling, transformation, KPI generation, and business interpretation aligned with real-world finance and Accounts Payable operations.
