# Customer Segmentation & RFM Analytics

**Retail Customer Analytics | Python | Pandas | PostgreSQL | Power BI**

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.x-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python"/>
  <img src="https://img.shields.io/badge/Pandas-Data%20Analysis-150458?style=for-the-badge&logo=pandas&logoColor=white" alt="Pandas"/>
  <img src="https://img.shields.io/badge/PostgreSQL-Database-4169E1?style=for-the-badge&logo=postgresql&logoColor=white" alt="PostgreSQL"/>
  <img src="https://img.shields.io/badge/SQL-Analysis-025E8C?style=for-the-badge&logo=postgresql&logoColor=white" alt="SQL"/>
  <img src="https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" alt="Power BI"/>
</p>

---

## Overview

Retail transaction data provides a record of purchases, but it does not automatically explain which customers contribute the most value, which ones are becoming inactive, or where retention efforts should be focused.

This project applies **RFM (Recency, Frequency, Monetary) analysis** to historical retail transactions to evaluate customer purchasing behaviour and develop actionable customer segments.

The analysis follows an end-to-end workflow:

**Python → Pandas → PostgreSQL → SQL → RFM Analysis → Customer Segmentation → Power BI**

The final output is a customer-level analytical dataset and an interactive Power BI report covering customer value, purchasing engagement, retention and reactivation opportunities.

---

## Business Problem

An online retail business has accumulated a large volume of historical customer transaction data but lacks a clear understanding of how its customers differ in purchasing behaviour, engagement and overall value.

Without a structured view of customer activity, the marketing team may struggle to identify its most valuable customers, recognize customers showing signs of inactivity, and determine where retention and reactivation efforts should be prioritized.

The analysis addresses five key questions:

1. Which customers demonstrate the strongest purchasing engagement and contribute the highest historical transaction value?
2. Which previously active customers show signs of declining engagement or prolonged inactivity?
3. How can customers be grouped according to their recency, purchase frequency and monetary value?
4. Which customer segments should be prioritized for retention, reactivation and repeat-purchase initiatives?
5. How can customer segments help the business prioritize marketing attention according to historical customer behaviour and value?

The objective is to convert transaction-level records into meaningful customer segments and provide a data-driven basis for customer retention and engagement strategies.

---

## Strategic Retention Priorities

The customer segments provide different opportunities for retention, engagement and reactivation.

Based on the historical RFM profiles:

- **Champions:** Combine recent purchases, high frequency and high monetary value. They are important candidates for loyalty and retention initiatives.
- **Big Spenders:** Represent a smaller customer group with high historical monetary value. Protecting these customer relationships may be worthwhile.
- **Loyal Customers:** Demonstrate repeat-purchase behaviour and provide opportunities for continued engagement.
- **At Risk:** Have meaningful historical purchasing activity but longer periods since their last purchase. They are important candidates for reactivation testing.
- **Potential Loyalists:** Have purchased relatively recently but show limited repeat-purchase behaviour, creating an opportunity to encourage additional purchases.
- **Lost Customers:** Have long purchase recency and comparatively weak historical engagement. Reactivation efforts should be selective.

### Marketing ROI limitation

This analysis identifies customer segments and potential campaign priorities. It does not establish actual campaign effectiveness or determine an optimal marketing budget.

Calculating campaign ROI would require campaign costs, customer responses, incremental revenue and contribution data.

A campaign evaluation could use:

**Campaign ROI = ((Incremental Contribution − Campaign Cost) / Campaign Cost) × 100%**

The effectiveness of the recommended strategies would need to be established through campaign tracking or controlled experiments.

---

## Power BI Dashboard

The Power BI report contains four analytical pages and a separate home page for navigation and project context.

### 1. Home

![Home Page](assets/home_page.png)

Provides project context, dataset information, analysis period and report navigation.

### 2. Customer Overview

![Customer Overview](assets/customer_overview.png)

Provides an overview of the customer base through:

- Total Customers
- Total Sales Value
- Total Orders
- Average Recency
- Customer Count by Segment
- Revenue by Customer Segment
- Customer Segment Distribution

### 3. RFM Analysis

![RFM Analysis](assets/RFM_Analysis.png)

Examines customer purchasing behaviour through:

