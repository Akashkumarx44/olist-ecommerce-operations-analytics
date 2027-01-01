# Dataset Documentation

## Dataset Source

**Dataset:** Brazilian E-Commerce Public Dataset by Olist

**Source:** Kaggle  
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

**Period:** 2016–2018

The dataset contains approximately 100,000 e-commerce orders and related information about customers, sellers, products, payments, and reviews.

## Dataset Files Used

| Dataset | Description |
|---|---|
| Orders | Order status and purchase/delivery timestamps |
| Order Items | Products and sellers associated with orders |
| Customers | Customer information and location |
| Sellers | Seller information and location |
| Products | Product attributes |
| Payments | Payment information |
| Reviews | Customer review scores and feedback |

## Data Preparation

1. Download the original dataset from Kaggle.
2. Extract the CSV files.
3. Import the seven datasets into the MySQL database.
4. Perform data validation and handle missing values.
5. Use Python and Pandas for delivery data transformation.
6. Use SQL for operational and seller performance analysis.

## Important Notes

- The original dataset is not included in this repository.
- Users should download the dataset directly from Kaggle.
- The analysis uses historical data from 2016–2018.
- Delivery performance calculations exclude delivered orders without valid actual or estimated delivery dates.

## Processed Dataset

**File:** `olist_delivery_analysis.csv`

Generated using Python (Pandas) by extracting order data from the MySQL database.

**Processing performed:**
1. Filtered delivered orders with valid actual and estimated delivery dates.
2. Calculated delivery duration in days.
3. Classified deliveries as On Time or Late.
4. Validated missing values, duplicate order IDs, and negative delivery durations.
5. Exported the processed dataset as a CSV file.

**Purpose:** Provides a processed order-level dataset for delivery performance analysis.
