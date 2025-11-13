# PharmaPredict Database Project
## Schema Preparation and Normalization Tasks

This document outlines the recommended SQL table creation order, dependencies, and team member assignments for the **PharmaPredict** relational database system.  
Following this sequence ensures that foreign key constraints and entity relationships are properly established during schema implementation.

---

## SQL Table Creation Order & Dependencies

| Step | Table Name | Description | Depends On | Responsible Member |
|------|-------------|-------------|-------------|--------------------|
| 1 | **Manufacturer** | Base table holding manufacturer details (name, contact info, address). | — | **Dante** |
| 2 | **Medication** | Core table containing medication data; references Manufacturer. | Manufacturer | **Dante** |
| 3 | **Supplier** | Supplier master table containing vendor contact and address info. | — | **Dare** |
| 4 | **Inventory** | Tracks medication stock levels, reorder points, and location info. | Medication | **Dante** |
| 5 | **Warehouse_Order** | Logs warehouse restocking transactions for medications. | Medication | **Patrick** |
| 6 | **Purchase_Order** | Tracks orders made to suppliers with delivery estimates and costs. | Supplier | **Dare** |
| 7 | **Purchase_Order_Detail** | Associative table linking Purchase_Order and Medication; records quantities and costs. | Purchase_Order, Medication | **Dare** |
| 8 | **Customer** | Customer entity containing identifying, contact, and demographic details. | — | **Lyno** |
| 9 | **Customer_Order** | Tracks customer purchase orders and fulfillment data. | Customer | **Lyno** |
| 10 | **Customer_Order_Detail** | Associative table linking Customer_Order and Medication; includes quantities and subtotals. | Customer_Order, Medication | **Lyno** |
| 11 | **Disposals** | Logs expired or damaged medication removals; references Medication. | Medication | **Patrick** |
| 12 | **Warehouse_Log** | Derived historical data table for fulfilled or closed Warehouse_Orders. | Warehouse_Order | **Patrick** |

---

## Development Phases

### **Phase 1: Table Refinement**
Each member refines their assigned table attributes, ensuring:
- Proper **Oracle-compatible data types**
- Accurate **primary and foreign key constraints**
- Inclusion of **NOT NULL**, **UNIQUE**, and **CHECK** conditions
- Attribute names consistent with the schema documentation

---

### **Phase 2: Table Creation in Oracle SQL**
Follow the table creation order above.  
- Each member tests their tables **independently** (using sample inserts).  
- During integration, verify all **foreign key relationships** are valid and error-free.

---

### **Phase 3: Data Integration Testing**
After all tables are created:
- Validate **one-to-many** and **many-to-many** relationships using `JOIN` queries.  
- Ensure **referential integrity** and cascading behavior are correct.  
- Insert **sample data** for performance and predictive testing.

---

### **Phase 4: Derived Data & Optimization**
- **Patrick** will implement the `Warehouse_Log` table and define **views or materialized views** for analytics.
- The team will collaborate on **stored procedures**, **triggers**, and **sample reports** for pharmacy operations.

---

## Team Responsibilities Overview

| Member | Focus Area | Assigned Tables |
|---------|-------------|------------------|
| **Dante** | Core Product & Stock Management | Manufacturer, Medication, Inventory |
| **Dare** | Supplier & Procurement Management | Supplier, Purchase_Order, Purchase_Order_Detail |
| **Lyno** | Customer & Sales Transactions | Customer, Customer_Order, Customer_Order_Detail |
| **Patrick** | Warehouse Operations & Analytics | Warehouse_Order, Warehouse_Log, Disposals |

---

## Collaboration Guidelines

- Store all SQL files in `/sql/<member_name>/`  
- File naming convention: `create_<table_name>.sql`  
  - Example: `create_medication.sql`
- Each SQL file must include:
  - A short header comment with author, date, and dependencies
  - Full `CREATE TABLE` script with constraints
  - 2–3 example `INSERT` statements for testing
- Use **pull requests** to merge changes in the shared repository.
- Test schema integration on the **shared Oracle SQL Web instance** before final submission.

---
