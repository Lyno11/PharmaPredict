# PharmaPredict

## Team Members
* **Patrick Casseus Jr.** – Developer
* **Lyno Chihwehwete** – Developer
* **Dante Hurr** – Developer & Project Manager

---

## Project Proposal
PharmaPredict aims to design and implement a robust relational database system to respond to critical challenges in pharmacy inventory management. By establishing a centralized database, the system enables real-time, accurate monitoring of pharmacy inventory at every stage—from supplier orders to final sale.

The system features predictive inventory control automated by complex reorder points. This functionality allows the system to track and analyze sales records, trends, and supplier performance, thereby avoiding stockout situations. The database design serves as a foundational pivot, enabling pharmacies to access inventory control via real-time data.

## Justification
Pharmacies must navigate significant challenges regarding inventory operations, including the risk of running out of prescribed medications. A lack of medication breaks a patient's chain of care, putting their health at risk and leading to a loss of customer trust. Conversely, pharmacies can underperform in inventory control by overstocking medications that eventually expire, resulting in financial loss.

These problems arise from inadequate demand forecasting for hundreds of medications, each with different expiration dates and supplier lead times. This complexity makes outdated methods, such as manual control systems or spreadsheets, highly inefficient and error-prone.

## Key Features
* **Centralized Data Management:** Unified tracking of inventory from supplier to point-of-sale.
* **Predictive Inventory Control:** Automated calculation of complex reorder points to prevent stockouts.
* **Trend Analysis:** System capabilities to track sales records and identify purchasing trends.
* **Supplier Performance Monitoring:** Evaluation metrics for supplier reliability and delivery times.
* **Waste Reduction:** Mitigation of financial loss due to expired, overstocked inventory.

---

## Entity Relationship Model
The comprehensive Entity Relationship Diagram (ERD) for the PharmaPredict database can be viewed at the link below. A PDF version is also available in the `/docs` directory of this repository.

* [View PharmaPredict Entity Model (dbdiagram.io)](https://dbdiagram.io/d/PharmaPredict-691d4e89228c5bbc1a776372)

## Presentation
* [Link to Project Slides](https://paceuniversity-my.sharepoint.com/:p:/g/personal/dh51481n_pace_edu/IQAtikxHnULkSKgbucoMr5onARl4NxdJnMsVOXZfFNIiuSo?e=CNuoaP)
(Pace University email required, alternatively please view the .pdf file located in `/docs`)

---

## Repository Structure
The repository is organized as follows:

* **/sql**: Contains all source SQL scripts for database creation, population, and management.
* **/docs**: Contains supporting documentation, including the Entity Relationship Diagram (PDF) and project presentation materials.

## Installation and Setup
This project utilizes **Oracle SQL**. To deploy the database locally, execute the scripts located in the `/sql` directory in the following strict order to ensure relational integrity:

1.  `create_tables.sql` – Initializes the database schema.
2.  `join_tables.sql` – Establishes specific relational connections and constraints.
3.  `insert_data.sql` – Populates the tables with sample/dummy data.
4.  `create_views.sql` – Generates the required views for data analysis.

**Testing:**
A `testing.sql` file is included in the `/sql` directory. Please run this script after deployment to verify the relational integrity of the database.

---

## Tools Used

| Tool | Website |
| :--- | :--- |
| **dbdiagram.io** | [https://dbdiagram.io/](https://dbdiagram.io/) |
| **Oracle FreeSQL** | [https://www.oracle.com/database/sqldeveloper/](https://www.oracle.com/database/sqldeveloper/) |
| **Office 365** | [https://www.office.com/](https://www.office.com/) |
| **Google Gemini** | [https://gemini.google.com/](https://gemini.google.com/) |

## References
* Kifer, M., Bernstein, A., & Lewis, P. M. (2006). *Database Systems: An Application-Oriented Approach* (2nd ed.). Addison-Wesley.
* Elmasri, R., & Navathe, S. B. *Fundamentals of Database Systems*. Pearson.
* Oracle. *Oracle SQL Quick Reference Guide*.
