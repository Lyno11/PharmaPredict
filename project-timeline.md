# PharmaPredict Database Project
## Schema Preparation and Normalization Tasks

This document outlines the recommended SQL table creation order, dependencies, and team member assignments for the **PharmaPredict** relational database system.  
Following this sequence ensures that foreign key constraints and entity relationships are properly established during schema implementation.

---

## SQL Table Creation Order & Dependencies

| Step | Table Name | Description | Depends On | Responsible Member |
|------|-------------|-------------|-------------|--------------------|
| 1 | **Manufacturer** | Base table holding manufacturer details (name, contact info). | — | **Dante** |
| 2 | **Medication** | Core table containing all medication information; references Manufacturer. | Manufacturer | **Dante** |
| 3 | **Suppliers** | Supplier master table with contact and location data. | — | **Dante** |
| 4 | **Inventory** | Tracks stock quantities and reorder levels for each medication. | Medication | **Dante** |
| 5 | **Warehouse_Order** | Records incoming warehouse restock requests for medications. | Medication | **Patrick** |
| 6 | **Purchase_Order** | Tracks supplier orders and delivery estimates. | Suppliers | **Dante** |
| 7 | **Purchase_Order_Detail** | Associative table linking Purchase_Order and Medication; records quantities and costs. | Purchase_Order, Medication | **Dante** |
| 8 | **Customer** | Customer entity with identifying and contact info. | — | **Lyno** |
| 9 | **Customer_Order** | Customer purchase records with order dates and statuses. | Customer | **Lyno** |
| 10 | **Order_Detail (Customer_Order_Detail)** | Associative table linking Customer_Order and Medication; records purchased items and subtotals. | Customer_Order, Medication | **Lyno** |
| 11 | **Disposals** | Logs disposal of expired or damaged medications, referencing both Medication and Inventory. | Medication, Inventory | **Patrick** |
| 12 | **Warehouse_Log (Derived Data Table)** | Derived/analytical table summarizing restock and order data for predictive control. | Warehouse_Order, Inventory | **Patrick** |

---

## Development Phases

### **Phase 1: Table Refinement**
Each member refines their assigned table attributes, ensuring:
- Proper **data types** (Oracle-compatible)
- Primary and foreign key constraints
- NOT NULL, UNIQUE, and CHECK conditions as needed
- Meaningful attribute names consistent with schema documentation

### **Phase 2: Table Creation in Oracle SQL**
Follow the table creation order above.  
- Each member should first test their tables **independently** (using dummy inserts).
- During integration, ensure all **foreign key references** are active and error-free.

### **Phase 3: Data Integration Testing**
Once all tables are created:
- Validate one-to-many and many-to-many relationships using **JOIN queries**.
- Verify **referential integrity** and cascading deletes/updates.
- Populate the schema with **sample pharmacy data** for testing predictive queries.

### **Phase 4: Derived Data & Optimization**
- Patrick will implement the `Warehouse_Log` table and define **views or materialized views** for predictive inventory analytics.
- Team can collaborate on **stored procedures, triggers, and sample reports**.

---

## Team Responsibilities Overview

| Member | Focus Area | Assigned Tables |
|---------|-------------|------------------|
| **Team** | Supplier & Procurement Management | Suppliers, Purchase_Order, Purchase_Order_Detail |
| **Lyno** | Customer & Sales Transactions | Customer, Customer_Order, Order_Detail |
| **Dante** | Medication & Core Inventory | Manufacturer, Medication, Inventory |
| **Patrick** | Warehouse Operations & Analytics | Warehouse_Order, Warehouse_Log, Disposals |

---

## Collaboration

- All team members should create their SQL files under `/sql/<member_name>/` in the repository.  
- File naming convention: `create_<table_name>.sql`
  - Example: `create_medication.sql`
- Each SQL file should include:
  - A short header comment with author, date, and dependencies.
  - Table creation script with constraints.
  - 2–3 sample INSERT statements for testing.
- Use **pull requests** for merging changes to maintain clean version control.
- Test the schema on a shared Oracle instance or using local Oracle XE installs.

---
