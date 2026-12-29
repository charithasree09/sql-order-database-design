# SQL Order Database — Schema Design

## Project Purpose

This project is a fictional SQL database schema design exercise based on the supplied 24-row practice dataset.

The source data was normalized into three tables:

- `customers`
- `products`
- `orders`

The objective is to organize the data, reduce duplication, define relationships and apply database constraints.

## Project Files

- `customers.csv` — unique customer IDs.
- `products.csv` — unique product IDs.
- `orders.csv` — order-level records.
- `schema.sql` — SQLite-compatible table definitions, primary keys, foreign keys and constraints.
- `orders.db` — SQLite database containing the imported data.
- `ERD.md` — entity relationship diagram in Mermaid syntax.
- `data-dictionary.csv` — field definitions.
- `validation-results.csv` — validation test results.
- `validation_evidence.txt` — validation evidence summary.
- `validation-template-original.csv` — original validation template.
- `run_setup.py` — database setup script.

## Tools Used

- SQLite
- Python 3
- Python built-in `sqlite3` and `csv` modules
- Beekeeper Studio
- GitHub

## Database Design

### 1. Customers Table
Stores each unique customer ID. Contains 8 records.

### 2. Products Table
Stores each unique product ID. Contains 8 records.

### 3. Orders Table
Stores order information, including customer ID, product ID, quantity, price and status. Contains 24 records.

### Relationships

- One customer can have multiple orders.
- One product can appear in multiple orders.
- Each order references an existing customer and product.

## Normalization and Design Decisions

1. Customer IDs and product IDs are stored separately to reduce repeated values.
2. Primary keys uniquely identify records.
3. Foreign keys maintain relationships between orders, customers and products.
4. IDs are preserved as text.
5. Quantity must be a positive integer.
6. Price must be non-negative.
7. Status is restricted to `open`, `pending` and `closed`.
8. Price is retained in the orders table because the same product ID has different supplied prices.
9. No customer or product details were invented because they were not provided in the source dataset.

## Setup Instructions

1. Open the project folder.
2. Create or open the SQLite database `orders.db`.
3. Execute `schema.sql` to create the tables.
4. Import `customers.csv`, `products.csv` and `orders.csv` into their respective tables.
5. Enable foreign-key enforcement.
6. Verify the records using SQL SELECT queries.

## Validation

Four validation tests were performed:

| Test | Description | Result |
|---|---|---|
| T01 | Normal valid input | PASS |
| T02 | NULL quantity | PASS |
| T03 | Negative quantity | PASS |
| T04 | Invalid status | PASS |

The database accepted valid data and rejected invalid data according to the defined constraints.

Detailed results are available in `validation-results.csv` and `validation_evidence.txt`.

## Limitations

- The dataset contains identifiers only, without customer names or product descriptions.
- Currency and price semantics are unspecified.
- The source contains one product per order record.
- A production system supporting multiple products per order may require an additional `order_items` table.
- This is a fictional practice database, not a production system.

## Conclusion

The project demonstrates SQL database schema design, normalization, primary keys, foreign keys, data constraints and validation using SQLite.
