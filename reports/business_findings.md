# Preliminary Analysis Report

## Business problem
Delivery operations teams need to understand which operating conditions are associated with longer delivery durations so they can prioritise further investigation and test operational improvements.

## Dataset and scope
This project uses 5,000 **simulated** delivery records generated for portfolio practice. It is not real Zomato, Blinkit, Zepto or Swiggy data. It does not contain promised ETAs, cancellation status, cancellation reasons, actual rider GPS routes or customer complaints.

## Data quality
- Rows: 5,000
- Duplicate order IDs: 0
- Missing values: 0
- Delivery time and distance are positive by construction.

## Descriptive results from the simulated data
- Mean delivery duration: 32.97 minutes.
- Median delivery duration: 32.40 minutes.
- Exploratory slow-delivery threshold (75th percentile): 39.26 minutes.
- Share above that threshold: 25.0% by definition of the top-quartile threshold.

### Average delivery duration by traffic
| traffic_level   |   orders |   avg_time |   median_time |
|:----------------|---------:|-----------:|--------------:|
| Low             |      945 |    26.5305 |         26.4  |
| Medium          |     1762 |    30.8043 |         29.9  |
| High            |     1587 |    35.5006 |         34.8  |
| Very High       |      706 |    41.2739 |         40.75 |

### Average delivery duration by weather
| weather   |   orders |   avg_time |
|:----------|---------:|-----------:|
| Clear     |     2397 |    31.0954 |
| Cloudy    |     1277 |    32.1349 |
| Rain      |     1076 |    36.2072 |
| Storm     |      250 |    41.1852 |

### Average delivery duration by city
| city      |   orders |   avg_time |
|:----------|---------:|-----------:|
| Chennai   |     1031 |    33.3849 |
| Hyderabad |     1563 |    32.9274 |
| Bengaluru |     1506 |    32.8777 |
| Pune      |      900 |    32.6979 |

## Interpretation
Because this dataset is simulated with delivery-time relationships deliberately embedded, these patterns demonstrate an analysis workflow only. They are not evidence about actual quick-commerce operations and should not be presented as real-world discoveries.

## Recommendations to test (not proven outcomes)
1. Pilot staffing or rider allocation adjustments during observed high-volume periods.
2. Test route planning or zone-boundary changes for longer-distance deliveries.
3. Review dispatch and batching policies where multiple active orders coincide with longer duration.
4. Monitor traffic and weather conditions when setting customer-facing delivery estimates.

## Measurement plan for a real company
Before/after or controlled pilot evaluation should track promised-ETA on-time rate, median and 90th percentile delivery duration, cancellation rate, cost per completed delivery and customer complaint/contact rate. Compare similar zones and time windows to avoid attributing seasonal or demand changes to the intervention.

## Important limitations
- No promised ETA: cannot calculate contractual late-delivery rate.
- No cancellation fields: cannot analyse cancellation rate or reasons.
- No customer identifiers or satisfaction survey: cannot measure repeat purchase or satisfaction.
- Simulated data: findings are illustrative only.
