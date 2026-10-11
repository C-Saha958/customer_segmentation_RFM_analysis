# 📊 Customer Segmentation & RFM Analytics

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.x-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python"/>
  <img src="https://img.shields.io/badge/Pandas-Data%20Analysis-150458?style=for-the-badge&logo=pandas&logoColor=white" alt="Pandas"/>
  <img src="https://img.shields.io/badge/PostgreSQL-Database-4169E1?style=for-the-badge&logo=postgresql&logoColor=white" alt="PostgreSQL"/>
  <img src="https://img.shields.io/badge/SQL-Analysis-025E8C?style=for-the-badge&logo=postgresql&logoColor=white" alt="SQL"/>
  <img src="https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" alt="Power BI"/>
</p>

<p align="center">
  <b>Turning customer purchase behavior into actionable business insights</b>
</p>

---

## 📌 Overview

Retail businesses generate large volumes of transaction data, but transaction records alone do not provide enough visibility into customer behavior.

This project uses **RFM (Recency, Frequency, Monetary) analysis** to transform transaction-level retail data into customer-level segments and actionable business strategies.

The analysis follows an end-to-end workflow:

**Python → Pandas → PostgreSQL → SQL → RFM Analysis → Customer Segmentation → Power BI**

The project focuses on understanding customer value, identifying inactive or at-risk customers, and determining where retention and reactivation efforts could be prioritized.

---

# 🎯 Business Problems

The analysis addresses six practical customer-management problems that a retail business could face.

## 1. Identifying High-Value Customers

A business needs to identify customers who purchase recently, purchase frequently and generate high transaction value.

**Business question:**

> Which customers demonstrate the strongest combination of engagement and customer value?

---

## 2. Detecting Customers at Risk of Inactivity

Customers can gradually become inactive after previously demonstrating meaningful purchasing behavior.

**Business question:**

> Which customers have valuable purchase history but have not purchased recently?

---

## 3. Re-Engaging Inactive Customers

Inactive customers are not equally valuable. Some may have strong historical purchasing behavior, while others may have purchased only once.

**Business question:**

> How can inactive customers be grouped so reactivation efforts can be targeted according to historical behavior and value?

---

## 4. Increasing Repeat Purchases

Some customers have purchased recently but have not yet developed strong repeat-purchase behavior.

**Business question:**

> Which customers could be encouraged to purchase again and develop stronger loyalty?

---

## 5. Protecting High-Value Customer Relationships

High-value customers may require different retention strategies from low-engagement customers.

**Business question:**

> Which customer groups should receive retention-focused treatment to protect existing customer value?

---

## 6. Improving Marketing Resource Allocation

A single campaign or offer may not be equally relevant to the entire customer base.

**Business question:**

> How can customer segments be used to prioritize retention, engagement and reactivation efforts?

---

# 💼 Strategic Retention Question

## Which customer segments should be prioritized for retention, and how should marketing resources be allocated?

### Analytical answer

Based on historical customer behavior, **Champions** and **Big Spenders** are the strongest candidates for high-priority retention because they demonstrate high customer value and/or strong purchasing engagement.

**Champions** are particularly important because they combine:

* Recent purchasing activity
* High purchase frequency
* High monetary value

**Big Spenders** are also strategically important because their average monetary value is high even though the segment is smaller.

For reactivation, **At Risk customers should generally receive higher priority than Lost Customers** because they have stronger historical purchase activity.

A practical prioritization framework is:

| Segment                 | Priority  | Rationale                                    |
| ----------------------- | --------- | -------------------------------------------- |
| **Champions**           | Very High | Recent, frequent and high-value              |
| **Big Spenders**        | Very High | High historical customer value               |
| **Loyal Customers**     | High      | Strong repeat-purchase behavior              |
| **At Risk**             | High      | Previous engagement with declining recency   |
| **Potential Loyalists** | Medium    | Recent customers with growth potential       |
| **Lost Customers**      | Selective | Long recency and lower historical engagement |
| **Others**              | Monitor   | Mixed behavioral characteristics             |

