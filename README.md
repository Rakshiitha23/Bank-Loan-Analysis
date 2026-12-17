### 🏦 Bank Loan Analytics | Python • MYSQL • Power BI


An end-to-end data analytics project examining **38,576 financial loan applications** from 2021. This project demonstrates a complete ETL and analytics workflow—from raw data cleaning and feature engineering in **Python**, to risk and KPI modeling in **MySQL**, to an interactive multi-page dashboard in **Power BI**.

## 🎯 Project Objectives

- Analyze overall loan application performance.
- Evaluate total funded loan amounts and total amounts received.
- Compare Good Loans and Bad Loans.
- Understand loan repayment status and portfolio quality.
- Analyze borrower profiles based on income, employment length, and home ownership.
- Examine loan distribution across states, grades, and purposes.
- Identify patterns in interest rates and Debt-to-Income (DTI) ratios.
- Build interactive dashboards for data-driven financial analysis.

## 🛠️ Tools & Technologies
* **Python:** `pandas`, `numpy`, `pymysql`, `sqlalchemy`
* **Database & Querying:** MySQL (`Financial_loan` database, `loan` table)
* **Data Visualization:** Power BI Desktop
  
## 🔄 Project Workflow

The project follows a structured end-to-end analytics pipeline.

```text
Raw Financial Loan Dataset
           |
           ▼
     Python Analysis
           |
           ▼
 Data Cleaning & Preprocessing
           |
           ▼
   Cleaned CSV Dataset
           |
           ▼
         MYSQL
           |
           ▼
 SQL Queries & Analysis
           |
           ▼
     Microsoft Power BI
           |
           ▼
 Interactive Dashboards & Insights
```
## 🐍 1. Python – Data Cleaning & Exploratory Data Analysis
- **Standardization:** Converted all column names to lowercase and stripped extra whitespace across categorical text fields.Handling Missing & Duplicate.
- **Data:** Verified zero duplicate records and filled 1,438 missing emp_title values with 'Unknown'.
- **Data Type Conversion:** Parsed date columns (issue_date, last_credit_pull_date, last_payment_date, next_payment_date) and extracted numeric values for emp_length_years and term_months.
- **Feature Engineering:** Created issue_year, issue_month_no, issue_month, issue_month_name, loan_quality (Good Loan for Fully Paid/Current, Bad Loan for Charged Off), and income_band (<40K, 40K-60K, 60K-80K, 80K-100K, 100K+).
- **Quality Assurance & Loading:** Ran automated assertions (unique loan IDs, non-null interest rates, positive loan amounts, non-negative DTI), exported Financial_loan_dataset_cleaned.csv, and uploaded the dataset to MySQL (Financial_loan.loan).

## 🐘 2. MYSQL – Database Management & SQL Analysis
Structured SQL queries covering:
- **Overall KPIs:** Total applications, total funded amount, total amount received, average interest rate, and average DTI.
- **Loan Quality Breakdown:** Good Loan vs. Bad Loan counts, percentages, funded amounts, and received amounts.
- **Time-Series Trends:** Monthly loan application volume, funding, and repayment trends.
- **Risk & Default Analysis:** Charged-off rates segmented by loan purpose, credit grade, loan term (36 vs. 60 months), home ownership, top 10 states, and DTI category (Low <10%, Medium 10%–20%, High >=20%).

## 📈 3. Power BI – Interactive Dashboard Development

Power BI Dashboard (Bank_loan_Analysis.pbix)A 4-page interactive report built on top of the cleaned dataset, featuring dynamic slicers and KPI cards to track portfolio health, borrower demographics, and default risk.

## 📊 Snapshot of Dataset Metrics
Based on the cleaned financial loan dataset:

| Metric | Value |
|---|---:|
| Total Loan Applications | 38,576 |
| Good Loan Applications | 33,243 |
| Bad Loan Applications | 5,333 |
| Good Loan Percentage | 86.18% |
| Bad Loan Percentage | 13.82% |
| Total Funded Amount | Approximately $436M |
| Total Amount Received | Approximately $473M |
| Fully Paid Loans | 32,145 |
| Charged Off Loans | 5,333 |
| Current Loans | 1,098 |

### 📊 Key Business Insights
• 86.18% of loans were classified as good loans, while 13.82% were charged off.

• Loan applications increased from 2,332 in January to 4,314 in December 2021.

• Debt consolidation was the most popular loan purpose, accounting for 47.22% of applications.

• Grade G loans had the highest charge-off rate at 31.31%, compared with 5.70% for Grade A.

• 60-month loans had a higher charge-off rate (22.34%) than 36-month loans (10.71%).

• Small-business loans recorded the highest charge-off rate among major loan purposes at 25.62%.

• California had the highest loan application volume.

## 📸 Dashboard Preview

### Page 1: Executive Summary
![Executive Overview](https://github.com/Rakshiitha23/Bank-Loan-Analysis/blob/main/Executive%20Summary.png)

### Page 2: Loan Quality & Risk
![Loan Quality & Risk](https://github.com/Rakshiitha23/Bank-Loan-Analysis/blob/main/Loan%20Quality%20%26%20Risk.png)

### Page 3: Borrower Analysis
![Borrower Analysis](https://github.com/Rakshiitha23/Bank-Loan-Analysis/blob/main/Borrower%20Analysis.png)

### Page 4: Geographic Analysis
![Geographic Analysis](https://github.com/Rakshiitha23/Bank-Loan-Analysis/blob/main/Geographic%20Analysis.png)

## 👩‍💻 Author

Rakshitha

Aspiring Data Analyst
