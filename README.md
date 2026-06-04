# DBT E-Commerce Analytics

A production-grade DBT project built on the TPC-H dataset using Snowflake.

## Project Overview
This project transforms raw TPC-H e-commerce data into analytics-ready models
using DBT best practices including staging/intermediate/marts architecture,
data testing, and documentation.

## Data Sources
TPC-H benchmark dataset (Snowflake sample data)
- 1.5 million orders
- 6 million line items
- 150,000 customers
- 25 nations

## Project Structure

models/
├── staging/          # Clean and rename raw source data
├── intermediate/     # Business logic and joins
└── marts/            # Final analytics-ready tables

## Models

### Staging
| Model | Description |
|-------|-------------|
| stg_orders | Cleaned orders data |
| stg_customers | Cleaned customer data |
| stg_line_items | Cleaned line item data |
| stg_nations | Nation reference data |

### Intermediate
| Model | Description |
|-------|-------------|
| int_order_items | Orders joined with line items and customer data |
| int_customers | Customers enriched with nation information |

### Marts
| Model | Description |
|-------|-------------|
| fct_orders | Order level fact table with revenue metrics |
| fct_revenue_by_nation | Monthly revenue aggregated by nation |
| dim_customers | Customer dimension with order history |

## Tests
16 data quality tests covering:
- Uniqueness
- Not null constraints
- Accepted values

## Setup
1. Install dbt-snowflake: `pip install dbt-snowflake`
2. Configure profiles.yml with your Snowflake credentials
3. Run the project: `dbt build`

## Technologies
- DBT Core 1.11
- Snowflake
- SQL