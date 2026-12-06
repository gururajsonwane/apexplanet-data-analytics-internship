# Data Dictionary — ApexPlanet Sales Dataset (`Sales_Dataset`)

## 1. Dataset Overview
- **Source File:** `ApexPlanet_DataAnalytics_Dataset.xlsx` (Sheet: `Sales_Dataset`)
- **Total Records (Rows):** 1,000
- **Total Fields (Columns):** 12
- **Primary Objective:** Understand customer orders, product/category performance, regional sales, and customer demographics.

## 2. Field Definitions & Business Relevance

| # | Column Name | Raw Type | Non-Null Count | Description | Sample / Range | Business Relevance |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `Order_ID` | `object` (string) | 1,000 | Identifier for each order record | `ORD100002` | Order tracking and record audit |
| 2 | `Order_Date` | `object` (string) | 1,000 | Date on which the order was placed | `2025-02-25` | Time-series trends, seasonality, monthly sales |
| 3 | `Customer_ID` | `object` (string) | 1,000 | Unique ID assigned to a customer | `CUST5529` | Repeat customer behavior and customer count |
| 4 | `Customer_Name` | `object` (string) | 1,000 | Name label of the customer | `Customer_227` | Customer reference in reports |
| 5 | `Age` | `float64` | 980 | Customer's age in years (20 missing) | `18.0` – `65.0` | Age-group targeting and demographic analysis |
| 6 | `Gender` | `object` (string) | 1,000 | Gender of the customer | `Male`, `Female` | Gender-based product/category preference |
| 7 | `City` | `object` (string) | 987 | City of the customer/order (13 missing) | `Bengaluru`, `Mumbai`, etc. | Regional sales performance and city focus |
| 8 | `Product` | `object` (string) | 1,000 | Specific product purchased | `Rice`, `Book`, `Mobile`, `Laptop`, `Shoes`, `Chair` | Product demand and top-selling items |
| 9 | `Category` | `object` (string) | 1,000 | High-level category of the product | `Grocery`, `Education`, `Electronics`, `Fashion`, `Furniture` | Category revenue contribution |
| 10 | `Quantity` | `int64` | 1,000 | Number of units purchased in the order | `1` – `10` | Order volume and basket size |
| 11 | `Unit_Price` | `float64` | 1,000 | Price of one unit of the product | `145.78` – `49997.53` | Price distribution and high/low ticket items |
| 12 | `Total_Sales` | `float64` | 1,000 | Total value of the order (`Quantity * Unit_Price`) | `437.34` – `493677.50` | Key revenue KPI for business growth |

## 3. Initial Familiarization Notes
- `Age` has **20 missing values** and `City` has **13 missing values**.
- `Order_Date` is stored as text (`object`) and needs conversion to a proper date format for time analysis.