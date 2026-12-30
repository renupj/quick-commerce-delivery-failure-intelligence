# Recommendations and Measurement Plan

## Hypotheses to test
1. Congestion is associated with longer delivery duration.
2. Longer travel distance is associated with longer delivery duration.
3. Higher active order load per rider is associated with longer delivery duration.
4. Adverse weather is associated with longer delivery duration.

These are hypotheses for analysis, not automatically proven causes.

## Operational experiments
- Pilot dynamic rider allocation in high-demand zones.
- Test zone-level dispatch rules and route sequencing.
- Review batching limits when active rider workload is high.
- Adjust delivery-time estimates during severe weather, while prioritising rider safety.

## Success measures
- On-time delivery rate against promised ETA.
- Median and 90th percentile delivery duration.
- Cancellation rate and cancellation reason.
- Cost per completed order.
- Customer complaint/contact rate.
- Repeat purchase rate (if customer data is available).

## Evaluation design
Run a controlled pilot in selected zones and compare against similar control zones over the same dates and hours. Define a baseline, sample period and success threshold before the pilot. Do not claim improvement until post-intervention data is measured.
