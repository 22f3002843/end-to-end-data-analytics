USE ecommerce_db;

-- =====================================================================
-- QUERY 1: High-Level Inventory Health Summary (Audit & Categorization)
-- Purpose: Check existing stock_status counts and verify against numeric rules
-- =====================================================================
SELECT 
    stock_status,
    COUNT(*) AS product_count,
    SUM(stock_quantity) AS total_units_in_stock,
    ROUND(SUM(stock_quantity * purchase_cost), 2) AS capital_tied_up
FROM ecommerce_sales
GROUP BY stock_status
ORDER BY product_count DESC;

/* 
[QUERY 1: OVERALL INVENTORY SUMMARY]
- Total Overstocked Products:  12008
- Total Understocked / Low Stock Products: 2992
- Capital Tied Up in Overstock ($):   3962117127.00
*/


-- =====================================================================
-- QUERY 2: Identify Top OVERSTOCKED Products (Excess Capital Tied Up)
-- Logic: Stock is more than 3x the reorder level, sorted by highest trapped value
-- =====================================================================
SELECT 
    product_id,
    product_name,
    category,
    warehouse_location,
    stock_quantity,
    reorder_level,
    (stock_quantity - reorder_level) AS excess_units,
    units_sold,
    ROUND(stock_quantity * purchase_cost, 2) AS tied_up_capital
FROM ecommerce_sales
WHERE stock_quantity > (reorder_level * 3)
ORDER BY tied_up_capital DESC
LIMIT 15;

/* 
[QUERY 2: OVERSTOCKED PRODUCTS]
- Top Overstocked Product (by tied-up capital):  Camera ( by 993012.00)
- Category with Most Overstock: Electronics
- Warehouse Holding Most Excess Stock: Bangalore
- Actionable Insight (e.g., discount/bundle slow movers): Immediately run targeted 
clearance discounts and bundle promotions on ultra-slow movers with <50 units sold — specifically 
PROD13592 (TV, Hyderabad: 359 excess units, only 16 sold, $982,576 tied up), 
PROD3682 (Laptop, Bangalore: 360 excess units, 16 sold, $978,593 tied up), and 
PROD6631 (Laptop, Chennai: 410 excess units, 36 sold, $979,108 tied up) — which 
together lock up $2,940,277.00 (1,129 excess units). Additionally, transfer excess 
stock from Bangalore (2,347 excess units) to fulfill low-stock demand at under-supplied 
locations before placing new supplier orders.
*/


-- =====================================================================
-- QUERY 3: Identify Critical UNDERSTOCKED Products (High Stockout Risk)
-- Logic: Stock is at or below reorder level, prioritized by highest units_sold
-- =====================================================================
SELECT 
    product_id,
    product_name,
    category,
    supplier_name,
    stock_quantity,
    reorder_level,
    (reorder_level - stock_quantity) AS units_below_threshold,
    units_sold,
    ROUND((reorder_level - stock_quantity) * selling_price, 2) AS potential_revenue_at_risk
FROM ecommerce_sales
WHERE stock_quantity <= reorder_level
ORDER BY units_sold DESC, stock_quantity ASC
LIMIT 15;

/*
[QUERY 3: UNDERSTOCKED PRODUCTS]
- Most Critical Understocked Product (high demand + low stock): Phone (PROD6921 — 300 units sold, only 11 units left vs. 89 reorder level, putting $110,370.00 at risk; tied with Tablet PROD3456 at 11 units left and 299 sold)
- Number of Out-of-Stock Items (stock_quantity = 0): 0 in this top-15 result set (lowest stock is 11 units; verify across all 2,992 below-reorder SKUs with a COUNT WHERE stock_quantity = 0 query)
- Primary Supplier(s) Linked to Understocked Items: Supplier A (5 SKUs, $294,015.00 revenue at risk) and Supplier E (4 SKUs, 232 shortfall units, $268,627.00 revenue at risk)
- Actionable Insight (e.g., immediate PO needed for...): Issue immediate purchase orders to Supplier E (for PROD6921 Phone: 78-unit shortfall, $110,370 at risk) and Supplier A (for PROD1452 Shoes: 62-unit shortfall, $147,622 at risk), 
alongside Supplier B (PROD11006 TV: $141,792 at risk), 
to protect $965,692.00 in total revenue across these 15 SKUs. Also tighten your SQL WHERE clause from <= to < reorder_level so exact-threshold items like PROD12043 (60 stock = 60 reorder, $0 at risk) are excluded.
*/



