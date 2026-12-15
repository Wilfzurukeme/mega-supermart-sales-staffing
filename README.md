# Mega Supermart — Retail Sales and Staffing Efficiency Analysis

## Project Overview

This project examines retail sales performance and operational efficiency across 11 Mega Supermart stores using SQL and Power BI.

The analysis integrates sales transactions, product information, employee records, staff shifts, labour costs, employee absence and customer footfall to evaluate business performance and operational patterns.

MySQL Workbench 8.0 was used for data inspection, cleaning, preparation and analytical queries, while Microsoft Power BI Desktop was used for data modelling, DAX calculations and interactive dashboard development.

The project focuses on understanding sales and gross profit performance, labour efficiency, staffing coverage, overtime, employee absence and customer footfall, translating the findings into practical management insights and recommendations.

**Project:** RealCare Tech Mark Mentorship  
**Currency:** Canadian Dollars (CAD)

## Project Objectives

The objectives of this analysis were to:

1. Evaluate sales performance and gross profit across the 11 Mega Supermart stores.
2. Identify sales trends by product category, month, weekday and hour.
3. Assess labour efficiency using sales per worked labour hour.
4. Examine labour costs and overtime in relation to net sales.
5. Compare scheduled staffing levels with recorded customer footfall to identify potential staffing coverage gaps.
6. Examine patterns between employee absence, overtime and sales performance.
7. Assess the relationship between purchase transactions and recorded customer footfall.
8. Translate the analytical findings into practical recommendations for improving retail operations and management decisions.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| MySQL Workbench 8.0 | Data inspection, cleaning, preparation and SQL analysis |
| Microsoft Power BI Desktop | Data modelling, DAX calculations and dashboard development |
| SQL | Data querying, joining, aggregation, validation and business analysis |
| DAX | Creation of analytical measures and performance indicators |

## Dataset and Database Description

The project used a retail management database containing information from 11 Mega Supermart stores.

The analysis brought together seven principal tables:

| Table | Description |
|---|---|
| Employees_full | Employee information and workforce records |
| Products | Product details and product categories |
| SalesLineItems_full | Individual items recorded in sales transactions |
| SalesTransaction | Sales transaction records |
| StaffShift | Employee shift schedules, worked hours and labour information |
| StoreFootfall_Clean | Recorded customer footfall by store and time |
| Stores | Store identification and location details |

These datasets provided the foundation for analysing sales performance, product profitability, workforce activity, labour efficiency and customer footfall.

The analysis was conducted in Canadian Dollars (CAD).

## Key Business Questions

The analysis was guided by the following business questions:

1. Which stores generate the highest and lowest net sales and gross profit?
2. How do sales and profitability vary across product categories, months, weekdays and hours?
3. How efficiently are stores converting worked labour hours into sales?
4. What proportion of net sales is consumed by labour costs across stores?
5. How does overtime vary relative to sales performance?
6. How well do scheduled staffing levels align with recorded customer footfall?
7. What patterns exist between employee absence, overtime and sales performance?
8. How do purchase transactions compare with recorded customer footfall across stores?
9. What operational improvements could help management improve staffing decisions and retail performance?

## SQL Analysis and Data Preparation

MySQL Workbench 8.0 was used to inspect, validate, clean and analyse the project datasets before developing the Power BI dashboard.

The SQL workflow involved:

- **Data inspection:** Examining table structures, column names, data types, record counts and relationships.
- **Data quality assessment:** Checking for missing values, duplicate records, invalid dates, inconsistent data types and unmatched references.
- **Data preparation:** Correcting relevant data types, creating a date-only transaction field for date-based analysis and addressing unmatched product references.
- **Data transformation:** Combining relevant datasets and preparing analytical tables for business reporting.
- **Exploratory analysis:** Using SQL joins, aggregations, common table expressions (CTEs) and grouped comparisons to investigate sales, profitability, labour efficiency, overtime, absence and customer footfall.

### Important Data Handling Decisions

- Negative sales quantities were retained because they represented product returns and were included in net sales calculations.
- Three negative absence-hour records were retained for clarification rather than silently modified.
- An unknown-product placeholder (`PR9999`) was introduced for an unmatched product reference.
- Transactions with missing dates were retained in overall sales calculations but excluded from date-based trend analysis.
- Sales and staff-shift data were aggregated separately before combining results to avoid duplicated records and inflated totals when joining separate fact tables.

The original raw tables were preserved, while prepared datasets were used for subsequent analysis.

## Power BI Data Modelling and Dashboard Development

Microsoft Power BI Desktop was used to develop the analytical data model, create DAX measures and build interactive visualisations.

The data model integrated sales, product, store, employee, staff-shift and customer-footfall information to support analysis across different business dimensions.

### Key DAX Measures

The following measures were developed to evaluate business and operational performance:

- Net Sales (CAD)
- Total Scheduled Hours
- Total Worked Hours
- Total Absence Hours
- Total Overtime Hours
- Total Labour Cost (CAD)
- Sales per Worked Labour Hour
- Labour Cost as a Percentage of Net Sales
- Overtime Hours per CAD 1,000 Sales
- Absence Rate
- Hourly Footfall
- Scheduled Staff by Hour
- Transaction-to-Footfall Ratio

