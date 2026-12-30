# Quick Commerce Delivery Failure Intelligence

> **Honest portfolio case study:** this repository currently uses simulated delivery data to demonstrate a business-analysis workflow. It is not actual Blinkit, Zepto, Swiggy Instamart or Zomato data.

## Business problem
A quick-commerce operations team wants to understand conditions associated with longer last-mile delivery durations and identify operational experiments that may improve delivery reliability.

## Scope and important data limitations
The practice dataset contains order date, city, delivery zone, order hour, distance, traffic, weather, active orders per rider and delivery duration. It does **not** contain promised ETA, cancellation status/reasons, actual GPS route traces or customer satisfaction. Therefore this project does not claim to calculate true late-against-promise rate, cancellation rate or customer impact.

## Tools
- Python and Pandas for data validation and exploratory analysis
- MySQL 8+ for business questions and aggregation
- Excel-compatible workbook for quick review
- Power BI-ready analysis design (see below)

## Repository structure
- `data/` — simulated practice CSV and data dictionary
- `notebooks/` — Jupyter notebook and Python analysis
- `sql/` — MySQL table definition and analysis queries
- `reports/` — findings, hypotheses, recommendations and measurement plan
- `powerbi/` — Excel analysis workbook; use it as a source/design aid for a Power BI report
- `screenshots/` — exploratory charts

## How to reproduce
1. Install Python packages listed in `requirements.txt`.
2. Open `notebooks/delivery_analysis.ipynb` in Jupyter and run cells in order.
3. In MySQL Workbench, create the database/table using `sql/delivery_analysis.sql`, then import `data/delivery_operations_simulated.csv` into `delivery_orders`.
4. Run the SQL analysis queries.
5. Open `powerbi/delivery_operations_analysis.xlsx` to inspect the summary workbook. A `.pbix` file is not included; build the Power BI report from the CSV using the report specification below.

## Power BI report specification
Recommended report pages:
1. **Operations overview:** order count, average/median delivery duration, exploratory slow-delivery share.
2. **Where and when:** city, zone and hour comparisons.
3. **Operating conditions:** traffic, weather, distance and rider workload comparisons.
4. **Actions and caveats:** verified descriptive findings, hypotheses to test, data limitations and experiment KPIs.

## Business questions
1. Which traffic conditions are associated with longer delivery duration?
2. How does distance relate to delivery duration?
3. Do weather categories show different average delivery times?
4. Are there city/zone/time patterns that merit operational investigation?
5. Is active order load per rider associated with delivery duration?

## Recommendations to test
- Pilot dynamic rider allocation in high-demand zones.
- Review dispatch and batching policies when rider workload is high.
- Test route or zone-boundary changes for longer-distance deliveries.
- Review customer-facing delivery estimates during adverse weather.

These are proposed experiments, not proven improvements. Evaluate them using promised-ETA on-time rate, median and 90th percentile delivery time, cancellation rate, cost per completed order and customer complaint rate.

## Dataset provenance
The CSV in this repository is generated for practice using a documented random seed and deliberately simulated relationships. It is included so the analysis is fully reproducible. Do not describe the results as actual company findings.

## Next steps to make this a real-world evidence project
Replace the simulated CSV with a licensed real delivery dataset that includes actual delivery timestamps and, ideally, promised ETA, order status, cancellation reason and operational identifiers. Re-run all analyses and update findings before making real-world claims.
