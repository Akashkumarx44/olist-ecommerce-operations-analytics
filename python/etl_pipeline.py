
import pandas as pd
from sqlalchemy import create_engine, URL

# MySQL database connection details
connection_url = URL.create(
    drivername="mysql+pymysql",
    username="root",
    password="Akash@*2403",
    host="localhost",
    port=3306,
    database="seller_delivery_analytics"
)

# Create database engine
engine = create_engine(connection_url)

# Test connection
try:
    with engine.connect() as connection:
        print("MySQL connection successful!")

except Exception as error:
    print("Connection failed:", error)


# Extract complete Orders dataset
query = """
SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_delivered_customer_date,
    order_estimated_delivery_date
FROM orders;
"""

orders_df = pd.read_sql(query, engine)

# Check extracted data
print("Orders extracted successfully!")
print("Dataset shape:", orders_df.shape)

print("\nFirst 5 records:")
print(orders_df.head())

print("\nDataFrame information:")
orders_df.info()

#check missing values
print("\nMissing values:")
print(orders_df.isnull().sum())

#check duplicate order Ids
print("\nDuplicate Order Ids:")
print(orders_df["order_id"].duplicated().sum())

#check order status distribution
print("\nOrder status distribution:")
print(orders_df["order_status"].value_counts())

# Keep only delivered orders with valid delivery dates
delivered_df = orders_df[
    (orders_df["order_status"] == "delivered") &
    (orders_df["order_estimated_delivery_date"].notna()) &
    (orders_df["order_delivered_customer_date"].notna())
].copy()
# Calculate actual delivery duration in days
delivered_df["delivery_days"] = (
    delivered_df["order_delivered_customer_date"] - 
    delivered_df["order_purchase_timestamp"]
).dt.total_seconds() / 86400
# Identify late and on-time deliveries
delivered_df["delivery_status"] = (
    delivered_df["order_delivered_customer_date"] >
    delivered_df["order_estimated_delivery_date"]
).map({
    True: "Late" ,
    False: "On Time"
})

# Display transformed data
print("\nTransformed delivery data:")
print(delivered_df[
    ["order_id","delivery_days","delivery_status"]
].head(10))
print("\nDelivery dataset shape:", delivered_df.shape)

print("\nDelivery status distribution:")
print(delivered_df["delivery_status"].value_counts())

print("\nAverage delivery days:")
print(round(delivered_df["delivery_days"].mean(), 2))


# ----------------------------------
# TASK 5: VALIDATE TRANSFORMED DATA
# ----------------------------------

# 1. Check dataset row count
print("\nTotal delivered orders:", len(delivered_df))

# 2. Check missing values
print("\nMissing values:")
print(delivered_df.isnull().sum())

# 3. Check duplicate order IDs
print("\nDuplicate order IDs:")
print(delivered_df["order_id"].duplicated().sum())

# 4. Check negative delivery durations
print("\nNegative delivery days:")
print((delivered_df["delivery_days"] < 0).sum())

# 5. Check delivery status counts
print("\nDelivery status counts:")
print(delivered_df["delivery_status"].value_counts())

# 6. Calculate late delivery percentage
late_percentage = (
    (delivered_df["delivery_status"] == "Late").sum()
    / len(delivered_df)
) * 100

print("\nLate delivery percentage:", round(late_percentage, 2), "%")

# Export transformed delivery data
delivered_df.to_csv(
    "olist_delivery_analysis.csv",
    index=False
)

print("\nClean delivery dataset exported successfully!")

# Investigate delivery date availability by order status

print(
    orders_df.groupby("order_status")
    .agg(
        total_orders=("order_id", "count"),
        actual_delivery_dates=(
            "order_delivered_customer_date", "count"
        ),
        estimated_delivery_dates=(
            "order_estimated_delivery_date", "count"
        )
    )
)