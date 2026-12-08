# Supply Chain & Inventory Performance Analysis

An end-to-end **Supply Chain & Inventory Analytics** project built with **Microsoft Excel**, **MySQL**, and **Power BI**. This project analyzes **~15,000 order records** across **4 product categories**, **10 core products**, **5 suppliers**, and **5 warehouse locations** to evaluate inventory health, sales velocity, supplier reliability, delivery delays, and product profitability—turning raw operational data into actionable business recommendations.

---

## Project Impact (Laszlo Bock XYZ Format)

- **Identified & quantified inventory capital misallocation** across ~15,000 SKUs, uncovering **~₹396 Cr (~₹3.96B)** in tied-up stock capital and **~34% (~1.26M units)** sitting in slow-moving inventory while **~20%** of orders fell below reorder levels, by performing Excel data cleaning, SQL `NTILE(3)` velocity segmentation, and stock-to-sales ratio modeling.
- **Pinpointed high-risk stockouts and overstock hotspots**—including **~22%** understock risk in Tablets, **~21%** in Cameras, and **~43%** overstock rates in Mixers and Watches—by building automated Excel status flags (`Stock Available` vs. `Below Reorder Level`) and running MySQL threshold queries (`< reorder_level` and `> 3 * reorder_level`).
- **Evaluated supplier profitability and logistics bottlenecks** across **5 suppliers** and **5 warehouses**, revealing a **~100% delayed-order flag** averaging **~5.5 days** shipping time and identifying top profit driver **Supplier E (~₹126M profit)** vs. fastest shipper **Supplier C (~5.4 days, ~23% avg margin)**, by developing a MySQL Supplier Performance Scorecard and Power BI visual analytics.
- **Uncovered a critical revenue-margin growth opportunity**, showing that top **~33% fast-moving SKUs** generate **~56% of total revenue (~₹1.74B)** while **Shoes** delivers the highest profit margin (**~20.4%**) despite the lowest total profit (**~₹58M**), by executing product- and category-level profitability aggregations in SQL and Excel.
- **Delivered an executive decision-making suite**—a cleaned 19-column dataset, a multi-query SQL analysis script, a 7-point operational action plan, and an interactive Power BI dashboard—enabling leadership to prioritize urgent purchase orders, rebalance warehouse stock (e.g., from Bangalore), and audit delivery-delay tracking logic.

---

## Tech Stack & Tools

| Tool | Role in Project |
| :--- | :--- |
| **Microsoft Excel** | Raw data cleaning, date & numeric standardization, feature engineering (`Revenue`, `Total Profit`, `Profit_Margin%`, `Stock Status`, `Delivery_Delay`), exploratory analysis, and business insight synthesis |
| **MySQL** | Structured business-question analysis, `NTILE(3)` velocity tiering, supplier & warehouse scorecards, overstock/understock risk queries, and delay-impact evaluation |
| **Microsoft Power BI** | Interactive executive dashboard (`Sales & Inventory Performance`) with dynamic filters for Category, Warehouse, Supplier, Stock Status, and Time |

---

## Repository Structure

```text
├── Project-03 supply_chain_inventory.xlsx   # Raw data, Cleaned Data, Data Analysis, Business Insights & Q&A, Short Summary
├── Supply_chain_Analysis.sql                # MySQL queries for inventory health, velocity tiers, supplier scorecard, delays & 5 business questions
├── Sales performance DASHBOARD.pbix         # Interactive Power BI dashboard source file
├── Sales performance DASHBOARD.pdf          # Exported PDF snapshot of the Power BI dashboard
├── DOC_P3.pdf                               # Project specification & workflow documentation
├── Supply_chain_inventory_project Doc.docx  # Supporting project documentation
└── README.md                                # Project documentation & findings summary
```

---

## Dataset Overview & Data Cleaning

- **Scale:** **~15,000 records** covering **4 categories** (*Fashion, Home Appliances, Electronics, Sports*), **10 products** (*Camera, Laptop, Mixer, Tablet, Phone, Fan, Watch, AC, TV, Shoes*), **5 suppliers** (*Supplier A–E*), and **5 warehouses** (*Bangalore, Chennai, Mumbai, Hyderabad, Delhi*).
- **Raw Attributes (13 columns):** `Product_ID`, `Product_Name`, `Category`, `Supplier_Name`, `Order_Date`, `Delivery_Date`, `Stock_Quantity`, `Reorder_Level`, `Units_Sold`, `Purchase_Cost`, `Selling_Price`, `Warehouse_Location`, `Shipping_Time_Days`.