- Average Recency by Segment
- Average Frequency by Segment
- Average Monetary Value by Segment
- Customer Count by RFM Score
- Segment-level RFM summary

### 4. Customer Segmentation & Business Actions

![Customer Segmentation](assets/customer_segmentation_&_business_actions.png)

Connects customer segments with potential business actions through:

- Customers Needing Attention
- Champions Percentage
- At Risk Customers
- Lost Customers Percentage
- Interactive Segment Filtering
- Segment Recency vs Customer Value
- Recommended Actions by Segment

The report is interactive. The screenshots provide a preview of the report, while the `.pbix` file contains the complete Power BI dashboard.

---

## Dataset & Attribution

**Dataset:** Online Retail II

**Download Source:** [Kaggle – Online Retail II UCI](https://www.kaggle.com/datasets/mashlyn/online-retail-ii-uci)

**Original Citation:** Chen, D. (2012). Online Retail II [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5CG6D.

**Original Dataset License:** [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

**Analysis Period:** December 2009 – December 2011

**Original Dataset Records:** 1,067,371

The dataset contains historical retail transactions, including invoice numbers, product information, quantities, invoice dates, unit prices, customer IDs and countries.

The original dataset was cleaned and transformed for customer-level analysis. The analysis uses historical transaction value and does not represent the internal data of a specific retailer.

---

## Key Business Results

| KPI | Result |
|---|---:|
| Customers Analyzed | **5,868** |
| Total Sales Value | **17,219,836** |
| Total Orders | **36,813** |
| Average Recency | **200.07 days** |
| Champions | **1,291** |
| Loyal Customers | **607** |
| Potential Loyalists | **444** |
| Big Spenders | **323** |
| At Risk | **734** |
| Lost Customers | **1,503** |
| Others | **966** |

Total Sales Value is calculated as `Quantity × Price` from the cleaned transaction data. It represents recorded transaction value, not profit.

---

## Key Business Insights

### 1. 38.1% of customers are classified as At Risk or Lost

**2,237 of 5,868 customers (38.1%)** fall into these two segments:

| Segment | Customers |
|---|---:|
| At Risk | 734 |
| Lost Customers | 1,503 |
| **Combined** | **2,237** |

This indicates that a substantial portion of the analyzed customer base had relatively long periods since its last purchase.

**Business implication:** Retention and reactivation campaigns should distinguish between customers with meaningful historical purchasing activity and those with limited engagement.

### 2. Champions represent 22.0% of customers

**1,291 customers (22.0%)** are classified as Champions.

Their average RFM profile:

| Metric | Value |
|---|---:|
| Average Recency | **19.14 days** |
| Average Frequency | **17.05 orders** |
| Average Monetary Value | **9,086.87** |

These customers combine recent purchasing activity, frequent orders and high historical transaction value.

**Business implication:** Champions are suitable candidates for loyalty benefits, personalization and retention-focused engagement.

### 3. Lost Customers demonstrate weaker purchasing engagement

The **1,503 Lost Customers** have the following average profile:

| Metric | Value |
|---|---:|
| Recency | **456.08 days** |
| Frequency | **1.25 orders** |
| Monetary Value | **371.27** |

Compared with Champions, this segment shows substantially longer purchase recency and lower historical purchase frequency and value.

**Business implication:** Win-back campaigns should be selective and take historical customer value into account.

### 4. Big Spenders represent a small but valuable segment

There are **323 Big Spenders**, representing approximately **5.5%** of the customer base.

Their average monetary value is **7,462.90**.

**Business implication:** Customer count alone should not determine marketing priority. Historical monetary value should also be considered when planning retention initiatives.

### 5. Potential Loyalists offer an opportunity to increase repeat purchases

There are **444 Potential Loyalists** with the following average profile:

| Metric | Value |
|---|---:|
| Recency | **27.14 days** |
| Frequency | **1.47 orders** |
| Monetary Value | **475.30** |

Their recent purchasing activity and relatively low order frequency suggest an opportunity to encourage repeat purchases.

**Business implication:** Product recommendations, relevant bundles and post-purchase engagement could be tested to encourage additional orders.

---

## Business Recommendations

The RFM segments support the following customer engagement strategies:

| Customer Segment | Recommended Action | Objective |
|---|---|---|
| Champions | Loyalty benefits, early access and personalization | Retention |
| Loyal Customers | Cross-selling, upselling and engagement | Increase customer value |
| Potential Loyalists | Product recommendations and repeat-purchase incentives | Increase frequency |
| Big Spenders | High-value retention and targeted re-engagement | Protect customer value |
| At Risk | Personalized reactivation campaigns | Recover engagement |
| Lost Customers | Selective, low-cost win-back campaigns | Test reactivation |
| Others | Monitor purchasing behaviour | Identify opportunities |

### Reactivate At Risk Customers

The At Risk segment contains 734 customers with the following average profile:

- Recency: **370.62 days**
- Frequency: **4.05 orders**
- Monetary Value: **1,028.88**

Their purchasing history is stronger than that of Lost Customers, making them an important segment for reactivation testing.

Potential approaches include personalized email campaigns, relevant product recommendations, reminder campaigns and targeted offers.

Campaign performance should be evaluated using reactivation rate, repeat-purchase rate, revenue per reactivated customer and incremental contribution.

### Retain Champions and High-Value Customers

Champions and Big Spenders can be considered for differentiated retention strategies.

Potential approaches include loyalty rewards, exclusive access, personalized recommendations and targeted engagement.

The objective is to protect existing customer relationships rather than assuming that high historical transaction value guarantees future purchases.

### Develop Potential Loyalists

Potential Loyalists have relatively recent purchasing activity but limited order frequency.

Relevant product recommendations, bundles and post-purchase follow-ups can be tested to encourage a second or subsequent purchase.

A possible customer-development path is:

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

### Differentiate Win-Back Efforts

Inactive customers should not automatically receive the same level of marketing investment.

```text
Long Recency + High Historical Value
                ↓
       Higher-Priority Win-Back

Long Recency + Low Historical Value
                ↓
        Lower-Cost Win-Back
```

This approach uses historical customer behaviour to guide reactivation priorities. Actual campaign investment should depend on measured results and campaign costs.

---

## RFM Methodology

The analysis uses three customer-level metrics to describe historical purchasing behaviour.

### Recency

Measures how recently a customer made a purchase.

```text
Recency = Analysis Date − Last Purchase Date
```

Lower values indicate more recent purchasing activity.

**Analysis Date:** 9 December 2011

### Frequency

Measures how often a customer placed an order.

```text
Frequency = Number of Distinct Orders
```

Higher values indicate more frequent purchasing activity.

### Monetary

Measures the total transaction value generated by a customer.

```text
Monetary = Σ (Quantity × Price)
```

The analysis measures transaction value rather than profit because complete cost and margin data are not available.

---

## RFM Scoring

Customers were divided into five score groups using SQL `NTILE(5)`.

**Recency**

Lower recency values receive higher scores:

- 5 = Most recent
- 1 = Least recent

**Frequency and Monetary**

Higher values receive higher scores:

- 5 = Highest
- 1 = Lowest

The three scores are combined into an RFM code.

For example:

```text
545
```

represents:

- Recency = 5
- Frequency = 4
- Monetary = 5

---

## Customer Segmentation

The RFM scores were converted into seven business-oriented segments using rule-based classification.

| Segment | Customer Profile | Business Objective |
|---|---|---|
| Champions | Recent, frequent and high-value | Retain and reward |
| Loyal Customers | Recent repeat customers | Increase engagement |
| Potential Loyalists | Recent, lower-frequency customers | Encourage repeat purchases |
| Big Spenders | High historical monetary value | Protect customer value |
| At Risk | Less-recent customers with meaningful purchase history | Reactivate |
| Lost Customers | Long recency and low purchase frequency | Selective win-back |
| Others | Mixed RFM characteristics | Monitor and nurture |

---

## Data Cleaning & Preparation

The source dataset contained **1,067,371 transaction records**.

The preparation process included:

### 1. Duplicate Removal

- Original records: **1,067,371**
- After duplicate removal: **1,033,036**

### 2. Missing Customer IDs

Rows without Customer IDs were excluded from customer-level analysis.

- Remaining records: **797,885**

### 3. Non-Product Transactions

Records associated with postage, carriage, discounts and adjustment entries were excluded.

### 4. Returns and Cancellations

Negative-quantity records representing returns or cancellations were excluded from purchase-based RFM calculations.

```text
Quantity > 0
```

### 5. Invalid Prices

Transactions with non-positive prices were excluded from transaction-value calculations.

### 6. Data Standardization

- Invoice Date → Date/Time
- Customer ID → Integer
- Quantity → Integer
- Price → Numeric
- Description → Cleaned text

After the preparation steps, the final cleaned transaction dataset contained:

**777,239 transaction records**

The customer-level RFM dataset contained:

**5,868 customers**

---

## End-to-End Analytics Workflow

```text
Raw Transaction Data
        ↓
Data Profiling
        ↓
Data Cleaning with Python & Pandas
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

## Tools & Technologies

| Technology | Application |
|---|---|
| Python | Data profiling and cleaning |
| Pandas | Data manipulation and transformation |
| PostgreSQL | Database storage and analysis |
| SQL | Validation, RFM calculation and segmentation |
| Power BI | Interactive reporting and visualization |
| GitHub | Project documentation and version control |

---

## Data Validation

Validation checks were performed throughout the project to ensure consistency between the cleaned transaction data, customer-level calculations and final segments.

Checks included:

- Exact duplicate records
- Missing Customer IDs
- Missing values in relevant fields
- Date-range validation
- Customer count reconciliation
- Unique customer validation
- RFM row-count validation
- Segment reconciliation

**Final customer validation:**

```text
RFM Customers       = 5,868
Unique Customer IDs = 5,868
```

**Segment reconciliation:**

```text
1,291 + 607 + 444 + 323 + 734 + 1,503 + 966
= 5,868
```

---

## Project Structure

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
└── README.md
```

---

## Limitations

**Historical data:** The dataset covers December 2009 to December 2011. Findings describe historical customer behaviour and should not be treated as evidence of current retail patterns.

**Descriptive analysis:** RFM identifies purchasing patterns but does not establish why customers become inactive or prove that a particular campaign will change their behaviour.

**No profit data:** Complete cost and margin information is unavailable. The analysis measures transaction value rather than profitability.

**Analyst-defined segments:** Segment definitions are based on the scoring and classification rules used in this project. A retailer may need to adjust them according to its purchasing cycle and customer lifecycle.

**No campaign experiment:** The recommended actions are hypotheses. Their effectiveness would need to be evaluated through campaign measurement or controlled experimentation.

**No campaign ROI:** The available data does not contain campaign costs, responses or incremental contribution. Actual campaign ROI and optimal marketing budget allocation cannot be established.

---

## Future Enhancements

Potential extensions include:

- Customer Lifetime Value analysis
- Cohort retention analysis
- Churn prediction
- Product affinity analysis
- Market basket analysis
- Customer profitability analysis
- Campaign response measurement
- Segment migration tracking
- Automated RFM refresh
- Predictive customer reactivation
- Campaign-level ROI analysis

---

## Skills Demonstrated

**Data Analytics:** Data profiling, data cleaning, exploratory analysis and data validation.

**Python:** Pandas, data transformation and data quality checks.

**SQL / PostgreSQL:** Aggregations, `GROUP BY`, `CASE`, window functions, `NTILE`, date calculations, customer-level analysis and RFM calculations.

**Power BI:** KPI design, interactive slicers, report navigation, customer segmentation and business-focused visualization.

**Business Analysis:** Customer value analysis, retention analysis, reactivation opportunities, customer segmentation, marketing prioritization and translating findings into business actions.

---

## Conclusion

This project converts more than one million historical retail transaction records into a customer-level view of purchasing behaviour.

The analysis identifies 5,868 customers across seven RFM segments, highlighting differences in purchase recency, frequency and historical transaction value.

Two areas stand out:

- **Customer retention:** Champions and other high-value customers represent important audiences for continued engagement.
- **Customer reactivation:** At Risk and Lost Customers account for 38.1% of the analyzed customer base and warrant differentiated reactivation strategies.

The resulting customer segments provide a structured starting point for retention and engagement planning. The effectiveness of those strategies would need to be established through actual campaign measurement.

<p align="center">
  <b>Built with Python • Pandas • PostgreSQL • SQL • Power BI</b>
</p>