CREATE TABLE sales_transactions (
    Order_ID VARCHAR(50),
    Date DATE,
    Customer_ID VARCHAR(50),
    Product_ID VARCHAR(50),
    Channel VARCHAR(50),
    Quantity INT,
    Unit_Price FLOAT,
    Total_Sales FLOAT
);

CREATE TABLE customers (
    Customer_ID VARCHAR(50),
    Name VARCHAR(100),
    Gender VARCHAR(20),
    City VARCHAR(100),
    Loyalty_Status VARCHAR(50)
);

CREATE TABLE products (
    Product_ID VARCHAR(50),
    Product_Name VARCHAR(100),
    Category VARCHAR(100),
    Brand VARCHAR(100)
);

CREATE TABLE inventory (
    Product_ID VARCHAR(50),
    Warehouse VARCHAR(100),
    Stock_Level INT,
    Reorder_Level INT
);

CREATE TABLE returns (
    Return_ID VARCHAR(50),
    Order_ID VARCHAR(50),
    Product_ID VARCHAR(50),
    Return_Reason VARCHAR(100),
    Refund_Amount FLOAT
);