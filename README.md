# SQL Order Database — Schema Design

## Project purpose
A fictional SQL database schema design exercise based on the supplied 24-row practice dataset. The project normalizes the source into `customers`, `products`, and `orders` tables.

## Files
- `practice-data-original.csv` — unchanged copy of the supplied input.
- `customers.csv` — unique customer IDs.
- `products.csv` — unique product IDs.
- `orders.csv` — order-level records.
- `schema.sql` — SQLite-compatible DDL, keys, foreign keys and checks.
- `ERD.md` — entity relationship diagram in Mermaid syntax.
- `validation-results.csv` — three test cases with expected/observed results.
- `validation_evidence.txt` — reproducible test output.
- `data-dictionary.csv` — supplied field definitions.
- `mock-input.json` — supplied JSON practice input.

## Tools and setup
Use SQLite (for example, DB Browser for SQLite) or Python's built-in `sqlite3` module. No server or real account is required.

To create the database with Python:
```python
import sqlite3
conn = sqlite3.connect("orders.db")
conn.execute("PRAGMA foreign_keys = ON")
conn.executescript(open("schema.sql", encoding="utf-8").read())
```
Then import `customers.csv`, `products.csv`, and `orders.csv` into matching tables, or use your SQLite GUI's CSV import feature. Make sure foreign-key enforcement is enabled for the connection.

## Normalization and design decisions
1. `customers` stores one row per distinct `customer_id` (8 rows).
2. `products` stores one row per distinct `product_id` (8 rows).
3. `orders` stores one row per `order_id` (24 rows), with foreign keys to customer and product.
4. The source does not include customer names, product names, addresses, or descriptions. Those attributes were not invented.
5. `price` changes for repeated product IDs in the source, so it is retained on each order as an order-specific price. The source does not state currency or whether price is unit or line-total; this project preserves the supplied numeric value and documents it as a fictional per-order price without assigning a currency.
6. `quantity` is a positive integer. `price` is non-negative. Status is constrained to the observed values `open`, `pending`, and `closed`.
7. Missing values are not silently replaced. The supplied dataset has no missing values in its six fields.

## Original-to-output workflow
1. Read the original CSV and supplied data dictionary.
2. Preserve the original input as `practice-data-original.csv`.
3. Extract unique customer and product IDs into separate tables.
4. Keep order attributes and references in `orders.csv`.
5. Apply the DDL and run the validation tests.
6. Review the validation CSV and evidence log.

## Validation
See `validation-results.csv` and `validation_evidence.txt`. Tests cover normal input, empty input, and a constraint violation. The expected and observed outcomes are recorded.

## Limitations
- The supplied input contains identifiers only; no customer/product descriptive details can be modeled.
- Currency and price semantics are unspecified.
- The source has one product per order record. A production design allowing multiple products per order would normally use an `order_items` table, but that is outside the supplied six-field task.
- This is a local fictional practice database, not a production system.