### Dashboard Analysis Areas

The dashboard included visualisations covering:

- Store-level net sales and gross profit comparisons.
- Product-category performance.
- Monthly, weekday and hourly sales trends.
- Sales per worked labour hour.
- Labour cost percentage by store.
- Overtime relative to sales.
- Hourly customer footfall compared with scheduled staffing.
- Employee absence and overtime patterns.
- Absence rate in relation to net sales.
- Purchase transactions compared with recorded customer footfall.

These visualisations were designed to help management examine commercial performance and operational patterns across the stores.

## Key Findings

### Overall Financial Performance

The analysis revealed the following financial results across the 11 stores:

| Performance Metric | Value |
|---|---:|
| Net Sales | CAD 275,313,915.30 |
| Cost of Goods Sold | CAD 174,278,314.20 |
| Gross Profit | CAD 101,035,601.10 |
| Gross Profit Margin | 36.70% |

### Store Performance

- **Ace Superstore Vancouver (ST04)** recorded the highest net sales and gross profit, generating CAD 56.59 million in net sales and approximately CAD 21.75 million in gross profit.
- **Ace Superstore Saskatoon (ST11)** recorded the lowest performance, with approximately CAD 4.89 million in net sales and CAD 1.77 million in gross profit.

### Operational Insights

The dashboard also examined labour efficiency, labour costs, overtime, employee absence, staffing schedules and customer footfall.

These analyses provided management with indicators for investigating operational differences across stores and identifying areas that may require further attention.

The findings should be interpreted within the limitations of the available data, particularly where scheduled staffing, recorded footfall and employee absence are used as indicators of operational conditions.

## Management Recommendations

Based on the analysis, the following recommendations were proposed:

1. **Improve staffing alignment:** Review staffing schedules during periods of high customer footfall. Validate potential coverage gaps using additional information such as queue lengths and service times.

2. **Monitor overtime patterns:** Investigate stores with relatively high overtime hours per CAD 1,000 in sales to identify opportunities for better workforce scheduling and workload distribution.

3. **Investigate employee absence:** Examine absence patterns alongside overtime and worked hours to identify operational areas that may require management attention.

4. **Review transaction-to-footfall differences:** Investigate stores with relatively low transaction-to-footfall ratios. Potential explanations, such as checkout delays, product availability and customer browsing behaviour, should be validated before taking action.

5. **Evaluate labour efficiency in context:** Compare sales per worked labour hour alongside store size, location, customer demand and product mix rather than relying on a single performance indicator.

6. **Strengthen operational data collection:** Improve the availability of employee clock-in and clock-out records, exact absence times, hourly staffing information, queue lengths, waiting times, checkout activity and operating expenses.

These recommendations are intended to support more informed staffing decisions, operational monitoring and retail performance management.

## Limitations and Data Considerations

The analysis was subject to the following data and methodological limitations:

1. **Absence timing:** Exact employee absence start and end times were unavailable. Therefore, scheduled staffing could not be adjusted reliably to establish actual hourly employee attendance.

2. **Customer footfall:** Recorded footfall alone cannot establish whether a store was understaffed. Information such as queue lengths, waiting times and service duration would be required for stronger conclusions.

3. **Transaction-to-footfall ratio:** Unique customer identifiers were unavailable. Consequently, the ratio of purchase transactions to recorded visitors is an operational indicator, not a true customer conversion rate.

4. **Negative absence records:** Three records contained negative absence hours. These were retained for data-owner clarification rather than modified without supporting evidence.

5. **Unmatched product reference:** The placeholder product code `PR9999` was introduced for an unmatched product reference. This may affect product-level interpretation.

6. **Missing transaction dates:** Transactions with missing dates were retained in overall sales calculations but excluded from date-based trend analysis.

7. **Correlation and causation:** Observed relationships between absence, overtime, staffing and sales do not establish causal relationships.

8. **Gross profit versus net profit:** Other operating expenses, including rent, utilities, administration and transportation, were unavailable. Therefore, gross profit should not be interpreted as net profit.

9. **Store comparability:** Differences in store size, location, operating conditions, customer demand and product mix may influence performance comparisons.

10. **Staffing and footfall aggregation:** Some comparisons were based on aggregated store-level and hourly data rather than date-matched staffing and footfall observations.

These limitations should be considered when interpreting the findings and applying the recommendations.

## Data Model Preview

The Power BI data model brings together the datasets used to analyse retail sales, workforce activity, labour efficiency and customer footfall.

The model supports the relationships and calculations required for the dashboard analysis.

![Power BI Data Model](Task%202%20Model%20view.png)

## Dashboard Preview

The following screenshots provide a visual overview of the Power BI dashboard developed for this project.

### Dashboard View 1

![Dashboard View 1](Dashboard%20Images/Image%201.png)

### Dashboard View 2

![Dashboard View 2](Dashboard%20Images/Image%202.png)

### Dashboard View 3

![Dashboard View 3](Dashboard%20Images/Image%203.png)

### Dashboard View 4

![Dashboard View 4](Dashboard%20Images/Image%204.png)
