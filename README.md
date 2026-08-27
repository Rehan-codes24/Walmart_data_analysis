# Walmart Sales — Data Cleaning & SQL Business Analysis

A data cleaning + SQL analysis project on Walmart sales data, covering cleaning raw data in Python and answering business questions in SQL.

## 📌 About the Project

This project has two parts:
1. **Data Cleaning (Python/Pandas)** — raw Walmart sales data is cleaned and prepared for analysis in a Jupyter notebook.
2. **SQL Business Analysis** — a set of business problems (sales trends, branch/category performance, etc.) solved using SQL on the cleaned dataset.

## 🗂️ Dataset

- **Source:** Walmart sales dataset (raw + cleaned versions included)
- Typical retail-sales schema: branch, category, unit price, quantity, date/time, payment method, ratings

## 🛠️ Tools & Concepts Used

- Python: Pandas (data cleaning, exploration)
- Jupyter Notebook
- SQL: joins, `GROUP BY`/`HAVING`, aggregate functions, subqueries, window functions

## 📁 Repository Structure

```
├── README.md
├── WALMART_DATA_CLEANING.ipynb              # Data cleaning notebook
├── Walmart Business Problems.pdf            # Business questions list
├── Walmart Business Solution and Sql Query.sql   # SQL solutions to the questions
├── Walmart Project.png                      # Project overview/diagram image
├── walmart_raw_data.csv                     # Raw dataset
└── new_walmart_clean_data.csv               # Cleaned dataset used for SQL analysis
```

## 📊 Sample Business Questions Covered

- Which branch generates the highest revenue?
- Which product category performs best by sales and quantity?
- How do sales vary by payment method?
- What are the peak sales hours/days?
- Which customer type contributes the most revenue?

*(Full list of questions in `Walmart Business Problems.pdf`)*

## 🚀 How to Run

1. **Data cleaning:** Open `WALMART_DATA_CLEANING.ipynb` in Jupyter and run the cells to reproduce `new_walmart_clean_data.csv` from `walmart_raw_data.csv`.
2. **SQL analysis:** Load `new_walmart_clean_data.csv` into MySQL, then run `Walmart Business Solution and Sql Query.sql` in MySQL Workbench (or any SQL client).

## 👤 Author

**Rehan** — BCA (AI/ML) student, transitioning into Data Analytics.
[LinkedIn](www.linkedin.com/in/rehan-khan-7b9a86250) • [GitHub](https://github.com/Rehan-codes24])
