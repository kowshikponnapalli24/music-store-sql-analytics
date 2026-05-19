# Music Store SQL Analytics

## Project Overview
This project focuses on analyzing customer behavior, music preferences, artist performance, and revenue trends using SQL and MySQL analytics techniques.

The project demonstrates practical business analytics using:
- Joins
- Aggregate Functions
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- Group By and Sorting

The objective is to generate business insights that help improve:
- Customer retention
- Revenue optimization
- Genre-based promotions
- Data-driven decision-making

---

# Technologies Used

| Category | Tools |
|---|---|
| Database | MySQL |
| Query Tool | MySQL Workbench |
| Language | SQL |
| Analytics | Data Analytics |

---

# Project Files

| File | Description |
|---|---|
| `database.sql` | Contains database schema and sample data insertion queries |
| `queries.sql` | Contains analytical SQL queries |
| `Music Store SQL Analytics Report.docx` | Business insights and analytical report |
| `README.md` | Project documentation |

---

# Database Schema

The database contains the following tables:

- employee
- customer
- artist
- album
- genre
- track
- invoice
- invoice_line

---

# Key Analysis Performed

## Employee Analysis
- Identified senior-most employee based on organizational level.

## Customer Analysis
- Determined highest-spending customers.
- Analyzed customer spending patterns.

## Revenue Analysis
- Calculated revenue by city and country.
- Identified highest invoice values.

## Genre Analysis
- Found the most popular genres by country.
- Identified Rock music listeners.

## Artist Analysis
- Determined top-performing Rock artists.

## Track Analysis
- Identified tracks longer than average duration.

---

# SQL Concepts Used

- SELECT Statements
- INNER JOIN
- GROUP BY
- ORDER BY
- Aggregate Functions (`SUM`, `COUNT`, `AVG`)
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions (`ROW_NUMBER`, `RANK`)
- Filtering and Sorting

---

# Sample Business Insights

- India generated the highest number of invoices.
- Hyderabad produced the highest revenue.
- Rahul Sharma was identified as the highest-spending customer.
- Rock was the most popular genre in multiple countries.
- Rock Legends was the top-performing Rock artist.

---

# How to Run the Project

## Step 1: Create Database
Open MySQL Workbench and execute:

```sql
CREATE DATABASE music_store;
USE music_store;
```

---

## Step 2: Run Database Script
Execute:

```text
database.sql
```

This will:
- Create tables
- Define relationships
- Insert sample data

---

## Step 3: Run Analytics Queries
Execute:

```text
queries.sql
```

This performs:
- Customer analytics
- Revenue analysis
- Genre analysis
- Artist analysis

---

# Example Query

```sql
SELECT 
    c.first_name,
    c.last_name,
    SUM(i.total) AS total_spent
FROM customer c
JOIN invoice i
ON c.customer_id = i.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 1;
```

---

# Business Impact

The SQL analysis helps businesses:
- Identify high-value customers
- Understand customer preferences
- Improve recommendation systems
- Optimize marketing campaigns
- Support data-driven business decisions

---

# Future Enhancements

- Power BI Dashboard Integration
- Tableau Visualizations
- Monthly Sales Trend Analysis
- Advanced Customer Segmentation
- Recommendation Engine
- Stored Procedures and Views

---

# Resume Description

```text
Music Store SQL Analytics | MySQL, SQL, Data Analytics
• Built a relational music store database and performed SQL-based business analytics using MySQL.
• Applied joins, aggregate functions, subqueries, CTEs, and window functions to analyze customer behavior and sales trends.
• Generated insights on revenue distribution, top genres, artist performance, and customer spending patterns.
• Created analytical reports to support business decision-making and promotional strategies.
```

---

# Author

Ponnapalli Kowshik