### Important ROI limitation

The current analysis **cannot calculate actual campaign ROI or determine an evidence-based percentage budget allocation**.

Actual ROI would require additional campaign-level information such as:

* Campaign cost
* Customers targeted
* Customer response/conversion
* Incremental revenue
* Incremental profit

Therefore, this project provides a **data-driven prioritization framework**, rather than claiming that a specific segment will generate the highest campaign ROI.

A real marketing team could use these segments to design campaigns and then compare:

**Incremental Profit ÷ Campaign Cost**

to determine the actual highest-ROI segment.

---

# 📊 Power BI Dashboard

The Power BI report converts the customer analysis into an interactive business dashboard.

## 🏠 Home

![Home Page](assets/home_page.png)

Provides:

* Project overview
* Dataset information
* Analysis period
* Report navigation

---

## 📊 Customer Overview

![Customer Overview](assets/customer_overview.png)

Provides a high-level view of:

* Total Customers
* Total Sales Value
* Total Orders
* Average Recency
* Customer Count by Segment
* Revenue by Customer Segment
* Customer Segment Distribution

---

## 📈 RFM Analysis

![RFM Analysis](assets/RFM_Analysis.png)

Analyzes:

* Average Recency by Segment
* Average Frequency by Segment
* Average Monetary Value by Segment
* Customer Count by RFM Score
* Segment-level RFM summary

---

## 🎯 Customer Segmentation & Business Actions

![Customer Segmentation](assets/customer_segmentation_&_business_actions.png)

Focuses on turning segmentation into business actions through:

* Customers Needing Attention
* Champions %
* At Risk Customers
* Lost Customers %
* Interactive segment filtering
* Segment Recency vs Customer Value
* Recommended actions by segment

> The Power BI report is interactive. Screenshots provide a quick GitHub preview, while the `.pbix` file contains the complete interactive dashboard.

---

# 📂 Dataset

**Dataset:** Online Retail II

**Downloaded from:** Kaggle — Online Retail II UCI

**Analysis period:** December 2009 – December 2011

**Original dataset rows:** 1,067,371

The dataset contains transaction-level retail information including:

* Invoice
* Stock Code
* Product Description
* Quantity
* Invoice Date
* Unit Price
* Customer ID
* Country

> This project uses publicly available data and does not represent the internal data of a specific company.

---

# 📈 Key Business Results

| KPI                     |          Result |
| ----------------------- | --------------: |
| **Customers Analyzed**  |       **5,868** |
| **Total Sales Value**   |  **17,219,836** |
| **Total Orders**        |      **36,813** |
| **Average Recency**     | **200.07 days** |
| **Champions**           |       **1,291** |
| **Loyal Customers**     |         **607** |
| **Potential Loyalists** |         **444** |
| **Big Spenders**        |         **323** |
| **At Risk**             |         **734** |
| **Lost Customers**      |       **1,503** |
| **Others**              |         **966** |

> Total Sales Value is calculated as `Quantity × Price` from the cleaned transaction data and represents transaction value/revenue, not profit.

---

# 🔎 Key Business Insights

## 1. 38.1% of customers fall into At Risk or Lost segments

**2,237 of 5,868 customers (38.1%)** are classified as:

* At Risk: **734**
* Lost Customers: **1,503**

This indicates a substantial portion of the analyzed customer base has relatively long periods since their last purchase.

### Business implication

The business could investigate targeted reactivation strategies rather than using the same campaign for every inactive customer.

---

## 2. Champions represent 22.0% of the customer base

**1,291 customers (22.0%)** are classified as Champions.

Their average profile:

| Metric                 |            Value |
| ---------------------- | ---------------: |
| Average Recency        |   **19.14 days** |
| Average Frequency      | **17.05 orders** |
| Average Monetary Value |     **9,086.87** |

