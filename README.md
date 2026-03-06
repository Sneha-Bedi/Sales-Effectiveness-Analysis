# Sales Effectiveness Analysis

## Project Overview

This project focuses on analyzing sales lead data to understand the effectiveness of different sales strategies and lead sources. The main objective is to identify patterns in lead conversion and determine which factors contribute most to successful sales conversions.

The analysis was performed using **SQL for data extraction** and **Python (Pandas & Jupyter Notebook) for data cleaning, exploration, and visualization**.

---

## Problem Statement

Sales teams often receive large numbers of leads from different sources. However, not every lead converts into a customer. This project analyzes sales data to understand:

* Which lead sources generate the most conversions
* Sales agent performance
* Conversion trends over time
* Lead status distribution

---

## Tools & Technologies Used

* MySQL Workbench
* Python
* Pandas
* Jupyter Notebook
* CSV Data Processing
* GitHub

---

## Project Workflow

### 1. Database Creation (SQL)

* Created a database in MySQL
* Created a table structure based on the dataset
* Imported sales lead data into the table

### 2. Data Extraction

* Queried the database to retrieve the dataset
* Exported the data into CSV format for further analysis

### 3. Data Cleaning (Python)

Performed several preprocessing steps:

* Handled missing values
* Removed unnecessary columns
* Converted date columns into datetime format
* Created additional features such as month for trend analysis

### 4. Exploratory Data Analysis

Analyzed key patterns such as:

* Lead status distribution
* Conversion rate
* Lead sources performance
* Monthly lead generation trends
* Sales agent activity

### 5. Visualization

Used Python libraries to create visual insights for:

* Lead status counts
* Conversion patterns
* Monthly lead trends
* Source effectiveness

---

## Key Insights

* Certain lead sources generated significantly higher conversions.
* Some sales agents handled more leads than others.
* Conversion patterns varied across months.
* Many leads remained in early stages such as *Open* or *Potential*, indicating possible follow-up opportunities.

---

## Challenges Faced

During this project, several challenges were encountered:

* Setting up the SQL database and importing the dataset correctly.
* Handling missing values in multiple columns.
* Converting date columns into proper datetime format.
* Resolving errors related to file paths while importing data into Jupyter Notebook.
* Understanding how to clean and prepare real-world sales data before analysis.

These challenges helped improve problem-solving skills and provided practical experience in handling real-world datasets.

---

## Project Files

This repository contains:

* `clint project 1.sql` – SQL script used for database creation and data extraction
* `Sales_Effectiveness_Project.ipynb` – Jupyter notebook containing data cleaning, analysis, and visualizations
* `project_report.pdf` – Project documentation and instructions

---

## Conclusion

This project demonstrates how SQL and Python can be combined to perform effective data analysis. By analyzing sales lead data, meaningful insights can be derived that help improve decision-making and sales performance.

---
