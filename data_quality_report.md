# Data Quality Assessment Report — Task 1

## 1. Summary of Dataset Profiled
- **Dataset:** `ApexPlanet_DataAnalytics_Dataset.xlsx` (`Sales_Dataset` sheet)
- **Total Rows:** 1,000 | **Total Columns:** 12

## 2. Missing Values Findings
- `Age`: **20 missing values (2.0%)** out of 1,000 rows. Range of available values is `18` to `65` (Mean: `41.36`, Median: `41.0`).
- `City`: **13 missing values (1.3%)** out of 1,000 rows. Available values cover 8 cities (`Bengaluru`, `Kolkata`, `Hyderabad`, `Patna`, `Mumbai`, `Delhi`, `Gaya`, `Pune`).
- All other 10 columns have **0 missing values**.

## 3. Duplicates & Key Integrity Findings
- **Exact Row Duplicates:** `0` exact duplicate rows found.
- **Duplicate `Order_ID` (`ORD100050`):** Appears **9 times** across distinct dates, customers, and products. This is a data key uniqueness anomaly rather than an identical duplicate row. A separate `Transaction_UID` will be created during cleaning without deleting valid rows.

## 4. Formatting & Data Type Findings
- `Order_Date` is stored as `object` (string) and must be converted to `datetime` for time-based analysis.
- `Age` is stored as `float64` due to missing values and should be converted to integer (`int`) after imputation.

## 5. Outliers & Consistency Check
- `Age` (`18`–`65`), `Quantity` (`1`–`10`), and `Unit_Price` (`145.78`–`49,997.53`) have **0 IQR outliers**.
- `Total_Sales` (`437.34`–`493,677.50`) matches `Quantity * Unit_Price` accurately; 19 higher-value orders above the upper IQR fence represent legitimate high-value transactions and are retained.