### Cleaning & Feature Engineering Pipeline
1. **Deduplication & Missing Values:** Checked and removed duplicate records and handled missing entries across all ~15K rows.
2. **Type Standardization:** Formatted `Order_Date` and `Delivery_Date` consistently and enforced numeric formatting on cost, price, and quantity fields.
3. **Data Validation:** Verified `Stock_Quantity` and `Units_Sold` for negative or anomalous values.
4. **Feature Engineering (6 derived columns):**
   - `Revenue` = `Units_Sold × Selling_Price`
   - `Profit Per Unit` = `Selling_Price − Purchase_Cost`
   - `Total Profit` = `Profit Per Unit × Units_Sold`
   - `Profit_Margin%` = `Total Profit / Revenue`
   - `Stock Status` = `Stock Available` vs. `Below Reorder Level`
   - `Delivery_Delay` = Calculated shipping/delay metric

---

## Executive KPI Snapshot (Approximate)

| Metric | Approximate Value |
| :--- | :--- |
| **Total Orders Analyzed** | **~15,000** |
| **Total Revenue** | **~₹3.1B** (~₹308 Cr) |
| **Total Profit** | **~₹613M** (~20% overall margin) |
| **Total Units Sold** | **~2.2M units** |
| **Total Stock Available** | **~3.8M units** (**~1.7x** stock-to-sales ratio) |
| **Capital Tied Up in Stock** | **~₹3.96B** (~₹396 Cr) |
| **Average Shipping Time** | **~5.5 days** (range: 1–10 days; mode: ~2 days) |
| **Inventory Status Split** | **~80%** Stock Available (~12K orders) vs. **~20%** Below Reorder Level (~3K orders) |

---

## Key Analytical Findings

### 1. Inventory Health: Overstock vs. Understock
- **Overstock Hotspots:** **Electronics** is the most overstocked category, and **Bangalore** holds the largest volume of excess stock. **Mixer (~43%)** and **Watch (~43%)** have the highest overstock rates, while top slow-moving overstocked TV and Laptop SKUs lock up **~₹29L+** in trapped capital. **Camera** carries the highest single-item tied-up capital (**~₹10L**).
- **Understock / Stockout Risks:** **~20%** of all orders (~3K SKUs) sit below reorder level. **Tablet (~22%)** and **Camera (~21%)** face the highest understock risk, with critical Phone and Tablet SKUs dropping to **~11 units** remaining against **~300 units sold**.

### 2. Sales Velocity Mismatch (Fast vs. Slow Movers)
Using SQL `NTILE(3)` segmentation across all ~15,000 SKUs:
- **Fast-Moving Tier (Top ~33% / ~5K SKUs):** Sales of **~197–300 units** (avg **~249**). Drives **~56% of total revenue (~₹1.74B)** and **~56% of total profit (~₹344M)**. Top sellers: **Camera (~240K units)**, **Laptop (~228K)**, and **Mixer (~227K)**.
- **Slow-Moving Tier (Bottom ~33% / ~5K SKUs):** Sales of **~0–98 units** (avg **~49**). Generates over **5x less revenue** than fast movers, yet holds **~34% of all remaining stock (~1.26M unsold units)**—the highest share of any tier. Lowest sellers: **Shoes (~208K units)**, **TV (~217K)**, and **AC (~218K)**.

### 3. Product & Category Profitability
- **Category Profit Leaders:** **Fashion** leads total profit (**~₹158M**), followed closely by **Home Appliances (~₹153M)**, **Electronics (~₹151M)**, and **Sports (~₹151M)**.
- **Product Profit vs. Margin:** **Camera (~₹67M, ~11% share)** and **Laptop (~₹62M, ~10% share)** generate the highest total profit. Conversely, **Shoes** earns the lowest total profit (**~₹58M, ~9% share**) despite achieving the **highest profit margin (~20.4%)**.

### 4. Supplier Performance & Warehouse Delivery Delays
- **Supplier Scorecard:**
  - **Supplier E:** Highest total profit (**~₹126M**, ~20.5% share) and revenue (**~₹631M**), but slowest average delivery (**~5.6 days**).
  - **Supplier C:** Fastest average delivery (**~5.4 days**), highest avg margin (**~23%**), and #2 total profit (**~₹124M**), but carries the most understocked SKUs (**~630+**).
  - **Supplier D:** Weakest financial performer with the lowest total profit (**~₹117M**), lowest avg margin (**~22.6%**), and slow shipping (**~5.5 days**).
- **Warehouse Delays:** **Bangalore, Chennai, and Mumbai** average slightly higher delays (**~5.5–5.6 days**), while **Hyderabad and Delhi** perform better (**~5.4 days**). Notably, **~100% of orders** are flagged as delayed (`delivery_delay > 0`).

---

## Business Questions & Answers

