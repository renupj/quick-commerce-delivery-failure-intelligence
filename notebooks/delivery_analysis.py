# Quick Commerce Delivery Failure Intelligence
# Important: this repository uses a simulated practice dataset, not real company data.
import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv("../data/delivery_operations_simulated.csv")
print("Shape:", df.shape)
print(df.head())
print(df.isna().sum())
print("Duplicate order IDs:", df["order_id"].duplicated().sum())

# Basic validation
assert df["delivery_time_min"].gt(0).all()
assert df["distance_km"].gt(0).all()
assert df["order_hour"].between(0, 23).all()

# Define slow deliveries as the top quartile for exploratory prioritisation.
# This is NOT a promised-ETA late-delivery metric.
threshold = df["delivery_time_min"].quantile(0.75)
df["slow_delivery_flag"] = df["delivery_time_min"] > threshold
print("Exploratory slow-delivery threshold:", round(threshold, 2))
print("Slow-delivery share (%):", round(df["slow_delivery_flag"].mean()*100, 2))

for column in ["traffic_level", "weather", "city"]:
    print("\\nDelivery time by", column)
    print(df.groupby(column)["delivery_time_min"].agg(["count","mean","median"]).round(2))

print("\\nHourly pattern")
print(df.groupby("order_hour")["delivery_time_min"].mean().round(2))