These customers combine recent activity, repeat purchasing and high transaction value.

### Business implication

Champions should be considered a priority retention audience, with emphasis on loyalty, personalization and relationship strengthening.

---

## 3. Lost Customers show substantially weaker engagement

The **1,503 Lost Customers** have an average:

* Recency of **456.08 days**
* Frequency of **1.25 orders**
* Monetary value of **371.27**

This profile is substantially weaker than that of Champions.

### Business implication

Win-back investment should be selective and based on historical customer value rather than treating all inactive customers equally.

---

## 4. Big Spenders are smaller in number but high in value

There are **323 Big Spenders**, representing approximately **5.5%** of customers.

Their average monetary value is:

**7,462.90**

### Business implication

Segment size alone should not determine marketing priority. Both customer volume and historical value should be considered.

---

## 5. Potential Loyalists provide an opportunity to increase frequency

There are **444 Potential Loyalists**.

Average profile:

* Recency: **27.14 days**
* Frequency: **1.47 orders**
* Monetary: **475.30**

These customers are relatively recent but have limited repeat-purchase behavior.

### Business implication

They can be targeted with strategies designed to encourage additional purchases and move them toward stronger loyalty segments.

---

# 💡 Business Recommendations

| Segment                 | Recommended Action                                      | Primary Objective      |
| ----------------------- | ------------------------------------------------------- | ---------------------- |
| **Champions**           | Loyalty benefits, early access, personalization         | Retention              |
| **Loyal Customers**     | Cross-sell, upsell and engagement                       | Increase value         |
| **Potential Loyalists** | Recommendations, bundles and repeat-purchase incentives | Increase frequency     |
| **Big Spenders**        | Targeted re-engagement and high-value retention         | Protect customer value |
| **At Risk**             | Personalized reactivation campaigns                     | Recover engagement     |
| **Lost Customers**      | Selective, low-cost win-back campaigns                  | Test reactivation      |
| **Others**              | Monitor behavior and nurture                            | Identify opportunities |

---

## 1. Prioritize At Risk Customers for Reactivation Testing

At Risk customers have:

* **734 customers**
* Average recency: **370.62 days**
* Average frequency: **4.05 orders**
* Average monetary value: **1,028.88**

Their historical purchasing behavior is stronger than that of Lost Customers.

### Suggested actions

* Personalized email campaigns
* Relevant product recommendations
* Reminder campaigns
* Targeted reactivation offers
* Personalized bundles

Campaign performance should be measured using:

**Reactivation Rate → Repeat Purchase Rate → Revenue per Reactivated Customer → Campaign Cost → Incremental Revenue**

---

## 2. Protect Champions Through Retention and Loyalty

Champions already demonstrate strong engagement.

Potential strategies include:

* Loyalty rewards
* Exclusive access
* Personalized recommendations
* Early access to products
* Cross-sell opportunities
* Recognition-based benefits

The objective is to protect existing customer value and deepen engagement.

---

## 3. Develop Potential Loyalists into Repeat Customers

A practical customer-development path is:

```text
Potential Loyalist
        ↓
Second Purchase
        ↓
Repeat Purchase
        ↓
Loyal Customer
        ↓
Champion
```

Potential interventions include:

* Post-purchase follow-up
* Relevant product recommendations
* Bundles
* Cross-selling
* Personalized offers

---

## 4. Differentiate High-Value and Low-Value Win-Back

Not every inactive customer should receive the same level of marketing investment.

```text
Long Recency + High Historical Value
                ↓
       Higher-Priority Win-back

Long Recency + Low Historical Value
                ↓
        Lower-Cost Win-back
```

This framework helps align marketing effort with historical customer value.

---

# 📐 RFM Methodology

## Recency

Measures how recently a customer made a purchase.

```text
Recency = Analysis Date − Last Purchase Date
```

Lower values indicate more recent purchasing activity.

**Analysis date:** 9 December 2011

## Frequency

Measures the number of distinct orders associated with a customer.

