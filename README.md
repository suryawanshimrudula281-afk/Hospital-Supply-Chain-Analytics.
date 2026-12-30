# 🏥 Hospital Supply Chain & Operations Analytics (Excel | MySQL | Power BI)

## 📌 Project Overview
Healthcare supply chains require balancing life-critical medical stock availability against capital tied up in excess inventory, while aligning hospital staffing and budgets with patient demand. Using the **Hospital Supply Chain Dataset** (5 relational tables across inventory, vendors, financial expenses, staffing, and patient admissions), this end-to-end analytics project identifies lead-time stockout risks, evaluates vendor reliability, and links department workload to hospital expenditure.

---

## 🛠️ Tech Stack & Analytical Workflow
* **Microsoft Excel:** Data auditing, standardizing column headers to `snake_case`, formatting dates (`YYYY-MM-DD`), deduplication, and preliminary inventory checks.
* **MySQL:** Relational schema setup, multi-table `LEFT JOIN`s, Common Table Expressions (CTEs), `CASE` conditional risk categorization, `DATEDIFF` calculations, and window functions.
* **Microsoft Power BI:** Star Schema data modeling (`Date_Table` + 5 relational tables), 15+ custom DAX measures (`CALCULATE`, `AVERAGEX`, `DATEDIFF`, `EDATE`), calculated risk columns, conditional formatting, and a 2-page interactive executive dashboard.

---

## 🗂️ Dataset Architecture (5 Relational Tables)
1. **`inventory_data1`**: Daily stock levels (`currentstock`), minimum required thresholds (`minrequired`), storage capacity (`maxcapacity`), unit costs, daily consumption (`avgusageperday`), and restock lead times (`restockleadtime`).
2. **`vendor_data1`**: Supplier profiles, supplied items, average delivery lead times (`avgleadtimedays`), unit prices, and order/delivery schedules.
3. **`financial_data1`**: Hospital expense ledger categorized by spend type (`expense_category`) and transaction date.
4. **`staff_data1`**: Shift logs, staff roles (`stafftype`), unit assignments (`currentassignment`), hours worked, patients assigned, and overtime hours.
5. **`patient_data1`**: Patient admission and discharge dates alongside medical supplies consumed.

---

## 📊 Key Analytical Findings & KPIs
* **Lead-Time Stockout Risk:** Engineered a dynamic risk metric comparing `Days of Supply Left` (`currentstock / avgusageperday`) against vendor `restockleadtime`, flagging **10 critical items** that will run out before a restock shipment arrives—despite an overall **74.76% storage capacity utilization**.
* **Vendor Performance:** Benchmarked suppliers across lead time and cost per item, identifying high-lead-time vendors holding significant shares of total inventory valuation (**₹12.87bn cumulative snapshot value**).
* **Staffing & Operational Pressure:** Quantified a **20.55% staff overtime rate** across hospital units alongside an **average patient length of stay of 2.99 days**, pinpointing specific high-load departments driving overtime hours.
* **Financial Cost Drivers:** Tracked **₹12.36M in hospital expenditure**, breaking down monthly spending trends and category shares across medical supplies, staffing, and equipment.

---

## 💡 Actionable Business Recommendations
1. **Lead-Time-Adjusted Reorder Triggers:** Replace static `minrequired` reorder alerts with dynamic thresholds (`avgusageperday × restockleadtime + safety_buffer`) for the 10 flagged critical items to eliminate mid-transit stockouts.
2. **Vendor SLA Optimization:** Shift secondary order volume away from high-lead-time suppliers toward faster, cost-competitive vendors, and enforce stricter delivery Service Level Agreements (SLAs).
3. **Data-Driven Shift Rostering:** Rebalance staff schedules in high-overtime clinical units during peak patient admission months to reduce overtime expenses and burnout.

---

## 🖼️ Executive Dashboard Preview

### Page 1: Supply Chain & Inventory Health
![Supply Chain & Inventory Dashboard](page1_supply_chain.png)

### Page 2: Hospital Operations, Staffing & Financial Spend
![Operations & Spend Dashboard](page2_operations_spend.png)

---

## 📁 Repository Files
* `hospital_supply_chain.sql` — MySQL queries for exploratory analysis, joins, CTEs, and KPI validation
* `Hospital_Supply_Chain_Analysis.pbix` — Interactive 2-page Power BI dashboard file
* `page1_supply_chain.png` & `page2_operations_spend.png` — High-resolution dashboard screenshots
