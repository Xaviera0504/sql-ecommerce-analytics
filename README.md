SQL analytics project using real Brazilian e-commerce data from Kaggle. Demonstrates: joins, CTEs, window functions, and aggregations.

cat > README.md << 'EOF'
# Olist E-Commerce SQL Analytics Project

## Overview
SQL analytics project using real Brazilian e-commerce data from Kaggle. Demonstrates: joins, CTEs, window functions, and aggregations.

## Dataset
**Olist Brazilian E-Commerce Dataset**
- customers: 99K unique customers
- orders: 99K orders (one per customer)
- order_items: 112K line items
- products: 32K products across 73 categories

## Queries Included

### 1. Customer Purchase Frequency
Basic aggregation with GROUP BY.
- **Skills**: COUNT, GROUP BY, ORDER BY

### 2. Revenue by City
Multi-table JOIN linking orders → customers → order_items.
- **Skills**: JOIN, SUM, GROUP BY

### 3. Running Total Revenue (Window Functions)
Cumulative revenue across cities.
- **Skills**: OVER, window functions, SUM with PARTITION

### 4. Category Analysis (CTEs)
Multi-table CTE with aggregations.
- **Skills**: WITH, COUNT DISTINCT, AVG, SUM, JOIN (3 tables)

### 5. Least Popular Products (LEFT JOIN)
Products and their order frequency.
- **Skills**: LEFT JOIN, GROUP BY, HAVING

## Key Insights
- 100% one-time buyers (no repeat purchases)
- São Paulo: ~40% of total revenue
- beleza_saude (health/beauty): dominates with 8.8K orders

## Technologies
- SQL: SQLite3
- Data: Kaggle (Brazilian E-Commerce Dataset)
