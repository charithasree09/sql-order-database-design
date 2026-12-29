# Entity Relationship Diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    PRODUCTS  ||--o{ ORDERS : appears_in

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
        INTEGER quantity
        NUMERIC price
        TEXT status
    }
```

One customer can place many orders. One product can appear in many orders.
Each order references exactly one customer and one product.
