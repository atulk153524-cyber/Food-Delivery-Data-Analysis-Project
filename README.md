# 🍽️ Food Delivery Data Analysis Project

## 📌 Project Overview

This project analyzes a **Food Delivery dataset** to uncover insights about customer behavior, restaurant performance, menu diversity, and ordering trends.

All **data cleaning, transformation, and analysis** were performed using **SQL queries**.

The goal of this project is to practice real-world **data analyst tasks** such as:

* Data cleaning
* Data exploration
* Business analysis
* Customer behavior insights
* Restaurant performance evaluation

---

## 🛠️ Tools Used

* **SQL** – Data cleaning and analysis
* **MySQL** – Database management

Technologies used:

* SQL
* MySQL

---

## 📂 Dataset Tables

The project contains the following datasets:

1. **users.csv** – Customer demographic information
2. **orders.csv** – Order transaction details
3. **restaurant.csv** – Restaurant information
4. **food.csv** – Food items and cuisine types
5. **menu.csv** – Restaurant menu and pricing

---

## 🧹 Data Cleaning (Performed in SQL)

Data cleaning steps included:

* Renaming columns with spaces
* Handling missing values
* Removing duplicate records
* Fixing incorrect data types
* Standardizing column names
* Preparing data for analysis

Example:

```sql
ALTER TABLE users
RENAME COLUMN `Monthly Income` TO monthly_income;
```

---

## 📊 Analysis Performed

The following business questions were analyzed:

### Customer Analysis

* Top **15 highest-spending users**
* Order frequency by **income group**
* Spending behavior by **gender**

### Restaurant Analysis

* Top **10 restaurants by total sales**
* Cities with the **most restaurants**
* Restaurants with the **most diverse menus**

### Menu & Food Analysis

* Most ordered food items
* Top cuisines by **average menu price**
* Distribution of **vegetarian vs non-vegetarian food**

### Order Trends

* Monthly order trends
* Peak ordering days of the week
* Popular cuisines by order volume

---

## 📈 Key Insights

Some insights discovered from the dataset:

* Certain cities have a **high concentration of restaurants**, indicating strong market demand.
* A small number of users contribute to **high total spending**.
* **Weekend days** tend to have higher order volumes.
* Some cuisines have significantly **higher average menu prices**.
* Restaurants with more **menu diversity attract more orders**.

---

## 📁 Project Structure

```
Food-Delivery-Analysis
│
├── datasets
│   ├── users.csv
│   ├── orders.csv
│   ├── restaurant.csv
│   ├── food.csv
│   └── menu.csv
│
├── sql_queries
│   └── analysis_queries.sql
│
└── README.md
```

---

## 🚀 Learning Outcomes

Through this project I practiced:

* SQL Joins
* Aggregations
* Data Cleaning
* Business Data Analysis
* Query Optimization