-- =====================================================================
-- 2. Classify & Summarize Fast-Moving vs. Slow-Moving Products
-- Logic: Ranks all 15,000 products into 3 equal tiers by units_sold
--        Tier 1 = Fast-Moving (Top 33% sellers)
--        Tier 2 = Moderate-Moving (Middle 33% sellers)
--        Tier 3 = Slow-Moving (Bottom 33% sellers)
-- =====================================================================
WITH sales_velocity AS (
    SELECT 
        product_id,
        product_name,
        category,
        units_sold,
        stock_quantity,
        revenue,
        total_profit,
        NTILE(3) OVER (ORDER BY units_sold DESC) AS velocity_tier
    FROM ecommerce_sales
)
SELECT 
    CASE 
        WHEN velocity_tier = 1 THEN '1. Fast-Moving (Top 33%)'
        WHEN velocity_tier = 2 THEN '2. Moderate-Moving (Middle 33%)'
        WHEN velocity_tier = 3 THEN '3. Slow-Moving (Bottom 33%)'
    END AS movement_category,
    COUNT(*) AS product_count,
    MIN(units_sold) AS min_units_sold,
    MAX(units_sold) AS max_units_sold,
    ROUND(AVG(units_sold), 1) AS avg_units_sold,
    SUM(units_sold) AS total_units_sold,
    SUM(stock_quantity) AS remaining_stock,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(total_profit), 2) AS total_profit
FROM sales_velocity
GROUP BY velocity_tier
ORDER BY velocity_tier ASC;

/* 
[ANSWER PLACEHOLDER - FAST-MOVING VS. SLOW-MOVING PRODUCTS]
- Fast-Moving Sales Range (min to max units_sold): 
- Slow-Moving Sales Range (min to max units_sold): 
- % of Total Revenue Generated by Fast-Moving Products: 
- Remaining Stock Sitting in Slow-Moving Tier (dead stock risk): 
- Key Business Insight: 
*/

/*
[QUERY 4: FAST-MOVING VS. SLOW-MOVING PRODUCTS]
- Fast-Moving Sales Range (min to max units_sold): 197 to 300 units (avg: 248.9 units across 5,000 SKUs)
- Slow-Moving Sales Range (min to max units_sold): 0 to 98 units (avg: 48.8 units across 5,000 SKUs)
- % of Total Revenue Generated by Fast-Moving Products: 56.4% ($1,735,054,608.00 out of $3,076,312,144.00 total revenue; also 56.1% of total profit at $343,526,275.00)
- Remaining Stock Sitting in Slow-Moving Tier (dead stock risk): 1,260,735 units (33.5% of all 3,763,769 units in stock — the highest remaining inventory of any tier)
- Key Business Insight: Inventory is distributed nearly evenly across all 
three tiers (~33.1%–33.5% of remaining stock each), creating a major capital 
mismatch: Fast-Moving SKUs drive over 5x more revenue ($1.74B vs. $336.7M) and 
5.1x more units sold (1,244,490 vs. 243,934) than Slow-Moving SKUs, yet Slow-Moving 
items still hold 1,260,735 unsold units. Reallocate purchasing budget from Slow-Moving 
dead stock into Fast-Moving replenishment and run clearance promotions on the bottom tier.
*/

