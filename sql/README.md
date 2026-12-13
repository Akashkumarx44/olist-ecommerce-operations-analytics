# Olist SQL Analysis Scripts

These scripts reconstruct the core SQL analyses discussed and completed in the Olist portfolio project.

- `01_delivery_performance.sql`: overall delivery KPIs.
- `02_monthly_delivery_trend.sql`: monthly late-delivery trend with a 100-order minimum.
- `03_seller_performance.sql`: seller-level metrics and priority classification.
- `04_seller_priority_summary.sql`: seller counts and seller-attributed order totals by category.
- `05_customer_experience.sql`: review score comparison by delivery status.

## Definitions and caveats
- MySQL tables: `orders`, `order_items`, and `reviews`.
- Late means actual delivery date is later than estimated delivery date.
- Eligible delivered orders must have both actual and estimated delivery dates.
- Seller analysis uses one row per seller-order combination. Orders involving multiple sellers are attributed to each seller.
- Seller categories use the project thresholds: fewer than 100 seller-attributed orders = Low Volume; otherwise late rate above 8.11% = High Priority; all other qualifying sellers = Maintain.
- These are reconstructed scripts based on the query logic and results discussed in the project. They are not claimed to be byte-for-byte copies of the original unsaved query tabs.
