import pandas as pd
import matplotlib.pyplot as plt
df=pd.read_csv("C:\\Users\\kalat\\OneDrive\\SampleSuperstore (1).csv")
print(df.head())
print(df.columns)
print(df.tail())
print(df.describe())
print(df.info())
print(df.shape)
print(df.isnull().sum())
print(df.duplicated().sum())
df=df.drop_duplicates()
print(df)
print(df.shape)
print(df["Sales"].mean())
print(df.groupby("Region")["Sales"].sum().idxmax())
print(df.groupby("Segment")["Profit"].sum().idxmax())
print(df.groupby("Region")["Sales"].sum())
print(df.groupby("Sub-Category")["Profit"].sum().sort_values)

#barchart1
category_sales=df.groupby("Category")["Sales"].sum()
category_sales.plot(kind="bar")
plt.title("sales by category")
plt.xlabel("x-axis")
plt.xticks(rotation=360)
plt.ylabel("y-axis")
plt.tight_layout()
plt.show()


#barchart2
region_profits=df.groupby("Region")["Profit"].sum()
region_profits.plot(kind="bar")
plt.title("profit across regions")
plt.xlabel("Region")
plt.ylabel("Profit")
plt.tight_layout()
plt.xticks(rotation=360)
plt.show()

#histplot
df["Discount"].hist(bins=20,edgecolor="black",color="yellow")
plt.title("discount distribution")
plt.xlabel("discount")
plt.ylabel("orders")
plt.tight_layout()
#plt.xticks(rotation=360)
plt.show()

#scatterplot
plt.scatter(df["Discount"],df["Profit"])
plt.title("discount vs profit")
plt.xlabel("discount")
plt.ylabel("profit")
plt.axhline(0,color="red",linestyle="--")
plt.tight_layout()
plt.show()


print(df.groupby("Segment")["Quantity"].sum().idxmax())
print(df.groupby("Discount")["Profit"].mean().sort_index())

#to find the relation b/w two columns
print(df[["Discount","Profit"]].corr())

print(df.groupby("Region")["Sales"].sum().idxmin())
print(df.groupby("Segment")["Profit"].sum().idxmin())
#to convert this into a seperate csv file 
print(df.to_csv("cleaned_samplesuperstore",index=False))
