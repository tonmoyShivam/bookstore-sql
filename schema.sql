-- Bookstore database schema (SQLite-compatible, portable to PostgreSQL with minor tweaks)
PRAGMA foreign_keys = ON;

DROP VIEW  IF EXISTS v_order_totals;
DROP VIEW  IF EXISTS v_book_sales;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS book_authors;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS authors;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    full_name   TEXT NOT NULL,
    email       TEXT NOT NULL UNIQUE,
    city        TEXT,
    joined_on   DATE NOT NULL
);

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name        TEXT NOT NULL UNIQUE
);

CREATE TABLE authors (
    author_id INTEGER PRIMARY KEY,
    name      TEXT NOT NULL,
    country   TEXT
);

CREATE TABLE books (
    book_id        INTEGER PRIMARY KEY,
    title          TEXT NOT NULL,
    category_id    INTEGER NOT NULL REFERENCES categories(category_id),
    price          NUMERIC NOT NULL CHECK (price >= 0),
    stock          INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    published_year INTEGER
);

-- Many-to-many: a book can have several authors
CREATE TABLE book_authors (
    book_id   INTEGER NOT NULL REFERENCES books(book_id),
    author_id INTEGER NOT NULL REFERENCES authors(author_id),
    PRIMARY KEY (book_id, author_id)
);

CREATE TABLE orders (
    order_id    INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date  DATE NOT NULL,
    status      TEXT NOT NULL CHECK (status IN ('pending','shipped','delivered','cancelled'))
);

CREATE TABLE order_items (
    order_id   INTEGER NOT NULL REFERENCES orders(order_id),
    book_id    INTEGER NOT NULL REFERENCES books(book_id),
    quantity   INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, book_id)
);

CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_date     ON orders(order_date);
CREATE INDEX idx_books_category  ON books(category_id);

-- Views
CREATE VIEW v_order_totals AS
SELECT o.order_id,
       o.customer_id,
       o.order_date,
       o.status,
       SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id;

CREATE VIEW v_book_sales AS
SELECT b.book_id,
       b.title,
       c.name AS category,
       COALESCE(SUM(oi.quantity), 0)                 AS units_sold,
       COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS revenue
FROM books b
JOIN categories c ON c.category_id = b.category_id
LEFT JOIN order_items oi ON oi.book_id = b.book_id
LEFT JOIN orders o ON o.order_id = oi.order_id AND o.status <> 'cancelled'
WHERE o.order_id IS NOT NULL OR oi.order_id IS NULL
GROUP BY b.book_id;