```text
Frequency = Number of Distinct Orders
```

Higher frequency indicates stronger repeat-purchase behavior.

## Monetary

Measures transaction value generated by the customer.

```text
Monetary = Σ (Quantity × Price)
```

The analysis focuses on transaction value rather than profit because complete cost and margin data are not available.

---

# ⭐ RFM Scoring

Customers were divided into five score groups using SQL `NTILE(5)`.

### Recency

Because lower recency is better:

* **5 = most recent**
* **1 = least recent**

### Frequency & Monetary

Higher values receive higher scores:

* **5 = highest**
* **1 = lowest**

The three scores were combined into an RFM code.

Example:

```text
545
```

means:

* Recency = 5
* Frequency = 4
* Monetary = 5

---

# 👥 Customer Segmentation

RFM scores were converted into business-oriented segments using rule-based logic.

| Segment                 | Customer Profile                              | Business Objective          |
| ----------------------- | --------------------------------------------- | --------------------------- |
| **Champions**           | Recent, frequent and high-value               | Retain and reward           |
| **Loyal Customers**     | Recent repeat customers                       | Increase engagement         |
| **Potential Loyalists** | Recent, low-frequency customers               | Encourage repeat purchases  |
| **Big Spenders**        | High-value customers with lower recency       | Re-engage and protect value |
| **At Risk**             | Less-recent customers with meaningful history | Reactivate                  |
| **Lost Customers**      | Low-frequency customers with long recency     | Selective win-back          |
| **Others**              | Mixed RFM characteristics                     | Monitor and nurture         |

---

# 🧹 Data Cleaning

The source dataset contained **1,067,371 transaction rows**.

The cleaning process included:

### Duplicate Removal

* Original rows: **1,067,371**
* After duplicate removal: **1,033,036**

### Missing Customer IDs

Rows without Customer ID were excluded from customer-level analysis.

* Remaining rows: **797,885**

### Non-Product Transactions

Excluded entries related to:

* Postage
* Carriage
* Discounts
* Adjustment records

### Returns and Cancellations

Negative quantities were identified as returns/cancellations and excluded from purchase-based RFM calculations.

```text
Quantity > 0
```

### Invalid Prices

Transactions with non-positive prices were excluded from revenue/value analysis.

### Standardization

* Invoice Date → Date/Time
* Customer ID → Integer
* Quantity → Integer
* Price → Numeric
* Description → Cleaned text

Final cleaned transaction dataset:

**777,239 transaction rows**

Final customer-level RFM dataset:

**5,868 customers**

---

# 🔄 End-to-End Analytics Workflow

```text
Raw Transaction Data
        ↓
Data Profiling
        ↓
Data Cleaning
        ↓
PostgreSQL Database
        ↓
SQL Validation
        ↓
Customer-Level Aggregation
        ↓
RFM Calculation
        ↓
RFM Scoring
        ↓
Customer Segmentation
        ↓
Power BI Dashboard
        ↓
Business Insights
        ↓
Business Recommendations
```

---

# 🧰 Tools & Technologies

| Technology     | Usage                                        |
| -------------- | -------------------------------------------- |
| **Python**     | Data profiling and cleaning                  |
| **Pandas**     | Data manipulation and transformation         |
| **PostgreSQL** | Database storage and analysis                |
| **SQL**        | Validation, RFM calculation and segmentation |
| **Power BI**   | Interactive dashboard and reporting          |
| **GitHub**     | Documentation and version control            |

---

# ✅ Data Validation

Validation checks were performed throughout the project, including:

* Exact duplicate checks
* Missing Customer ID checks
* Missing-value validation
* Date-range validation
* Customer count reconciliation
* Unique customer validation
* RFM row-count validation
* Segment reconciliation

Final validation:

```text
RFM Customers       = 5,868
Unique Customer IDs = 5,868
```

Segment reconciliation:

```text
1,291 + 607 + 444 + 323 + 734 + 1,503 + 966
= 5,868
```

