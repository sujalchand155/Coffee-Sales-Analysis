
# ☕ Coffee Sales Analysis

### An End-to-End Data Analytics Project Using Python, PostgreSQL, SQL & Power BI

## 📌 Project Overview

This project focuses on analysing coffee shop transaction data to understand sales performance, product demand, revenue trends and customer purchasing patterns.

Using Python for data cleaning, PostgreSQL for data storage and SQL for business analysis, the project transforms raw transactional data into meaningful insights. An interactive Power BI dashboard is used to visualise key performance indicators (KPIs), sales trends and product performance.

The objective is to help a coffee shop make data-driven decisions related to inventory planning, product performance, staffing and sales optimisation.

## 🎯 Business Problem

The coffee shop generates a large number of daily transactions but needs better visibility into its sales performance and purchasing patterns.

The analysis aims to answer important business questions:

- Which coffee products generate the highest revenue?
- Which products are ordered most frequently?
- Which months have the highest and lowest sales?
- Which weekdays perform best in terms of revenue?
- What are the peak sales hours?
- How do weekday sales compare with weekend sales?
- How do Coffee and Hot Chocolate categories compare?
- How do sales vary across Morning, Afternoon and Night?

## 🎯 Project Objectives

- Analyse overall sales performance and revenue.
- Identify best-selling and least-selling products.
- Understand monthly, weekly and hourly sales trends.
- Compare product categories and purchasing patterns.
- Develop an interactive Power BI dashboard.
- Generate actionable business insights and recommendations.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data processing and analysis |
| Pandas & NumPy | Data cleaning and manipulation |
| Jupyter Notebook | Exploratory data analysis |
| PostgreSQL | Database management |
| SQL | Business analysis and querying |
| Power BI | Interactive dashboard and visualisation |

## 📂 Dataset Overview

The dataset contains 3,547 coffee shop transactions and 11 original columns.

Key attributes include:

- `date` – Transaction date
- `time` – Transaction time
- `hour_of_day` – Hour of purchase
- `coffee_name` – Coffee product purchased
- `money` – Transaction amount
- `cash_type` – Payment method
- `time_of_day` – Morning, Afternoon or Night
- `weekday` – Day of the week
- `month_name` – Month of transaction

An additional `drink_category` column was created to classify products into Coffee and Hot Chocolate.

## ⚙️ Project Workflow

### 1. Data Cleaning & Preparation – Python

- Imported the dataset using Pandas.
- Inspected dataset structure and data types.
- Checked for missing values and duplicate records.
- Standardised column names.
- Converted date and time columns into appropriate formats.
- Created a new `drink_category` column.
- Prepared the cleaned dataset for database storage.

### 2. Database Management – PostgreSQL

- Created a PostgreSQL database named `coffee_sales`.
- Imported the cleaned dataset into a table named `coffee`.
- Connected the database with Python.
- Used SQL queries to perform business analysis.

### 3. SQL Analysis

Performed analysis using:

- Aggregate functions: COUNT, SUM, AVG, MIN and MAX.
- GROUP BY and ORDER BY.
- CASE statements.
- Common Table Expressions (CTEs).
- Subqueries.
- Window functions: RANK() and LAG().
- Monthly, weekly, daily and hourly sales analysis.

### 4. Dashboard Development – Power BI

Developed an interactive dashboard featuring:

- Total Revenue
- Total Transactions
- Average Transaction Value
- Best-Selling Coffee
- Monthly Revenue Trends
- Revenue by Weekday
- Sales by Hour
- Product-wise Sales
- Category-wise Revenue
- Time-of-Day Sales

Interactive slicers allow users to explore the data by month, coffee product, weekday and time of day.

## 📊 Key Business Insights

Based on the analysis of 3,547 transactions:

| Metric | Result |
|---|---:|
| Total Transactions | 3,547 |
| Total Revenue | 112,245.58 |
| Average Transaction Value | 31.65 |
| Highest Revenue Month | March |
| Lowest Revenue Month | April |
| Highest Revenue Day | Tuesday |
| Busiest Hour | 10 AM |
| Highest Revenue Product | Latte |
| Most Ordered Product | Americano with Milk |

Additional findings:

- Latte contributed approximately 23.94% of total revenue.
- Americano with Milk recorded the highest order volume.
- Night generated the highest revenue among the three time-of-day categories, although the difference was small.
- Espresso recorded the lowest total revenue among the products.

*Note: Currency is not specified in the dataset.*

## 💡 Business Recommendations

Based on the observed sales patterns:

1. **Inventory Planning:** Monitor the demand for popular products such as Americano with Milk and Latte to maintain sufficient stock.
2. **Staff Management:** Plan staffing according to peak business hours, particularly around 10 AM.
3. **Product Strategy:** Evaluate the performance of lower-selling products and consider suitable promotions or product improvements.
4. **Monthly Performance:** Investigate factors contributing to stronger performance in March and weaker performance in April.
5. **Sales Optimisation:** Use the dashboard to monitor sales trends and support better operational decisions.

## 📈 Dashboard Preview

<!-- Add your Power BI dashboard screenshot below -->

![Coffee Sales Dashboard](dashboard_screenshot.png)

## 📁 Repository Structure

```text
Coffee-Sales-Analysis/
│
├── Dataset/
│   └── Coffe_sales.csv
│
├── Python/
│   └── coffee_sales_analysis.ipynb
│
├── SQL/
│   └── coffee_sales_queries.sql
│
├── PowerBI/
│   ├── Coffee_Sales_Dashboard.pbix
│   └── dashboard_screenshot.png
│
├── Report/
│   ├── Coffee_Sales_Report.pdf
│   └── Coffee_Sales_Presentation.pptx
│
└── README.md
```

*The structure above represents the planned organisation of the project. Only files actually included in the repository will be available.*

## 🚀 Conclusion

This project demonstrates an end-to-end data analytics workflow, starting from raw transactional data and progressing through data cleaning, database management, SQL-based business analysis and interactive visualisation.

By combining Python, PostgreSQL, SQL and Power BI, the project showcases how data can be transformed into meaningful business insights to support informed decision-making.

## 🔮 Future Scope

- Integrate customer-level data for deeper purchasing behaviour analysis.
- Develop sales forecasting models using machine learning.
- Analyse seasonal trends and product demand.
- Incorporate inventory and profit data for more comprehensive business analysis.

---

**Developed by:** Sujal Chand  
**Branch:** Artificial Intelligence & Machine Learning  
**College:** Lokmanya Tilak College of Engineering

⭐ If you find this project useful, feel free to explore the repository!
