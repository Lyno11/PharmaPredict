-- 1. LOW STOCK ALERTS VIEW
-- Purpose: A dashboard for the procurement team showing ONLY items that need reordering.
-- It links the stock level directly to the Manufacturer for quick contact.
CREATE OR REPLACE VIEW View_Low_Stock_Alerts AS
SELECT 
    i.location,
    m.name AS "Medication",
    m.ndcCode,
    i.current_stock,
    i.reorder_level,
    man.name AS "Manufacturer",
    man.phone AS "Manufacturer_Phone"
FROM 
    Inventory i
JOIN 
    Medication m ON i.medicationID = m.ndcCode
JOIN 
    Manufacturer man ON m.manufacturerID = man.manufacturerID
WHERE 
    i.current_stock <= i.reorder_level;

--- RUN
SELECT * FROM VIEW_LOW_STOCK_ALERTS;

-- 2. PENDING INBOUND SHIPMENTS VIEW
-- Purpose: Logistics view showing all purchase orders that have been placed 
-- but not yet delivered. Useful for warehouse receiving staff.
CREATE OR REPLACE VIEW View_Pending_Inbound AS
SELECT 
    po.orderID,
    s.name AS "Supplier",
    po.order_date,
    po.estimated_delivery,
    po.status,
    m.name AS "Item_Coming",
    pod.quantity
FROM 
    Purchase_Order po
JOIN 
    Supplier s ON po.supplierID = s.supplierID
JOIN 
    Purchase_Order_Detail pod ON po.orderID = pod.orderID
JOIN 
    Medication m ON pod.medicationID = m.ndcCode
WHERE 
    po.status NOT IN ('delivered', 'received');

--- RUN
SELECT * FROM VIEW_PENDING_INBOUND;

-- 3. CUSTOMER LIFETIME VALUE VIEW
-- Purpose: Marketing view that aggregates total spending per customer.
-- Useful for identifying VIP clients.
CREATE OR REPLACE VIEW View_Customer_Lifetime_Value AS
SELECT 
    c.customer_id,
    c.name,
    c.email,
    COUNT(co.order_number) AS "Total_Orders_Placed",
    SUM(co.total_cost) AS "Total_Lifetime_Spend",
    MAX(co.date_placed) AS "Last_Order_Date"
FROM 
    Customer c
JOIN 
    Customer_Order co ON c.customer_id = co.customer_id
GROUP BY 
    c.customer_id, c.name, c.email;

--- RUN
SELECT * FROM VIEW_CUSTOMER_LIFETIME_VALUE;

-- 4. WAREHOUSE VALUATION VIEW
-- Purpose: Financial view calculating the total monetary value of current assets.
-- Multiplies current stock in inventory by the medication's unit price.
CREATE OR REPLACE VIEW View_Warehouse_Valuation AS
SELECT 
    i.location,
    m.name AS "Medication",
    i.current_stock,
    m.price AS "Unit_Price",
    (i.current_stock * m.price) AS "Total_Asset_Value"
FROM 
    Inventory i
JOIN 
    Medication m ON i.medicationID = m.ndcCode;

--- RUN
SELECT * FROM VIEW_WAREHOUSE_VALUATION;


-- 5. MEDICATION EXPIRY WATCHLIST VIEW
-- Purpose: Compliance view to track medications expiring within the next 365 days.
-- Sorted by closest expiration date first.
CREATE OR REPLACE VIEW View_Expiry_Watchlist AS
SELECT 
    m.name,
    m.ndcCode,
    m.expiration_date,
    man.name AS "Manufacturer",
    FLOOR(m.expiration_date - SYSDATE) AS "Days_Until_Expiry"
FROM 
    Medication m
JOIN 
    Manufacturer man ON m.manufacturerID = man.manufacturerID
WHERE 
    m.expiration_date <= SYSDATE + 365
ORDER BY 
    m.expiration_date ASC;

--- RUN
SELECT * FROM VIEW_EXPIRY_WATCHLIST;

-- 6. TOP SELLING PRODUCTS VIEW
-- Purpose: Sales performance view showing which medications generate the most revenue.
CREATE OR REPLACE VIEW View_Top_Selling_Products AS
SELECT 
    m.name AS "Medication",
    m.type,
    SUM(cod.quantity_ordered) AS "Total_Units_Sold",
    SUM(cod.subtotal) AS "Total_Revenue_Generated"
FROM 
    Medication m
JOIN 
    Customer_Order_Detail cod ON m.ndcCode = cod.medication_ID
GROUP BY 
    m.name, m.type
ORDER BY 
    SUM(cod.subtotal) DESC;

--- RUN
SELECT * FROM VIEW_TOP_SELLING_PRODUCTS;