---

# 🗂️ Project Structure

```text
Customer_Segmentation_RFM/
│
├── data/
│   ├── Online Retail.csv
│   ├── Online_Retail_Cleaned.csv
│   └── customer_rfm_final.csv
│
├── notebooks/
│   ├── 01_data_profiling.ipynb
│   └── 02_data_cleaning.ipynb
│
├── sql/
│   ├── 01_data_validation.sql
│   ├── 02_customer_analysis.sql
│   ├── 03_rfm_calculation.sql
│   └── 04_segmentation.sql
│
├── Dashboard/
│   └── Customer_Segmentation_&_RFM_Analysis.pbix
│
├── assets/
│   ├── home_page.png
│   ├── customer_overview.png
│   ├── RFM_Analysis.png
│   └── customer_segmentation_&_business_actions.png
│
├── src/
│
└── README.md
```

---

# ⚠️ Limitations

### Historical Dataset

The dataset covers **December 2009 to December 2011**, so the findings describe this historical dataset rather than current retail behavior.

### Descriptive Analysis

RFM identifies behavioral patterns but does not establish causation.

The analysis cannot prove that a specific discount or campaign will cause a customer to return.

### No Profit Data

The dataset does not provide complete cost or margin information.

Therefore, the project analyzes **sales/transaction value**, not profitability.

### Analyst-Defined Segmentation

The segment rules are designed for business interpretation and could be changed by a real organization based on its purchasing cycle, customer lifecycle and commercial strategy.

### No Campaign Experiment

The recommendations are business hypotheses. Their actual effectiveness would need to be validated through campaign measurement or controlled experimentation.

### No Actual Campaign ROI

The project can identify retention and reactivation priorities based on historical customer behavior, but it cannot determine the actual ROI of a campaign or an optimal percentage budget allocation without campaign cost, response, incremental revenue and profit data.

---

# 🚀 Future Enhancements

Potential extensions include:

* Customer Lifetime Value analysis
* Cohort retention analysis
* Churn prediction
* Product affinity analysis
* Market basket analysis
* Customer profitability analysis
* Campaign response measurement
* Segment migration tracking
* Automated RFM refresh
* Predictive customer reactivation
* Campaign-level ROI analysis
* Marketing budget optimization based on experimental results

---

# 🎓 Skills Demonstrated

### Data Analytics

* Data profiling
* Data cleaning
* Exploratory analysis
* Data validation

### Python

* Pandas
* Data transformation
* Data quality checks

### SQL / PostgreSQL

* Aggregations
* `GROUP BY`
* `CASE`
* Window functions
* `NTILE`
* Date calculations
* Customer-level analysis
* RFM calculation

### Power BI

* KPI cards
* Interactive slicers
* Dashboard navigation
* Customer segmentation
* RFM analysis
* Business-focused visualization

### Business Analysis

* Customer value analysis
* Retention analysis
* Reactivation analysis
* Customer segmentation
* Marketing prioritization
* Translating analytical findings into business actions

---

# 🏁 Conclusion

This project transforms more than one million raw retail transactions into a customer-level analytics solution that helps answer:

**Who are the customers?**

**How do they behave?**

**Which customer groups are most valuable or inactive?**

**Which groups should receive retention, engagement or reactivation attention?**

The analysis highlights two major areas of focus:

### Protect Existing Customer Value

Champions and other high-value customers can be supported through retention, loyalty and personalized engagement.

### Investigate Reactivation Opportunities

At Risk and Lost Customers represent a significant portion of the customer base and can be evaluated through differentiated, measurable win-back strategies.

The overall analytical journey is:

```text
Transaction Data
      ↓
Customer Behavior
      ↓
RFM Scores
      ↓
Customer Segments
      ↓
Business Insights
      ↓
Targeted Actions
```

---

<p align="center">
  <b>Built with Python • SQL • PostgreSQL • Power BI</b>
</p>
