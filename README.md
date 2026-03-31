# Customer & Revenue Analysis with BigQuery

SQL-based analysis of customer and revenue patterns using the `thelook_ecommerce` public dataset in BigQuery.

## Objective

Analyze revenue distribution, order behavior, and product category performance using multi-table joins.

## Dataset

- Source: BigQuery public dataset
- Dataset: `bigquery-public-data.thelook_ecommerce`
- Tables used:
  - `orders`
  - `order_items`
  - `users`
  - `products`

## Questions

- Which countries generate the most revenue?
- Are revenue differences driven by order volume or average order value?
- Which product categories contribute the most revenue?
- Which countries show stronger user value metrics such as orders per user or revenue per user?

## Key Findings

### Revenue by Country
- China generated the highest revenue, followed by the United States and Brasil.
- Revenue appears concentrated in a small number of countries.

### Order Value
- Average order value was relatively similar across top countries, roughly in the mid-80s range.
- Revenue differences were driven more by order volume than by large differences in order value.

### Product Categories
- Top categories by revenue included Outerwear & Coats, Jeans, and Sweaters.
- Revenue was concentrated in core apparel categories.

### Customer Value
- Additional metrics such as orders per user and revenue per user were used to compare customer behavior across countries.

## Skills Demonstrated

- SQL joins across multiple tables
- Aggregation and grouping
- Business metric calculation
- Basic analytical interpretation

## Tech Stack

- BigQuery
- SQL

## Project Structure

```text
bigquery-customer-revenue-analysis/
├── README.md
├── sql/
│   └── analysis.sql
└── images/
```

## Example Output

![Revenue by Country](images/revenue_by_country.png)
![Total Order by Country](images/total_order_by_country.png)