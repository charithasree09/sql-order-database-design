-- SQL Order Database Schema
-- SQLite-compatible DDL. Input values are fictional practice data.
-- Assumptions:
-- 1. IDs are text identifiers and are preserved exactly.
-- 2. quantity must be a positive whole number.
-- 3. price is a non-negative fictional per-order unit price; the source does not specify currency.
-- 4. status is limited to the observed values: open, pending, closed.
-- 5. Customer and product descriptive attributes were not supplied, so these tables contain IDs only.
-- 6. price remains in orders because the same product has different prices across orders.

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS customers (
    customer_id TEXT PRIMARY KEY
);

CREATE TABLE IF NOT EXISTS products (
    product_id TEXT PRIMARY KEY
);

CREATE TABLE IF NOT EXISTS orders (
    order_id TEXT PRIMARY KEY,
    customer_id TEXT NOT NULL,
    product_id TEXT NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    price NUMERIC NOT NULL CHECK (price >= 0),
    status TEXT NOT NULL CHECK (status IN ('open', 'pending', 'closed')),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
