# 🍔 Swiggy SQL Analytics Project

<div align="center">

# 📊 Swiggy Food Delivery Analytics System

### End-to-End SQL Database & Business Analytics Case Study

🚀 Database Design • SQL Queries • Business Intelligence • Performance Analytics

![SQL](https://img.shields.io/badge/SQL-MySQL-blue?style=for-the-badge)
![Database](https://img.shields.io/badge/Database-Relational-green?style=for-the-badge)
![Analytics](https://img.shields.io/badge/Analytics-Business-orange?style=for-the-badge)
![Project](https://img.shields.io/badge/Project-Food%20Delivery-red?style=for-the-badge)

</div>

---

# 📖 Project Overview

The **Swiggy SQL Analytics Project** is a complete relational database system designed to simulate a real-world food delivery platform similar to **Swiggy**, **Zomato**, and **Uber Eats**.

The project focuses on managing and analyzing:

✅ Customer Data  
✅ Restaurant Operations  
✅ Order Transactions  
✅ Delivery Tracking  
✅ Rider Performance  
✅ Revenue Analytics  

Using SQL and relational database concepts, this project transforms raw transactional data into meaningful business insights.

---

# 🎯 Business Objective

Food delivery companies process thousands of orders daily.

To improve efficiency and profitability, businesses need answers to questions like:

- Which restaurants generate the highest revenue?
- Who are the most valuable customers?
- Which riders complete the most deliveries?
- What are the peak ordering periods?
- Which cities contribute the most sales?
- How do ratings impact restaurant performance?

This database system helps answer these questions using SQL analytics.

---

# 🏗️ Database Architecture

## Entity Relationship Structure

```text
Customers
    │
    ▼
 Orders
    │
    ▼
Deliveries
    ▲
    │
 Riders

 Orders
    │
    ▼
Restaurants
```

---

# 🗄️ Database Tables

## 👤 Customers

Stores customer details and registration information.

| Column | Description |
|----------|------------|
| customer_id | Unique Customer ID |
| customer_name | Customer Name |
| age | Customer Age |
| gender | Gender |
| registration_date | Registration Date |

### Key Uses

- Customer Segmentation
- Retention Analysis
- Demographic Insights

---

## 🍽️ Restaurants

Stores restaurant information.

| Column | Description |
|----------|------------|
| restaurant_id | Unique Restaurant ID |
| restaurant_name | Restaurant Name |
| city | Restaurant City |
| opening_hours | Business Hours |

### Key Uses

- Revenue Tracking
- Restaurant Ranking
- City-Based Analysis

---

## 🛒 Orders

Stores all customer orders.

| Column | Description |
|----------|------------|
| order_id | Unique Order ID |
| customer_id | Customer Reference |
| restaurant_id | Restaurant Reference |
| order_item | Ordered Food Item |
| order_date | Order Date |
| order_time | Order Time |
| order_status | Order Status |
| total_amount | Order Value |
| rating | Customer Rating |

### Key Uses

- Revenue Analysis
- Order Monitoring
- Customer Satisfaction

---

## 🛵 Riders

Stores delivery partner information.

| Column | Description |
|----------|------------|
| rider_id | Unique Rider ID |
| rider_name | Rider Name |
| sign_up | Joining Date |

### Key Uses

- Rider Performance
- Delivery Tracking

---

## 🚚 Deliveries

Tracks order deliveries.

| Column | Description |
|----------|------------|
| delivery_id | Unique Delivery ID |
| order_id | Linked Order |
| delivery_status | Delivery Status |
| delivery_time | Delivery Time |
| rider_id | Assigned Rider |

### Key Uses

- Delivery Success Analysis
- Rider Allocation
- Operational Efficiency

---

# 🔗 Database Relationships

## One Customer → Many Orders

```sql
customers.customer_id
        ↓
orders.customer_id
```

---

## One Restaurant → Many Orders

```sql
restaurants.restaurant_id
          ↓
orders.restaurant_id
```

---

## One Rider → Many Deliveries

```sql
riders.rider_id
      ↓
deliveries.rider_id
```

---

## One Order → One Delivery

```sql
orders.order_id
      ↓
deliveries.order_id
```

---

# 📈 Business KPIs

## 💰 Revenue KPIs

- Total Revenue
- Average Order Value
- Revenue by Restaurant
- Revenue by City

---

## 👥 Customer KPIs

- Total Customers
- Repeat Customers
- Average Customer Spend
- Customer Lifetime Value

---

## 🍴 Restaurant KPIs

- Total Orders
- Revenue Contribution
- Average Rating
- Order Success Rate

---

## 🚴 Rider KPIs

- Total Deliveries
- Successful Deliveries
- Rider Productivity
- Average Delivery Time

---

# 🔥 SQL Analytics Queries

## Top Customers by Spending

```sql
SELECT
    c.customer_name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;
```

---

## Top Revenue Generating Restaurants

```sql
SELECT
    r.restaurant_name,
    SUM(o.total_amount) AS revenue
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
ORDER BY revenue DESC;
```

---

## Average Rating by Restaurant

```sql
SELECT
    r.restaurant_name,
    AVG(o.rating) AS avg_rating
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name;
```

---

## Rider Performance Report

```sql
SELECT
    r.rider_name,
    COUNT(*) AS deliveries_completed
FROM riders r
JOIN deliveries d
ON r.rider_id = d.rider_id
WHERE d.delivery_status = 'Delivered'
GROUP BY r.rider_name
ORDER BY deliveries_completed DESC;
```

---

# 📊 Business Insights Generated

### 👤 Customer Insights

✔ Most Active Customers

✔ Highest Spending Customers

✔ Repeat Purchase Behavior

✔ Customer Retention Trends

---

### 🍽️ Restaurant Insights

✔ Best Performing Restaurants

✔ Revenue Leaders

✔ Highest Rated Restaurants

✔ Most Ordered Food Items

---

### 🚚 Delivery Insights

✔ Fastest Delivery Riders

✔ Delivery Success Rate

✔ Average Delivery Time

✔ Rider Efficiency Analysis

---

### 📈 Operational Insights

✔ Peak Order Hours

✔ Peak Order Days

✔ City-Wise Revenue Distribution

✔ Demand Trend Analysis

---

# 🛠️ Technology Stack

| Technology | Purpose |
|------------|---------|
| MySQL | Database Management |
| SQL | Data Querying |
| ER Modeling | Database Design |
| Analytics | Business Intelligence |

---

# 🌟 Project Highlights

✨ Real-World Food Delivery Business Scenario

✨ Fully Normalized Relational Database

✨ Strong Foreign Key Relationships

✨ SQL-Based Business Analytics

✨ Revenue & Profitability Insights

✨ Customer Behavior Analysis

✨ Delivery Performance Monitoring

✨ Scalable Database Architecture

---

# 🚀 Real-World Applications

This project architecture can be extended for:

🍔 Swiggy

🍕 Zomato

🍟 Uber Eats

🥗 DoorDash

🛒 Food Delivery Startups

---

# 🏆 Conclusion

The **Swiggy SQL Analytics Project** demonstrates how relational databases and SQL can be used to manage food delivery operations and generate valuable business insights.

The project provides a strong foundation for:

- Database Management
- SQL Analytics
- Business Intelligence
- Data Analyst Portfolio Projects
- Real-World Case Study Development

---

# 👨‍💻 Author

## **NILAYRAJ ANIL SHARMA**

### Data Analyst | SQL Developer | Business Intelligence Enthusiast

📌 Project: Swiggy SQL Analytics Project

📌 Domain: Food Delivery Analytics

📌 Database: MySQL

📌 Focus Areas:
- SQL Analytics
- Database Design
- Business Intelligence
- Data Visualization
- Data-Driven Decision Making

---

<div align="center">

### ⭐ If you found this project useful, don't forget to Star the Repository!

🚀 Happy Querying & Data Analysis 🚀

</div>
