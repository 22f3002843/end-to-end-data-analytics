# Retail Sales & Profit Analysis (2009–2012)

An end-to-end **Data Analytics & Business Intelligence** project analyzing **~8,400 retail transactions** across **48 months (January 2009 – December 2012)**. Using **Excel**, **MySQL**, and **Power BI**, this project transforms raw transactional data into executive KPIs, answers five core business questions, uncovers a critical margin leak in Furniture, and delivers an actionable profit-recovery roadmap.

---

## Project Impact (Laszlo Bock XYZ Formula)

* **Identified a ~$52K-per-point profit opportunity** as measured by uncovering a **2.3% profit margin** in Furniture (**34.7%** of sales, only **7.7%** of profit) compared to **~14%–15%** in other categories, by conducting multi-dimensional pivot and margin-contribution analysis in **Excel**.
* **Delivered 100% visibility into ~$14.92M in revenue and ~$1.52M in profit (10.2% margin)** across **5,496 orders**, by cleaning and standardizing **21 data fields** in **Excel** and building an interactive **Power BI** executive dashboard.
* **Pinpointed a 18.6% (~$2.78M) CRM data-capture gap** and validated **63.7%** regional revenue concentration across the top 3 regions, by writing aggregation and time-series queries in **MySQL**.

---

## Headline KPIs

| Metric | Value | Notes |
| :--- | :--- | :--- |
| **Total Sales** | **~$14.92M** | Across 48 months (2009–2012) |
| **Total Profit** | **~$1.52M** | **10.2%** overall profit margin |
| **Total Orders** | **5,496** | Avg. **~$2,714** per order |
| **Average Discount** | **5.0%** | Modest discounting overall |
| **Total Shipping Cost** | **~$108K** | **0.7%** of total sales |

---

## Business Questions & Key Findings

1. **Which region generates the highest sales?**
   * **West** leads with **~$3.60M (24.1%)**, followed by **Ontario (~$3.06M | 20.5%)** and **Prairie (~$2.84M | 19.0%)**. Together, these top 3 regions drive **63.7%** of total revenue, while Northern territories contribute **12.7%** combined (Nunavut at **0.8%**).
2. **Which product category is the most profitable?**
   * **Technology** is #1, generating **~$886K in profit (58.2% of total profit)** at a **14.8% margin** on **~$5.98M** in sales. **Office Supplies** follows with **~$518K profit (13.8% margin)**. Together, they produce **92.3%** of total profit from **65.3%** of sales.
3. **Which individual products generate the highest revenue?**
   * **Global Troy Executive Leather Low-Back Tilter** ranks #1 at **~$276K (~1.9% of total sales)**. The top 10 products total **~$1.78M (12.0% of sales)**, showing a well-diversified catalog led by copiers/printers (5 of top 10) and furniture (3 of top 10).
4. **Which customer segment contributes the highest total profit?**
   * **Corporate** drives **~$600K in profit (39.4% of total profit)**—nearly double any other segment. Home Office (**~20.9%**), Small Business (**~20.7%**), and Consumer (**~18.9%**) split the remainder evenly.
5. **What is the monthly & yearly sales trend?**
   * Monthly sales average **~$311K** with no consistent seasonal pattern—peaking in **Sep 2010 (~$463K)** and **Apr 2009 (~$439K)**, and dipping in **Aug 2012 (~$183K)**. Annually, sales dropped from **~$4.21M (2009)** to **~$3.55M (2010, -15.7%)** and **~$3.44M (2011, -3.2%)**, before recovering **+8.2%** to **~$3.72M in 2012** (still **11.6%** below 2009).

---

## Strategic Insights & Recommendations

### Core Insights
* **Furniture Margin Leak:** Despite generating **34.7% (~$5.18M)** of revenue, Furniture yields only **~$117K in profit (2.3% margin)**. Low average discounts (**5.0%**) and shipping (**0.7%**) do not explain this alone, pointing to SKU-level pricing or supplier cost issues.
* **Order Priority & Data Gap:** All priority tiers perform similarly (**18.3%–22.0%** of sales), but **18.6% (~$2.78M)** of sales are tagged `"Not Specified"`.

### Prioritized Action Plan
1. **Fix Furniture Margins (Priority 1):** Audit Furniture pricing, supplier/delivery costs, and loss-making SKUs (every **1%** margin lift adds **~$52K** in profit).
2. **Protect Technology Stars (Priority 2):** Maintain inventory for top copiers, printers, and videoconferencing units and introduce product bundles.
3. **Expand Corporate Accounts (Priority 3):** Strengthen Corporate account management (**39.4%** profit share) with repeat-order incentives; review Consumer pricing.
4. **Optimize Regional Spend (Priority 4):** Defend West, Ontario, and Prairie; test targeted campaigns in Quebec (**10.1%**) and Atlantic (**13.5%**); review Northern cost-to-serve.
5. **Investigate Demand Swings (Priority 5):** Analyze **Sep 2010** (peak) and **Aug 2012** (trough) for bulk orders, promotions, or stockouts to improve forecasting.
6. **Enforce Data Governance (Priority 6):** Make `Order Priority` a mandatory field at order entry to eliminate the **18.6%** `"Not Specified"` gap.

---

## Tools & Workflow

| Stage | Tool | Key Activities |
| :--- | :--- | :--- |
| **1. Data Cleaning** | **Microsoft Excel** | Removed duplicates, handled missing values, standardized `Order Date` & `Ship Date`, formatted numeric/currency fields |
| **2. Data & Business Analysis** | **Excel & MySQL** | Built KPI summaries, multi-dimensional Pivot Tables, and SQL queries (`GROUP BY`, `DATE_FORMAT`, `ROUND`) |
| **3. Visualization** | **Power BI** | Designed an interactive 1-page dashboard with KPI cards, regional/category/segment charts, area trend, and slicers |

---

## Repository Structure

```text
├── Cleaned data.xlsx                              # Cleaned & standardized dataset (~8,400 rows, 21 columns)
├── Project-01 Retail Sales & Profit Analysis.xlsx # Master workbook (Raw, Cleaned, KPIs, Pivot Analysis, Q&A, Insights)
├── Retail Analysis.sql                            # MySQL queries answering the 5 core business questions
├── Dashboard-Retail.pbix                          # Interactive Power BI executive dashboard
├── Project 1– Retail Sales & Profit Analysis Docx.docx # Project requirements & scope document
└── README.md                                      # Project documentation
```

