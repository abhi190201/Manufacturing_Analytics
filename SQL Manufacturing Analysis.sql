-- ==========================================
-- 1. DATABASE AND TABLE STRUCTURE SETUP
-- ==========================================
CREATE DATABASE IF NOT EXISTS manfac;
USE manfac;

DROP TABLE IF EXISTS manufacturing_data;

CREATE TABLE manufacturing_data (
    buyer VARCHAR(255),
    cust_code VARCHAR(100),
    cust_name VARCHAR(255),
    delivery_period VARCHAR(100),
    department_name VARCHAR(255),
    doc_date DATETIME,
    emp_name VARCHAR(255),
    machine_name VARCHAR(255),
    manufactured_qty INT,
    processed_qty INT,
    produced_qty INT,
    rejected_qty INT
);

-- ==========================================
-- 2. KEY PERFORMANCE INDICATORS (KPIs)
-- ==========================================

-- KPI 1: Total Manufactured Quantity (Millions)
SELECT CONCAT(ROUND(SUM(manufactured_qty)/1000000, 2), 'M') AS total_manufactured
FROM manufacturing_data;

-- KPI 2: Total Processed Quantity (Millions)
SELECT CONCAT(ROUND(SUM(processed_qty)/1000000, 2), 'M') AS total_processed
FROM manufacturing_data;

-- KPI 3: Total Rejected Quantity (Millions)
SELECT CONCAT(ROUND(SUM(rejected_qty)/1000000, 2), 'M') AS total_rejected
FROM manufacturing_data;

-- KPI 4: Overall Wastage Percentage
SELECT 
    CONCAT(ROUND((SUM(rejected_qty) / SUM(produced_qty)) * 100, 2), '%') AS wastage_percentage
FROM manufacturing_data 
WHERE produced_qty > 0;

-- ==========================================
-- 3. DETAILED ANALYTICS REPORTS
-- ==========================================

-- Report 1: Employee Production Ranking
SELECT 
    emp_name, 
    CONCAT(ROUND(SUM(produced_qty)/1000000, 2), 'M') AS produced_m, 
    ROW_NUMBER() OVER (ORDER BY SUM(produced_qty) DESC) AS `rank` 
FROM manufacturing_data 
GROUP BY emp_name;

-- Report 2: Machine Rejection Analysis (Top 10)
SELECT 
    machine_name, 
    SUM(rejected_qty) AS total_rejections
FROM manufacturing_data 
GROUP BY machine_name 
ORDER BY total_rejections DESC 
LIMIT 10;

-- Report 3: Production Trend (By Date)
SELECT 
    DATE(doc_date) AS production_date, 
    SUM(produced_qty) AS daily_produced, 
    SUM(rejected_qty) AS daily_rejected
FROM manufacturing_data 
GROUP BY production_date 
ORDER BY production_date ASC;

-- Report 4: Department Wise Performance
SELECT 
    department_name, 
    SUM(manufactured_qty) AS total_manufactured,
    SUM(rejected_qty) AS total_rejected,
    ROUND((SUM(rejected_qty)/SUM(manufactured_qty))*100, 2) AS dept_waste_pct
FROM manufacturing_data 
GROUP BY department_name;