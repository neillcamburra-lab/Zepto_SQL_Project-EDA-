# Zepto_SQL_Project-EDA-
End-to-end SQL analysis of Zepto grocery inventory data in PostgreSQL, covering cleaning, pricing, discounts, stock, and revenue insights. Built on a real dataset scraped from Zepto, one of India's fastest-growing quick-commerce startups, it simulates how analysts actually work, from raw data to business insights.
📌 Objective

Use SQL to:

✅ Set up a messy, real-world e-commerce inventory database
✅ Run Exploratory Data Analysis (EDA) on product categories, availability, and pricing inconsistencies
✅ Perform Data Cleaning: handle nulls, remove invalid entries, and convert prices from paise to rupees
✅ Write business-driven queries that reveal insights on pricing, inventory, stock availability, revenue, and more

📁 Dataset
Source: Kaggle (zepto_v2.csv), originally scraped from Zepto's official product listings
Structure: each row is a unique SKU (Stock Keeping Unit). Duplicate product names are expected, since the same product can appear in different package sizes, weights, discounts, or categories
Column	Description
sku_id	Unique identifier (synthetic primary key)
name	Product name as shown in the app
category	Product category (Fruits, Snacks, Beverages, etc.)
mrp	Maximum Retail Price (paise → ₹)
discountPercent	Discount applied to the MRP
discountedSellingPrice	Final price after discount (converted to ₹)
availableQuantity	Units available in inventory
weightInGms	Product weight in grams
outOfStock	Flag indicating stock availability
quantity	Units per package

🔧 Project Workflow

1. Database and table creation
Create the zepto table with appropriate data types (SERIAL, VARCHAR, NUMERIC, INTEGER, BOOLEAN).

2. Data import

Load the CSV with pgAdmin's import feature, or use the \copy command as an alternative
A UTF-8 encoding error was fixed by saving the file as CSV UTF-8

3. 🔍 Data exploration

Count total records and view a sample to understand the structure
Check for null values across all columns
Identify distinct product categories
Compare in-stock vs out-of-stock products
Detect products that appear multiple times as different SKUs

4. 🧹 Data cleaning

Remove rows where MRP or discounted selling price is zero
Convert mrp and discountedSellingPrice from paise to rupees

5. 📊 Business insights

Top 10 best-value products by discount percentage
High-MRP products that are currently out of stock
Estimated potential revenue per category
Expensive products (MRP > ₹500) with minimal discount
Top 5 categories with the highest average discounts
Price per gram to identify value-for-money products
Weight-based grouping: Low, Medium, and Bulk
Total inventory weight per category
