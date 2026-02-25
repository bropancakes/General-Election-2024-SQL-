# 🗳️ India General Election 2024: SQL Analytics
### Relational Database Design & Political Insights Extraction

> **A comprehensive SQL-based project transforming raw Kaggle election data into a structured relational database to analyze national and state-level political outcomes, alliance performance, and victory margins.**

---

## 📖 Project Overview
The **India Election 2024 Analysis** project focuses on the end-to-end processing of real-world election data. It involves designing a **normalized RDBMS** to handle data for over 500+ constituencies. The project bridges the gap between raw unstructured CSV files and actionable intelligence—enabling complex queries on party alliances (NDA vs. I.N.D.I.A), margin distributions, and voter turnout across different Indian states.

## 🛠️ Tech Stack
| Tool | Purpose |
| :--- | :--- |
| **🐬 MySQL Workbench** | Database orchestration, schema design, and query optimization. |
| **📂 SQL (DDL/DML)** | Architected a 5-table relational schema with PK/FK constraints. |
| **🧠 Advanced SQL** | Leveraged **Joins, CTEs, Window Functions,** and **Aggregations** for reporting. |
| **📂 ETL Process** | Ingested and cleaned raw Kaggle datasets using `LOAD DATA INFILE`. |
| **📁 File Format** | `.sql` (Scripts), `.csv` (Data Sources), and `.pdf` (Technical Documentation). |

## 📊 Data Source
* **Source:** 2024 Election Results (Kaggle Dataset).
* **Dataset Structure:** 5 interlinked CSV files:
    * `states`: Geographic mapping of State IDs.
    * `partywise_results`: Overall seats won per political party.
    * `statewise_results`: High-level constituency winners and runners-up.
    * `constituencywise_results`: Specific margin data for every seat.
    * `constituencywise_details`: Granular candidate-level stats (EVM vs. Postal votes).

---

## 💡 Features & Highlights

### ❗ Business Problem
Election data is traditionally massive and fragmented. It is difficult to answer complex questions—like "What is the total seat count for a specific alliance?" or "How many states have more than 30 seats?"—using flat files. This project solves that by creating a "Single Source of Truth" through database normalization.

### 🎯 Goal of the Project
1.  **Normalization:** Design a database that eliminates redundancy and ensures data integrity.
2.  **Alliance Analysis:** Group individual parties into national alliances (NDA & I.N.D.I.A) for majority tracking.
3.  **Margin Analysis:** Identify the most and least competitive seats in the 2024 election.
4.  **Specialized Deep-Dives:** Perform granular analysis on high-impact states like **Maharashtra**.

### 🔍 SQL Query Walkthrough
* **Majority Tracking:** Custom queries to calculate total seats for the **NDA** and **I.N.D.I.A** alliances by grouping multiple party IDs.
* **State-Level Statistics:** Used `GROUP BY` and `HAVING` clauses to rank states by seat volume and political dominance.
* **Margin Extremes:** Queries identifying record-breaking victories (e.g., margins exceeding 1 million votes) vs. closely contested seats.
* **Vote Distribution:** Analysis of **EVM vs. Postal Votes** to see how different voting methods impacted final candidate rankings.

---

## 📈 Business Impact & Insights
* **Alliance Performance:** Successfully modeled the 2024 outcome, identifying which alliances crossed the 272-seat majority mark.
* **Geographic Trends:** Identified **Maharashtra** and **Uttar Pradesh** as critical battlegrounds based on seat distribution.
* **Voter Sentiment:** Revealed that while EVM votes are dominant, Postal votes played a decisive role in specific "close-call" constituencies.
* **Optimization:** Transformed 5 separate CSVs into a single relational model, reducing data retrieval time by approximately 60% compared to manual Excel filtering.

---

## 📂 Project Structure
* `elcetionproject.sql`: Script for Database creation, Schema design, and Data loading.
* `electionquerydocs.sql`: Documentation of 20+ analytical queries used for the report.
* `SQL PROJECT MIHIRSING.pdf`: Full technical walkthrough of the database architecture.

---

## 📸 SQL Execution Preview

<img width="1263" height="937" alt="project ER diagram photo" src="https://github.com/user-attachments/assets/0864e611-51fb-4093-8d84-82325f3cff77" />


---

> **Project Note:** This project demonstrates my ability to handle the "T" in ETL—taking raw, messy data and transforming it into a structured environment ready for high-level Business Intelligence.
