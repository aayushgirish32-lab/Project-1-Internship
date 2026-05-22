import pandas as pd
import os

# Create cleaned folder
os.makedirs("data/cleaned", exist_ok=True)

# Load datasets
sales = pd.read_csv("data/raw/sales_transactions.csv")
customers = pd.read_csv("data/raw/customers.csv")
products = pd.read_csv("data/raw/products.csv")
inventory = pd.read_csv("data/raw/inventory.csv")
returns = pd.read_csv("data/raw/returns.csv")

print("Datasets loaded successfully",flush=True)

# Remove duplicates
sales.drop_duplicates(inplace=True)
customers.drop_duplicates(inplace=True)
products.drop_duplicates(inplace=True)
inventory.drop_duplicates(inplace=True)
returns.drop_duplicates(inplace=True)

print("Duplicates removed",flush=True)

# Show columns
print("\nSales Columns:")
print(sales.columns)

# Missing values
print("\nMissing Values:")
print(sales.isnull().sum())

# Save cleaned datasets
sales.to_csv("data/cleaned/clean_sales.csv", index=False)
customers.to_csv("data/cleaned/clean_customers.csv", index=False)
products.to_csv("data/cleaned/clean_products.csv", index=False)
inventory.to_csv("data/cleaned/clean_inventory.csv", index=False)
returns.to_csv("data/cleaned/clean_returns.csv", index=False)

print("\nWeek 1 Data Cleaning Completed!",flush=True)