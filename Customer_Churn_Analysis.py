# Customer Churn Analysis Project

# Import required libraries

import pandas as pd                               #To read and analyse customer data
import numpy as np                                #To perform numerical calculations
import matplotlib.pyplot as plt                   #To create charts
import seaborn as sns                             #To create attractive statistical charts

print("All libraries imported successfully!")

# Load the cleaned dataset

df = pd.read_csv(
    r"E:\Data Analyst\Projects\Customer Churn & Retention Analysis\Dataset\Customer_Churn_Cleaned.csv"
)

# Remove completely empty columns

df.dropna(axis=1, how="all", inplace=True)

# Display first 5 records

print(df.head())

# Display dataset dimensions

print("Dataset Shape:", df.shape)

# Check the last 5 records

print(df.tail())

# Count completely empty rows

print("Completely empty rows:", df.isna().all(axis=1).sum())

# Remove completely empty rows

df.dropna(how="all", inplace=True)

# Check updated dataset shape

print("Updated Dataset Shape:", df.shape)

# Check missing values in each column

print("\nMissing Values in Each Column:")
print(df.isnull().sum())

# Check column data types

print("\nDataset Information:")
print(df.info())


# to avoid the Windows backslash warning

df = pd.read_csv(
    r"E:\Data Analyst\Projects\Customer Churn & Retention Analysis\Dataset\Customer_Churn_Cleaned.csv"
)

# Statistical summary of numerical columns

print("\nStatistical Summary:")
print(df.describe())

# Remove completely empty columns

df.dropna(axis=1, how="all", inplace=True)

print("\nUpdated Dataset Shape:")
print(df.shape)

# Remove completely empty rows

df.dropna(how="all", inplace=True)

print("\nFinal Dataset Shape:")
print(df.shape)

# Check duplicate records

print("\nDuplicate Records:")
print(df.duplicated().sum())

# Check duplicate customer IDs

print("\nDuplicate Customer IDs:")
print(df["customerID"].duplicated().sum())

# Customer Churn Distribution

print("\nCustomer Churn Distribution:")
print(df["Churn"].value_counts())

# Calculate customer churn percentage

churn_percentage = df["Churn"].value_counts(normalize=True) * 100

print("\nCustomer Churn Percentage:")
print(churn_percentage.round(2))

# Churn Analysis by Customer Categories

categories = [
    "Contract",
    "Internet Service",
    "Payment Method"
]

for column in categories:

    print(f"\nChurn Analysis by {column}:")

    result = pd.crosstab(
        df[column],
        df["Churn"],
        normalize="index"
    ) * 100

    print(result.round(2))

    # Churn Analysis by Tenure Groups

df["Tenure Group"] = pd.cut(
    df["tenure"],
    bins=[-1, 12, 24, 48, 72],
    labels=["0-12 Months", "13-24 Months", "25-48 Months", "49-72 Months"]
)

tenure_analysis = pd.crosstab(
    df["Tenure Group"],
    df["Churn"],
    normalize="index"
) * 100

print("\nChurn Analysis by Tenure:")
print(tenure_analysis.round(2))

# Visualizations: Churn Analysis

fig, axes = plt.subplots(1, 3, figsize=(18, 5))

for ax, column in zip(
    axes,
    ["Contract", "Internet Service", "Payment Method"]
):
    churn_data = pd.crosstab(
        df[column],
        df["Churn"],
        normalize="index"
    ) * 100

    churn_data["Yes"].plot(
        kind="bar",
        ax=ax,
        title=f"Churn Rate by {column}"
    )

    ax.set_ylabel("Churn Rate (%)")
    ax.set_xlabel(column)
    ax.tick_params(axis="x", rotation=30)

plt.tight_layout()
plt.show()

# Churn Rate by Tenure Group

tenure_churn = pd.crosstab(
    df["Tenure Group"],
    df["Churn"],
    normalize="index"
) * 100

tenure_churn["Yes"].plot(
    kind="bar",
    figsize=(8, 5),
    title="Customer Churn Rate by Tenure"
)

plt.xlabel("Customer Tenure")
plt.ylabel("Churn Rate (%)")
plt.xticks(rotation=0)
plt.tight_layout()
plt.show()

# Average Charges Analysis by Churn

charges_analysis = df.groupby("Churn")[
    ["Monthly Charges", "Total Charges"]
].mean()

print("\nAverage Charges by Churn:")
print(charges_analysis.round(2))

# Visualize Average Monthly Charges

charges_analysis["Monthly Charges"].plot(
    kind="bar",
    figsize=(7, 5),
    title="Average Monthly Charges by Churn"
)

plt.xlabel("Churn Status")
plt.ylabel("Average Monthly Charges")
plt.xticks(rotation=0)
plt.tight_layout()
plt.show()

# Visualize Average Total Charges

charges_analysis["Total Charges"].plot(
    kind="bar",
    figsize=(7, 5),
    title="Average Total Charges by Churn"
)

plt.xlabel("Churn Status")
plt.ylabel("Average Total Charges")
plt.xticks(rotation=0)
plt.tight_layout()
plt.show()