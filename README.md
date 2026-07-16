# -elearning-platform-mysql-analysis
SQL analysis of e-learning platform purchase data using joins, subqueries, and aggregations
# Analyzing E-Learning Platform Purchases using MySQL

## 📌 Project Overview
A MySQL-based data analysis project simulating an e-learning platform's purchase system. Designed a relational database from scratch, populated it with sample data, and wrote analytical SQL queries using joins, subqueries, aggregations, and grouping to uncover learner spending patterns, course popularity, and category-wise revenue.

## 🗄️ Database Design
Database: `elearning_db` — 3 relational tables:
- **learners** – learner_id (PK), full_name, country
- **courses** – course_id (PK), course_name, category, unit_price
- **purchases** – purchase_id (PK), learner_id (FK), course_id (FK), quantity, purchase_date

Sample data: 5 learners across 5 countries, 5 courses across 4 categories (Data Science, Web Development, Design, Marketing), and 8 purchase transactions.

## 🛠️ Tools Used
- **MySQL** – Database design, table creation with primary/foreign keys, data insertion, querying

## 🔍 Data Exploration (Joins)
- **INNER JOIN** – Learners with their full purchase details (course, category, quantity, total amount)
- **LEFT JOIN** – All learners including those with no purchases
- **RIGHT JOIN** – All courses including those never purchased

## 📊 Analytical Queries
1. Each learner's total spending along with their country
2. Top 3 most purchased courses based on total quantity sold
3. Each course category's total revenue and number of unique learners
4. Learners who purchased courses from more than one category
5. Courses that have not been purchased at all

## 💡 Key Insights
- Ranked learners by total spend to identify high-value customers
- Identified the most popular courses by units sold
- Measured revenue and learner reach per course category
- Flagged cross-category buyers as engaged, high-potential learners
- Surfaced unpurchased courses as candidates for review or promotion

## 📁 Files in this Repository
- `elearning_platform_analysis.sql` – Full script: database/table creation, sample data, joins, and analytical queries

## 🚀 How to Run
1. Open MySQL Workbench (or any MySQL client)
2. Run the script top to bottom — it creates the database, tables, and inserts sample data
3. Run each query section individually to see the corresponding results

---
**Author:** A. Mathew Ebineshya
**LinkedIn:** [linkedin.com/in/mathew-ebineshya-941286281](https://www.linkedin.com/in/mathew-ebineshya-941286281)
