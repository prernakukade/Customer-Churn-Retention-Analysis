
import pandas as pd
import matplotlib.pyplot as plt
from pathlib import Path

# Load cleaned dataset
project_folder = Path(__file__).parent.parent
file_path = project_folder / "Dataset" / "Customer_Churn_Cleaned.csv"

df = pd.read_csv(file_path)

# Remove empty rows and columns
df.dropna(axis=1, how="all", inplace=True)
df.dropna(how="all", inplace=True)

# Create Charts folder
charts_folder = Path(__file__).parent / "Charts"
charts_folder.mkdir(exist_ok=True)

# 1. Churn by Contract, Internet Service and Payment Method
fig, axes = plt.subplots(1, 3, figsize=(18, 5))

categories = ["Contract", "Internet Service", "Payment Method"]

for ax, column in zip(axes, categories):
    result = pd.crosstab(
        df[column], df["Churn"], normalize="index"
    ) * 100

    result["Yes"].plot(kind="bar", ax=ax, title=f"Churn by {column}")
    ax.set_ylabel("Churn Rate (%)")
    ax.tick_params(axis="x", rotation=30)

plt.tight_layout()
plt.savefig(charts_folder / "Churn_Category_Analysis.png", dpi=300)
plt.close()

# 2. Churn by Tenure
df["Tenure Group"] = pd.cut(
    df["tenure"],
    bins=[-1, 12, 24, 48, 72],
    labels=["0-12 Months", "13-24 Months", "25-48 Months", "49-72 Months"]
)

tenure_result = pd.crosstab(
    df["Tenure Group"], df["Churn"], normalize="index"
) * 100

tenure_result["Yes"].plot(kind="bar", figsize=(8, 5),
                          title="Churn Rate by Tenure")

plt.ylabel("Churn Rate (%)")
plt.xlabel("Customer Tenure")
plt.xticks(rotation=0)
plt.tight_layout()
plt.savefig(charts_folder / "Churn_Tenure_Analysis.png", dpi=300)
plt.close()

# 3. Average Monthly Charges by Churn
charges = df.groupby("Churn")[["Monthly Charges", "Total Charges"]].mean()

charges["Monthly Charges"].plot(kind="bar", figsize=(7, 5),
                                title="Average Monthly Charges by Churn")

plt.ylabel("Average Monthly Charges")
plt.xlabel("Churn Status")
plt.xticks(rotation=0)
plt.tight_layout()
plt.savefig(charts_folder / "Average_Monthly_Charges.png", dpi=300)
plt.close()

# 4. Average Total Charges by Churn
charges["Total Charges"].plot(kind="bar", figsize=(7, 5),
                              title="Average Total Charges by Churn")

plt.ylabel("Average Total Charges")
plt.xlabel("Churn Status")
plt.xticks(rotation=0)
plt.tight_layout()
plt.savefig(charts_folder / "Average_Total_Charges.png", dpi=300)
plt.close()

print("All 4 charts saved successfully!")
print("Charts location:", charts_folder)
