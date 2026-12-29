# Entity Relationship Diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    PRODUCTS ||--o{ ORDERS : appears_in

    CUSTOMERS {
        TEXT customer_id PK
    }

    PRODUCTS {
        TEXT product_id PK
    }

    ORDERS {
        TEXT order_id PK
        TEXT customer_id FK
        TEXT product_id FK
        INTEGER quantity "NOT NULL, CHECK quantity > 0"
        NUMERIC price "NOT NULL, CHECK price >= 0"
        TEXT status "NOT NULL, CHECK open, pending, closed"
    }
```

## Relationships

1. One customer can place many orders.
2. One product can appear in many orders.
3. Each order references exactly one customer and one product.
4. Customer and product IDs are maintained using foreign-key relationships.
