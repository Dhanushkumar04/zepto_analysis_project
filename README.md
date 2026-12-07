![Zepto Logo](https://github.com/Dhanushkumar04/zepto_analysis_project/blob/main/zepto-logo.png)

# Zepto Data Analysis Using PostgreSQL

## Project Overview

This project focuses on analyzing Zepto's product and inventory dataset using **PostgreSQL** to uncover meaningful insights into product pricing, discount strategies, stock availability, inventory distribution, and category-wise performance.

The primary objective is to perform Exploratory Data Analysis (EDA) using SQL, clean and transform raw product data, and answer business-oriented questions that help understand retail product performance and inventory management.

Through this project, I applied practical SQL techniques to explore product categories, identify pricing patterns, evaluate discount percentages, analyze inventory levels, and calculate product value based on weight.

## Project Objectives

- Explore product categories and understand dataset characteristics.
- Identify products available in stock and out of stock.
- Analyze product pricing and discount strategies.
- Identify products offering the highest discounts.
- Evaluate high-priced products that are currently out of stock.
- Analyze estimated revenue across product categories.
- Identify categories offering higher average discounts.
- Calculate price per gram to compare product value.
- Categorize products based on their weight.
- Calculate total inventory weight across product categories.

## Dataset Description

The project uses a Zepto product dataset containing information about product categories, names, pricing, discounts, availability, and inventory quantities.

### Dataset Columns

| Column | Description |
|---|---|
| sku_id | Unique identifier for each product record |
| category | Product category |
| name | Product name |
| mrp | Maximum Retail Price |
| discountPercent | Discount percentage offered |
| availableQuantity | Available inventory quantity |
| discountedSellingPrice | Selling price after discount |
| weightInGms | Product weight in grams |
| outOfStock | Indicates whether the product is out of stock |
| quantity | Product quantity information |

## Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Database management and data analysis |
| SQL | Data exploration, cleaning, transformation, and analysis |
| pgAdmin 4 | Database administration and query execution |
| CSV | Dataset storage and management |
| Git & GitHub | Version control and project documentation |

## Project Workflow

### 1. Database and Table Creation

- Created a PostgreSQL database table named `zepto`.
- Defined appropriate data types for product attributes.
- Used `SERIAL` as the primary key for unique product identification.
- Used `NUMERIC`, `INTEGER`, `VARCHAR`, and `BOOLEAN` data types to store product information.

### 2. Data Exploration

Performed initial data exploration to understand the dataset structure and product information.

Key operations included:

- Counting the total number of records.
- Retrieving sample product records.
- Identifying missing or NULL values.
- Exploring distinct product categories.
- Analyzing in-stock versus out-of-stock products.
- Identifying product names appearing multiple times.

### 3. Data Cleaning and Transformation

Performed data cleaning to improve data consistency and prepare the dataset for analysis.

Key operations included:

- Identifying products with zero MRP or discounted selling price.
- Removing records with zero MRP.
- Converting product prices from paise to Indian Rupees.
- Updating numerical values using SQL UPDATE statements.

### 4. Business Analysis Using SQL

Developed SQL queries to answer practical business questions related to product pricing, discounts, stock availability, and inventory management.

## Business Questions & SQL Analysis

### A. Data Exploration

**1. Count the total number of records**

Used `COUNT()` to understand the size of the dataset.

**2. Retrieve sample product records**

Used `LIMIT` to inspect sample records.

**3. Identify NULL values**

Checked important columns for missing values using `IS NULL`.

**4. Identify distinct product categories**

Used `DISTINCT` and `ORDER BY` to explore available categories.

**5. Analyze in-stock versus out-of-stock products**

Used `GROUP BY` and `COUNT()` to understand product availability.

**6. Identify duplicate product names**

Used `GROUP BY` and `HAVING` to identify product names appearing multiple times.

### B. Data Cleaning

**7. Identify products with zero pricing**

Retrieved products with zero MRP or discounted selling price.

**8. Remove products with zero MRP**

Used `DELETE` to remove records with invalid MRP values.

**9. Convert prices from paise to rupees**

Used `UPDATE` and arithmetic operations to convert MRP and discounted selling prices into rupees.

### C. Product Pricing & Discount Analysis

**10. Identify the top 10 products offering the highest discounts**

Ranked products based on discount percentage.

**11. Identify high-MRP products that are out of stock**

Filtered products with MRP greater than ₹300 and an out-of-stock status.

**12. Find products with MRP greater than ₹500 and discounts below 10%**

Used multiple filtering conditions to identify products with higher prices and lower discounts.

**13. Identify categories with the highest average discount percentage**

Used `AVG()` and `GROUP BY` to calculate and rank categories based on average discounts.

### D. Revenue & Category Analysis

**14. Calculate estimated revenue for each product category**

Used `SUM()` to calculate the total discounted selling price across each category.

### E. Product Value Analysis

**15. Calculate price per gram for products weighing more than 100 grams**

Calculated price per gram using discounted selling price and product weight to compare product value.

### F. Inventory Analysis

**16. Categorize products based on weight**

Used `CASE WHEN` to classify products into three categories:

- Low: Below 1,000 grams
- Medium: 1,000–4,999 grams
- Bulk: 5,000 grams and above

**17. Calculate total inventory weight per category**

Used `SUM()` to calculate the combined inventory weight based on product weight and available quantity.

## SQL Concepts Applied

This project demonstrates practical implementation of the following PostgreSQL concepts:

| SQL Concept | Application |
|---|---|
| CREATE TABLE | Creating the product table |
| DROP TABLE IF EXISTS | Managing table creation |
| SELECT | Retrieving product records |
| DISTINCT | Identifying unique categories and products |
| WHERE | Filtering records |
| IS NULL | Identifying missing values |
| GROUP BY | Performing category-level analysis |
| HAVING | Filtering grouped records |
| ORDER BY | Sorting analytical results |
| LIMIT | Retrieving a limited number of records |
| COUNT() | Counting products and records |
| SUM() | Calculating category-level totals |
| AVG() | Calculating average discounts |
| ROUND() | Formatting numerical results |
| DELETE | Removing invalid records |
| UPDATE | Transforming price values |
| CASE WHEN | Categorizing products by weight |
| Arithmetic Operations | Calculating price per gram and inventory weight |

## Key Analytical Outcomes

The SQL analysis enables the following insights:

- Understands the distribution of products across different categories.
- Identifies products with the highest discount percentages.
- Highlights high-priced products that are unavailable.
- Evaluates category-level discounted selling price totals.
- Identifies categories with higher average discount percentages.
- Compares product value using price-per-gram calculations.
- Classifies products based on weight.
- Measures total inventory weight across product categories.

## Key Learnings

Through this project, I gained practical experience in:

- Working with structured retail datasets using PostgreSQL.
- Exploring and cleaning product-level data.
- Handling missing values and invalid pricing records.
- Performing category-level aggregations.
- Analyzing product pricing and discount strategies.
- Applying conditional statements using `CASE WHEN`.
- Performing calculations using SQL arithmetic operations.
- Translating business questions into analytical SQL queries.

## How to Run the Project

### Prerequisites

- PostgreSQL
- pgAdmin 4
- Zepto CSV dataset

### Execution Steps

**1. Clone the GitHub repository**

```bash
git clone https://github.com/Dhanushkumar04/zepto_analysis_project.git
```

**2. Create a PostgreSQL database**

```sql
CREATE DATABASE zepto_db;
```

**3. Connect to the newly created database using pgAdmin 4.**

**4. Execute the table creation script**

Run the `CREATE TABLE` statement provided in the SQL file.

**5. Import the Zepto CSV dataset**

Import the dataset into the `zepto` table using pgAdmin 4.

**6. Execute the SQL queries**

Open `zepto_orders_analysis.sql` and execute the queries to perform data exploration, cleaning, and business analysis.

**7. Review the query results**

Explore the outputs to understand product pricing, discount patterns, category performance, and inventory distribution.

## Conclusion

This project demonstrates how PostgreSQL can be used to transform raw retail product data into meaningful analytical insights.

By exploring product categories, pricing strategies, discounts, stock availability, and inventory distribution, I gained practical experience in applying SQL to solve business-oriented analytical problems.

The project strengthened my PostgreSQL skills and helped me develop a better understanding of how data analysis can support retail operations, pricing evaluation, and inventory management.

---

**Author:** Dhanush Kumar

**Project:** Zepto Data Analysis Using PostgreSQL

**Domain:** Data Analytics | Retail Analytics | Exploratory Data Analysis

**Technologies:** PostgreSQL | SQL | pgAdmin 4 | GitHub
