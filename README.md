DVD Rental Database — SQL Capstone Project

A comprehensive SQL project demonstrating Data Definition Language (DDL), Data Manipulation Language (DML), and Data Query Language (DQL) operations using a PostgreSQL DVD rental database schema.

👥 Group Members (Group 1)

• Ermias Taye
• Eden E. Asfaw
• Elias Zemedkun
• Yeme Arias

📋 Project Overview

This project simulates real-world retail rental workflows and performs business intelligence analysis on customer behavior, film inventory, staff performance, and revenue generation.

Database Schema Used

The queries interact with standard DVD rental relational tables, including:
• customer, address, city
• film, film_category, category, actor, film_actor
• inventory, rental, payment, staff

⚙️ How It Works


1. Staging-to-Production Data Pipeline (DDL & DML)

Rather than inserting raw walk-in data directly into production tables, the script uses a staging workflow:
• Temporary Staging: CREATE TEMP TABLE initializes session-scoped tables (new_customer and new_film) with strict data types, NOT NULL checks, and DEFAULT values.
• Record Ingestion: New records (customer Mark Peter and film The Last Horizon) are inserted into the temporary tables first.
• Production Migration: INSERT INTO ... SELECT copies validated customer data from new_customer into the permanent customer table, automatically generating a production customer_id.
• Transaction Linking: Once the customer exists in production, the script links a new rental record (tying customer_id, inventory_id, and staff_id) and logs the corresponding $5.00 transaction in the payment table.

2. Relational Analytics & Reporting (DQL)

To generate business metrics without duplicating data, the script traverses normalized tables using relational logic:
• Multi-Table Joins: Connects customer → address → city for geographic insights, and film → inventory → rental to track film circulation.
• Unrented Inventory Detection: Uses a LEFT JOIN between film, inventory, and rental combined with WHERE r.rental_id IS NULL to isolate movies with zero rental history.
• Aggregations & Filtering: Pairs GROUP BY with COUNT(), SUM(), and AVG() to calculate staff revenue and rating averages, using HAVING to filter grouped results (e.g., customers with >10 rentals and actors in >20 films).
• Subquery Evaluation: Uses a correlated EXISTS subquery paired with a scalar subquery (SELECT AVG(rental_rate) FROM film) to identify customers renting above-average-priced movies.

🛠️ Project Tasks Breakdown


Section 1: DDL & DML (Scenario-Based Operations)

1. Temporary Customer Table (new_customer): Captures walk-in customer details with auto-incrementing IDs.
2. Customer Staging Insert: Adds Mark Peter to new_customer.
3. Production Customer Insert: Migrates Mark Peter into the main customer table.
4. Rental Simulation: Records a rental for customer_id = 600 and inventory_id = 4441.
5. Payment Recording: Logs a $5.00 payment for rental_id = 16051.
6. Temporary Film Table (new_film): Defines schema defaults for incoming movie releases.
7. Film Staging Insert: Adds The Last Horizon (2026) to new_film.

Section 2: DQL (General Analysis, JOINs & Subqueries)

• Catalog & Inventory: Top 10 longest movies (Task 8), average rental rate by rating (Task 10), top 10 most rented films (Task 13), never-rented films (Task 15), and actors in >20 films (Task 20).
• Customer & Geography: Customers with >10 rentals (Task 9), top 5 cities by customer count (Task 11), highest-spending customer (Task 14), full rental history (Task 16), Comedy renters (Task 17), and renters of above-average-priced films (Task 19).
• Staff Operations: Total revenue per staff member (Task 12) and staff active in 2006 (Task 18).

🚀 How to Run

1. Prerequisites: Ensure you have PostgreSQL (v12+) installed along with a SQL client such as pgAdmin, DBeaver, or psql.
2. Database Setup: Load the standard dvdrental sample database into your PostgreSQL instance.
3. Execute Script:
	• Open the project .sql file in your SQL client.
	• Run the script sequentially from top to bottom (note that new_customer and new_film exist only during your active session).
4. Verify: Review the query result grids for each SELECT statement to inspect inserted records and analytical outputs.

💡 Key SQL Concepts Demonstrated

• Data Definition: CREATE TEMP TABLE, PRIMARY KEY, GENERATED ALWAYS AS IDENTITY, DEFAULT constraints.
• Data Manipulation: INSERT INTO ... VALUES, INSERT INTO ... SELECT.
• Querying & Filtering: INNER JOIN, LEFT JOIN, WHERE, DISTINCT, ORDER BY, LIMIT.
• Aggregations & Subqueries: COUNT(), SUM(), AVG(), ROUND(), GROUP BY, HAVING, EXISTS, scalar subqueries.