-- =====================================================================
-- SINGLE QUERY: Supplier Performance Scorecard
-- Purpose: Evaluate suppliers on volume, profitability, delivery reliability,
--          and stockout/understock frequency.
-- =====================================================================
SELECT 
    supplier_name,
    COUNT(*) AS total_products_supplied,
    SUM(units_sold) AS total_units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(total_profit), 2) AS total_profit,
    ROUND(AVG(profit_margin) * 100, 2) AS avg_profit_margin_pct,
    ROUND(AVG(shipping_time_days), 1) AS avg_shipping_days,
    ROUND(AVG(delivery_delay), 2) AS avg_delivery_delay_days,
    SUM(CASE WHEN delivery_delay > 0 THEN 1 ELSE 0 END) AS delayed_orders_count,
    ROUND(SUM(CASE WHEN delivery_delay > 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS delay_rate_pct,
    SUM(CASE WHEN stock_quantity <= reorder_level THEN 1 ELSE 0 END) AS understocked_products
FROM ecommerce_sales
GROUP BY supplier_name
ORDER BY total_profit DESC;


/*
[ANSWER PLACEHOLDER - SUPPLIER PERFORMANCE]
- Best Performing Supplier (highest profit + lowest delay rate): Supplier E by total profit ($125,550,272.00; 20.5% of total profit across 3,009 SKUs) and Supplier C by delivery speed & margin (lowest avg delay at 5.39 days, highest profit margin at 23.2%, and 
#2 profit at $124,050,671.00 — all 5 suppliers are tied at a 100.0% delay rate)
- Worst Performing Supplier (highest avg_delivery_delay_days / delay_rate_pct): Supplier E has the highest average delivery delay (5.55 days, 100.0% delay rate), while Supplier D is the worst overall financial performer with the lowest total profit ($117,388,326.00 — $8,161,946.00 behind Supplier E), lowest margin (22.6%), and second-worst delay (5.54 days)
- Supplier with Most Understocked Products (replenishment bottleneck): Supplier C (634 understocked SKUs out of 3,042 supplied — a 20.8% understock rate), followed by Supplier A (610 SKUs) and Supplier E (605 SKUs)
- Key Business Insight / Recommendation: Every single order across all 15,000 SKUs is recorded as delayed (100.0% delay rate, averaging 5.39–5.55 days), creating a systemic replenishment bottleneck that 
leaves 3,015 products understocked across all vendors. 
Prioritize expedited purchase orders with Supplier C (634 understocked SKUs) 
to protect its $124,050,671.00 profit stream, renegotiate SLA delivery windows with Supplier E (5.55-day avg delay), and audit whether Supplier D ($117,388,326.00 profit; 22.6% margin) is dragging down profitability.
*/


USE ecommerce_db;

-- =====================================================================
-- BUSINESS INSIGHT: DELIVERY DELAYS
-- Rule used: a row is "delayed" when delivery_delay > 0
-- (Check first: SELECT delivery_delay, COUNT(*) FROM ecommerce_sales
--  GROUP BY delivery_delay; if it is a 0/1 flag, use = 1 instead.)
-- =====================================================================


-- ---------------------------------------------------------------------
-- Q1. Overall: how many orders are delayed?
-- ---------------------------------------------------------------------
SELECT COUNT(*)                                   AS total_orders,
       SUM(delivery_delay > 0)                    AS delayed_orders,
       ROUND(100 * AVG(delivery_delay > 0), 1)    AS delayed_pct,
       ROUND(AVG(shipping_time_days), 2)          AS avg_shipping_days,
       MAX(shipping_time_days)                    AS max_shipping_days
FROM ecommerce_sales;

-- ANSWER average shipping = 5.50days.


-- ---------------------------------------------------------------------
-- Q2. Which supplier delays the most?
-- ---------------------------------------------------------------------
SELECT supplier_name,
       COUNT(*)                                   AS orders,
       SUM(delivery_delay > 0)                    AS delayed_orders,
       ROUND(100 * AVG(delivery_delay > 0), 1)    AS delayed_pct,
       ROUND(AVG(shipping_time_days), 2)          AS avg_shipping_days
FROM ecommerce_sales
GROUP BY supplier_name
ORDER BY delayed_pct DESC;

-- ANSWER Q2: Worst supplier = Supplier E with 5.55 days
--            Best supplier  = Suppler C with 5.39 days


-- ---------------------------------------------------------------------
-- Q3. Which warehouse delays the most?
-- ---------------------------------------------------------------------
SELECT warehouse_location,
       COUNT(*)                                   AS orders,
       SUM(delivery_delay > 0)                    AS delayed_orders,
       ROUND(100 * AVG(delivery_delay > 0), 1)    AS delayed_pct,
       ROUND(AVG(shipping_time_days), 2)          AS avg_shipping_days
FROM ecommerce_sales
GROUP BY warehouse_location
ORDER BY delayed_pct DESC;

-- ANSWER Q3: Worst warehouse = Bangalore
--            Best warehouse  = Delhi


-- ---------------------------------------------------------------------
-- Q4. Worst supplier + warehouse combinations (min 30 orders)
-- ---------------------------------------------------------------------
SELECT supplier_name, warehouse_location,
       COUNT(*)                                   AS orders,
       ROUND(100 * AVG(delivery_delay > 0), 1)    AS delayed_pct,
       ROUND(AVG(shipping_time_days), 2)          AS avg_shipping_days
FROM ecommerce_sales
GROUP BY supplier_name, warehouse_location
HAVING COUNT(*) >= 30
ORDER BY delayed_pct DESC
LIMIT 5;

-- ANSWER Q4: Worst pairing = Supplier D + Mumbai


-- ---------------------------------------------------------------------
-- Q5. Shipping time distribution
-- ---------------------------------------------------------------------
SELECT shipping_time_days,
       COUNT(*)                                          AS orders,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)  AS pct_of_orders
FROM ecommerce_sales
GROUP BY shipping_time_days
ORDER BY shipping_time_days;

-- ANSWER Q5: Most orders ship in 2 days; slowest orders take 10 days.


USE ecommerce_db;

-- =====================================================================
-- BUSINESS INSIGHT: 5.HIGH-PROFIT AND LOW-PROFIT PRODUCTS
-- =====================================================================

-- ---------------------------------------------------------------------
-- Q1. Which product names earn the most and the least total profit?
-- ---------------------------------------------------------------------
SELECT product_name,
       SUM(units_sold)                AS units_sold,
       ROUND(SUM(total_profit), 0)    AS total_profit,
       ROUND(AVG(profit_margin), 4)   AS avg_margin
FROM ecommerce_sales
GROUP BY product_name
ORDER BY total_profit DESC;

-- ANSWER Q1: Highest profit = Camera (₹ 60869550).
--            Lowest profit  = Shoes(₹ 57857339).


-- ---------------------------------------------------------------------
-- Q2. Which category earns the most and the least profit?
-- ---------------------------------------------------------------------
SELECT category,
       ROUND(SUM(total_profit), 0)    AS total_profit,
       ROUND(AVG(profit_margin), 4)   AS avg_margin
FROM ecommerce_sales
GROUP BY category
ORDER BY total_profit DESC;

-- ANSWER Q2: Best category = Fashion 
--            Worst category = Sports

-- --------------------Business Questions--------------------------
-- Q1. Which products are frequently out of stock?
-- Q2. Which suppliers have the highest delivery delays?
-- Q3. Which products generate the highest profit?
-- Q4. How can inventory be optimized?
-- Q5. What is the impact of delivery delays on sales?


-- Q1. Which products are frequently out of stock?
-- Rule used: out of stock / understock = stock_quantity < reorder_level
-- =====================================================================
SELECT product_name,
       COUNT(*)                                                AS total_records,
       SUM(stock_quantity < reorder_level)                     AS understock_records,
       ROUND(100 * AVG(stock_quantity < reorder_level), 1)     AS understock_pct,
       SUM(stock_quantity = 0)                                 AS zero_stock_records
FROM ecommerce_sales
GROUP BY product_name
ORDER BY understock_pct DESC;

-- ANSWER: The products most frequently out of stock are Tablet (21.6 %)
--         and Camera (20.8 %).
--         The least affected product is Mixer (18.2 %).
--         Overall, 2992 of 15000 records are below reorder level.


-- =====================================================================
-- Q2. Which suppliers have the highest delivery delays?
-- Rule used: an order is delayed when delivery_delay > 0
-- =====================================================================
SELECT supplier_name,
       COUNT(*)                                   AS total_orders,
       SUM(delivery_delay > 0)                    AS delayed_orders,
       ROUND(100 * AVG(delivery_delay > 0), 1)    AS delayed_pct,
       ROUND(AVG(delivery_delay), 3)              AS avg_delay_value,
       ROUND(AVG(shipping_time_days), 2)          AS avg_shipping_days
FROM ecommerce_sales
GROUP BY supplier_name
ORDER BY delayed_pct DESC;

-- ANSWER: The suppliers with the highest delivery delays are Supplier E (5.545 days)
--         and Supplier D ( 5.544 days).
--         The best supplier is Supplier C (5.393 days).


-- =====================================================================
-- Q3. Which products generate the highest profit?
-- =====================================================================
SELECT product_name,
       SUM(units_sold)                                          AS total_units_sold,
       ROUND(SUM(total_profit), 0)                              AS total_profit,
       ROUND(100 * SUM(total_profit) / SUM(SUM(total_profit)) OVER (), 1) AS profit_share_pct,
       ROUND(SUM(total_profit) / SUM(revenue), 4)               AS profit_margin
FROM ecommerce_sales
GROUP BY product_name
ORDER BY total_profit DESC;

-- ANSWER: The products generating the highest profit are Camera(₹67,289,924, 11.0 % of total)
--         and Laptop(₹62,301,164, 10.2 % of total).
--         The lowest-profit product is Shoes(₹57,857,339, 9.4 % of total).
--         Margin check: the highest-margin product is Shoes (20.39 %).


-- =====================================================================
-- Q4. How can inventory be optimized?
-- Rules used: Understock = stock_quantity < reorder_level
--             Overstock  = stock_quantity > 3 * reorder_level
--             Normal     = everything in between
-- =====================================================================
SELECT product_name,
       COUNT(*)                                                      AS total_records,
       SUM(stock_quantity < reorder_level)                           AS understock_records,
       SUM(stock_quantity > 3 * reorder_level)                       AS overstock_records,
       ROUND(100 * AVG(stock_quantity < reorder_level), 1)           AS understock_pct,
       ROUND(100 * AVG(stock_quantity > 3 * reorder_level), 1)       AS overstock_pct,
       SUM(units_sold)                                               AS total_units_sold
FROM ecommerce_sales
GROUP BY product_name
ORDER BY understock_pct DESC;

-- ANSWER: Understock risk is highest for Tablet (21.6%) andCamera (20.8 %).
--         Overstock is highest for Mixer (42.9%) andWatch (42.5 %).
--
-- RECOMMENDATIONS:
--   1. Reorder first: Camera (and Tablet) (high understock % and high units sold).
--   2. Reduce or pause purchasing: Watch / Shoes (high overstock %, low sales).
--   3. Rule going forward: Adjust reorder levels dynamically based on monthly sales velocity and audit supplier lead times.


-- =====================================================================
-- Q5. What is the impact of delivery delays on sales?
-- Rule used: delayed = delivery_delay > 0, otherwise On Time
-- =====================================================================
SELECT CASE WHEN delivery_delay > 0 THEN 'Delayed' ELSE 'On Time' END AS delivery_status,
       COUNT(*)                          AS total_orders,
       SUM(units_sold)                   AS total_units_sold,
       ROUND(AVG(units_sold), 1)         AS avg_units_per_order,
       ROUND(AVG(revenue), 0)            AS avg_revenue_per_order,
       ROUND(AVG(total_profit), 0)       AS avg_profit_per_order,
       ROUND(SUM(total_profit) / SUM(revenue), 4) AS profit_margin
FROM ecommerce_sales
GROUP BY delivery_status;

-- ANSWER: Delayed orders average 148.2units and ₹205,087 revenue per order,
--         compared with 0 (N/A)units and ₹0 (N/A) for on-time orders.
--         The difference is N/A (0) % (higher / lower) for delayed orders.
--         Profit margin: delayed = 19.92%, on-time =N/A %.
--
-- CONCLUSION: Delivery delays do not have a visible impact on sales
--             because 100% of orders (all 15,000) in the dataset are marked as delayed, leaving no on-time baseline for comparison.
--             Action: Audit the delivery tracking/status classification logic and review supplier SLAs to establish realistic delivery timelines.