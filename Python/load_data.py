from pathlib import Path
import pandas as pd

DATA_DIR = Path(__file__).parent.parent / "Data"

def load_data():
    sales = pd.read_csv(DATA_DIR / "all_sales.csv", low_memory=False)
    monthly = pd.read_csv(DATA_DIR / "monthly_sales.csv")
    country = pd.read_csv(DATA_DIR / "country_sales.csv")
    product = pd.read_csv(DATA_DIR / "product_sales.csv")
    customer = pd.read_csv(DATA_DIR / "customer_sales.csv")
    orders = pd.read_csv(DATA_DIR / "customer_orders.csv")

    sales["InvoiceDate"] = pd.to_datetime(sales["InvoiceDate"])
    customer["FirstPurchase"] = pd.to_datetime(customer["FirstPurchase"])
    customer["LastPurchase"] = pd.to_datetime(customer["LastPurchase"])
    orders["OrderDate"] = pd.to_datetime(orders["OrderDate"])

    for df in [sales, customer, orders]:
        df["CustomerID"] = df["CustomerID"].astype("Int64")

    return sales, monthly, country, product, customer, orders