| # | Business Question | Key Finding |
| :-: | :--- | :--- |
| **1** | **Which products are frequently out of stock?** | **Tablet (~22%)** and **Camera (~21%)** have the highest understock rates, while **Mixer (~18%)** is least affected. Overall, **~20%** of orders (~3K) sit below reorder level. |
| **2** | **Which suppliers have the highest delivery delays?** | **Supplier E (~5.6 days)** and **Supplier D (~5.5 days)** have the highest average delays, while **Supplier C (~5.4 days)** is fastest—though all 5 suppliers carry a **~100%** delay flag. |
| **3** | **Which products generate the highest profit?** | **Camera (~₹67M, ~11% share)** and **Laptop (~₹62M, ~10% share)** lead total profit; **Shoes** earns the lowest total profit (**~₹58M**) despite having the highest profit margin (**~20.4%**). |
| **4** | **How can inventory be optimized?** | Reorder high-demand, high-risk items (**Tablet, Camera, critical Phone SKUs**) first; pause or discount heavily overstocked items (**Mixer, Watch**); transfer excess stock from **Bangalore**; and tie reorder levels to monthly sales velocity. |
| **5** | **What is the impact of delivery delays on sales?** | Delayed orders average **~148 units** and **~₹2.05L revenue** per order (**~20% margin**). However, real sales impact cannot be isolated because **~100% of orders** are flagged as delayed, leaving no on-time baseline for comparison. |

---

## Short Summary of Insights

1. **Strong Revenue, Localized Stock Risk:** The business generates **~₹3.1B** in revenue and **~₹613M** in profit across **~15K orders**, but **~20%** of SKUs are below reorder thresholds.
2. **Capital Trapped in Slow Movers:** Stock is split nearly evenly (~33% per tier), meaning slow-moving SKUs tie up **~34% of remaining inventory (~1.26M units)** while fast movers drive **~56% of revenue**.
3. **Profit & Margin Divergence:** **Fashion** and **Camera** lead total profit, while **Shoes** offers an untapped high-margin (**~20.4%**) growth lever if volume is scaled.
4. **Supplier & Warehouse Trade-offs:** **Supplier E** leads profit with the slowest shipping, **Supplier C** is fastest but faces replenishment bottlenecks (**~630+ understocked SKUs**), and **Bangalore** holds the highest excess stock and shipping delay.
5. **Tracking Blind Spot:** The current `delivery_delay > 0` logic flags **~100% of orders** as delayed, preventing management from benchmarking on-time vs. delayed sales performance.

---

## Practical Recommendations

1. **Prioritize Restocking High-Risk SKUs:** Issue immediate purchase orders for **Tablet (~22% understock)** and **Camera (~21% understock)**—especially critical Phone and Tablet SKUs—to prevent lost sales.
2. **Clear Slow-Moving Overstock:** Launch bundle offers and clearance discounts on heavily overstocked items like **Mixer (~43%)**, **Watch (~43%)**, and slow-moving TV/Laptop SKUs to unlock trapped working capital.
3. **Rebalance Warehouse Inventory:** Transfer excess stock from over-supplied warehouses like **Bangalore** to under-supplied locations before placing new supplier orders.
4. **Shift Purchasing Budget to Fast Movers:** Reallocate procurement budget away from the bottom **~33%** slow-moving tier (**~34%** of remaining stock) into top-performing fast movers driving **~56%** of revenue.
5. **Renegotiate Supplier SLAs:** Tighten delivery SLAs with **Supplier E (~5.6 days)** and **Supplier D (~5.5 days)**, while prioritizing expedited restocking with **Supplier C** (fastest at **~5.4 days**, but carrying **~630+** understocked SKUs).
6. **Audit Supplier D Margins & Scale Shoes:** Review **Supplier D's** pricing/cost structure (lowest profit at **~₹117M**) and increase marketing for **Shoes** to capitalize on its **~20.4% profit margin**, alongside top category **Fashion (~₹158M)**.
7. **Audit Delivery Delay Tracking Logic:** Fix the `delivery_delay > 0` classification (currently flagging **~100%** of orders as delayed) so management has a reliable on-time baseline to measure logistics performance.

---

## Power BI Dashboard (`Sales & Inventory Performance`)

The interactive Power BI dashboard ([Sales performance DASHBOARD.pbix](Sales%20performance%20DASHBOARD.pbix) / [Sales performance DASHBOARD.pdf](Sales%20performance%20DASHBOARD.pdf)) features:
- **Executive KPIs:** Total Revenue (~₹3.1B), Total Profit (~₹613M), and Total Orders (~15K).
- **Visualizations:**
  - *Total Units Sold by Product Name* (Horizontal Bar Chart)
  - *Total Orders by Stock Status* (Donut Chart: ~80% Stock Available vs. ~20% Below Reorder Level)
  - *Average Delivery Delay by Warehouse Location* (Column Chart)
  - *Supplier Performance* (Combo Chart: Revenue, Profit & Profit Margin % by Supplier)
- **Interactive Slicers:** Category, Warehouse Location, Supplier Name, Stock Status, and Year/Month.

---

## Author

**Devansh Gupta**  
*Domain:* Supply Chain & Inventory Analysis  
*Tools:* Microsoft Excel | MySQL | Power BI

