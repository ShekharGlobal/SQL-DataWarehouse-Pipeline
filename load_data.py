import pandas as pd
import mysql.connector

# Read CSV
df = pd.read_csv("data/sales.csv")

# Connect MySQL
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root",
    database="sales_dw"
)

cursor = conn.cursor()

# Insert data into staging table
for _, row in df.iterrows():

    sql = """
    INSERT INTO sales_staging
    (OrderID, CustomerID, Product, Category, Amount, Region)
    VALUES (%s,%s,%s,%s,%s,%s)
    """

    values = (
        row['OrderID'],
        row['CustomerID'],
        row['Product'],
        row['Category'],
        row['Amount'],
        row['Region']
    )

    cursor.execute(sql, values)

conn.commit()

print("Data Loaded Successfully!")

cursor.close()
conn.close()