--Query 1: Critical Inventory & Stockout Risk
SELECT 
    i.item_id,
    i.item_name,
    i.item_type,
    v.vendor_name,
    i.current_stock,
    i.min_required,
    i.avg_usage_per_day,
    i.restock_lead_time,
    ROUND(i.current_stock / NULLIF(i.avg_usage_per_day, 0), 1) AS days_of_supply_left,
    CASE 
        WHEN i.current_stock = 0 THEN 'Out of Stock'
        WHEN (i.current_stock / NULLIF(i.avg_usage_per_day, 0)) < i.restock_lead_time THEN 'Critical - Runs Out Before Restock'
        WHEN i.current_stock <= i.min_required THEN 'Low Stock - Reorder'
        ELSE 'Healthy'
    END AS calculated_risk_status,
    i.inventory_value
FROM inventory_data1 i
LEFT JOIN vendor_data1 v ON i.vendor_id = v.vendor_id
ORDER BY days_of_supply_left ASC;

--Query 2:Vendor Lead Time & Cost Comparison (vendor_data1 + inventory_data1)
SELECT 
    v.vendor_id,
    v.vendor_name,
    v.item_supplied,
    v.avg_lead_time_days,
    v.cost_per_item,
    v.last_order_date,
    v.next_delivery_date,
    COUNT(DISTINCT i.item_id) AS active_skus,
    ROUND(SUM(i.inventory_value), 2) AS total_stock_value
FROM vendor_data1 v
LEFT JOIN inventory_data1 i ON v.vendor_id = i.vendor_id
GROUP BY 
    v.vendor_id, v.vendor_name, v.item_supplied, 
    v.avg_lead_time_days, v.cost_per_item, v.last_order_date, v.next_delivery_date
ORDER BY v.avg_lead_time_days ASC;

--Query 3: Staff Workload, Overtime & Patient Ratio (staff_data1)
SELECT 
    current_assignment AS department,
    staff_type,
    COUNT(DISTINCT staff_id) AS unique_staff,
    COUNT(*) AS total_shifts,
    ROUND(SUM(hours_worked), 1) AS total_hours_worked,
    ROUND(SUM(overtime_hours), 1) AS total_overtime_hours,
    ROUND(SUM(overtime_hours) * 100.0 / NULLIF(SUM(hours_worked), 0), 2) AS overtime_pct,
    ROUND(AVG(patients_assigned), 1) AS avg_patients_per_shift
FROM staff_data1
GROUP BY current_assignment, staff_type
ORDER BY overtime_pct DESC, avg_patients_per_shift DESC;

Query 4: Patient Length of Stay & Supply Consumption (patient_data1)
SELECT 
    DATE_FORMAT(admission_date, '%Y-%m') AS admission_month,
    COUNT(DISTINCT patient_id) AS total_admissions,
    ROUND(AVG(DATEDIFF(discharge_date, admission_date)), 1) AS avg_length_of_stay_days,
    supplies_used,
    COUNT(*) AS supply_usage_frequency
FROM patient_data1
WHERE discharge_date IS NOT NULL
GROUP BY DATE_FORMAT(admission_date, '%Y-%m'), supplies_used
ORDER BY admission_month, supply_usage_frequency DESC;

Query 5: Hospital Expense Breakdown & Monthly Trend (financial_data1)
SELECT 
    DATE_FORMAT(date, '%Y-%m') AS expense_month,
    expense_category,
    COUNT(*) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_spend,
    ROUND(SUM(amount) * 100.0 / SUM(SUM(amount)) OVER(PARTITION BY DATE_FORMAT(date, '%Y-%m')), 2) AS monthly_share_pct
FROM financial_data1
GROUP BY DATE_FORMAT(date, '%Y-%m'), expense_category
ORDER BY expense_month, total_spend DESC;