# Bookstore SQL Project

A small relational database for an online bookstore, with sample data and ten analysis queries.
Written for SQLite (no server needed); the SQL is standard enough to port to PostgreSQL or MySQL.

## Files

| File | Purpose |
|------|---------|
| `schema.sql`  | Tables, constraints, indexes and two views |
| `seed.sql`    | Sample customers, books, authors, orders |
| `queries.sql` | 10 labelled analysis queries (joins, aggregates, CTEs, window functions) |

## Data model

```
customers 1──* orders 1──* order_items *──1 books *──1 categories
                                            │
                                    book_authors (many-to-many)
                                            │
                                         authors
```

## Run it

```bash
sqlite3 bookstore.db < schema.sql
sqlite3 bookstore.db < seed.sql
sqlite3 -header -column bookstore.db < queries.sql
```

Or interactively:

```bash
sqlite3 bookstore.db
sqlite> .headers on
sqlite> .mode column
sqlite> .read queries.sql
```

## What it demonstrates

- Primary/foreign keys, `CHECK`, `UNIQUE`, composite keys
- Many-to-many relationship via a junction table
- Views for reusable logic
- `JOIN`, `LEFT JOIN` anti-joins, `GROUP BY` / `HAVING`
- CTEs and window functions (`SUM() OVER`, `RANK() OVER`)

## Ideas to extend

- Add a `reviews` table and compute average ratings per book
- Add triggers that decrement `books.stock` when an order item is inserted
- Add a `returns` table and net revenue calculations
