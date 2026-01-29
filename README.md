# Olist E-commerce Data Analysis (SQL)

## 📌 Overview
This project contains a set of SQL queries designed to analyze the **Olist Brazilian E-commerce Dataset**.  
The analysis focuses on customer distribution, order trends, product category performance, and delivery efficiency.

The goal is to extract **business-relevant insights** that can help understand customer behavior, sales dynamics, and logistics performance.

---

## 📂 Dataset
The analysis is based on the **Olist dataset**, which includes information about:
- Customers
- Orders
- Products
- Product categories
- Order delivery timelines

The dataset is widely used for practicing real-world SQL and data analysis skills.

---

## 🛠️ Tools & Technologies
- SQL (MySQL / PostgreSQL compatible with minor adjustments)
- Relational database containing Olist tables

---

## 📊 Analysis Breakdown

### 1️⃣ Customers Count by City and State
**Objective:**  
Identify where customers are geographically concentrated.

**Description:**  
Counts the total number of customers grouped by city and state, ordered from highest to lowest.

**Business Value:**
- Supports regional marketing strategies
- Assists logistics and warehouse planning

---

### 2️⃣ Orders Placed per Day
**Objective:**  
Analyze daily order volume trends.

**Description:**  
Counts the number of orders placed per day using the order purchase timestamp.

**Business Value:**
- Detects seasonal or promotional spikes
- Helps forecast demand and staffing requirements

---

### 3️⃣ Most Ordered Product Categories
**Objective:**  
Determine the most popular product categories.

**Description:**  
Joins products, order items, and category translation tables to rank categories by total orders.

**Business Value:**
- Highlights top-performing categories
- Supports inventory and marketing decisions

---

### 4️⃣ Average Delivery Delay by Month and Year
**Objective:**  
Evaluate delivery performance over time.

**Description:**  
Calculates the average difference (in days) between estimated and actual delivery dates, grouped by month and year.

**Business Value:**
- Tracks logistics efficiency
- Identifies periods with frequent delivery delays

---

## ▶️ How to Run
1. Import the Olist dataset into your SQL database.
2. Ensure required tables exist:
   - customers
   - orders
   - products
   - order_items
   - category_name
3. Run each SQL query section independently.

---

## 🚀 Future Enhancements
- Revenue and profit analysis
- Customer retention and cohort analysis
- Dashboard creation (Power BI / Tableau)
- Query optimization for large datasets

---

## 👤 Author
**Ahmed Sayed**  
PharmD | Data & Technology Enthusiast  
Interested in data analysis, system design, and real-world datasets