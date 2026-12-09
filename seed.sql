-- Sample data
INSERT INTO customers (customer_id, full_name, email, city, joined_on) VALUES
 (1, 'Aarav Sharma',  'aarav@example.com',  'Guwahati', '2025-01-15'),
 (2, 'Priya Das',     'priya@example.com',  'Delhi',    '2025-03-02'),
 (3, 'Rohan Mehta',   'rohan@example.com',  'Mumbai',   '2025-06-20'),
 (4, 'Ananya Bora',   'ananya@example.com', 'Guwahati', '2025-09-11'),
 (5, 'Kabir Singh',   'kabir@example.com',  'Delhi',    '2026-02-05'),
 (6, 'Meera Nair',    'meera@example.com',  'Kochi',    '2026-04-18');

INSERT INTO categories (category_id, name) VALUES
 (1, 'Fiction'), (2, 'Science'), (3, 'History'), (4, 'Technology');

INSERT INTO authors (author_id, name, country) VALUES
 (1, 'Amitav Ghosh',    'India'),
 (2, 'Yuval Noah Harari','Israel'),
 (3, 'Carl Sagan',      'USA'),
 (4, 'Martin Kleppmann','UK'),
 (5, 'Arundhati Roy',   'India'),
 (6, 'Brian Kernighan', 'Canada'),
 (7, 'Dennis Ritchie',  'USA');

INSERT INTO books (book_id, title, category_id, price, stock, published_year) VALUES
 (1, 'The Shadow Lines',                    1, 350.00, 25, 1988),
 (2, 'Sapiens',                             3, 499.00, 40, 2011),
 (3, 'Cosmos',                              2, 450.00, 18, 1980),
 (4, 'Designing Data-Intensive Applications',4, 1200.00, 12, 2017),
 (5, 'The God of Small Things',             1, 399.00, 30, 1997),
 (6, 'The C Programming Language',          4, 800.00, 9,  1978),
 (7, 'Homo Deus',                           3, 520.00, 22, 2015),
 (8, 'Contact',                             1, 299.00, 0,  1985),
 (9, 'A Brief History of Time',             2, 380.00, 15, 1988);

INSERT INTO book_authors (book_id, author_id) VALUES
 (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(6,7),(7,2),(8,3);

INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
 (1, 1, '2026-01-10', 'delivered'),
 (2, 2, '2026-02-14', 'delivered'),
 (3, 1, '2026-03-03', 'delivered'),
 (4, 3, '2026-03-21', 'cancelled'),
 (5, 4, '2026-05-09', 'delivered'),
 (6, 5, '2026-06-30', 'shipped'),
 (7, 2, '2026-08-12', 'delivered'),
 (8, 1, '2026-11-25', 'pending'),
 (9, 6, '2026-11-28', 'shipped');

INSERT INTO order_items (order_id, book_id, quantity, unit_price) VALUES
 (1, 1, 1, 350.00), (1, 2, 1, 499.00),
 (2, 4, 1, 1200.00),
 (3, 3, 2, 450.00), (3, 5, 1, 399.00),
 (4, 6, 1, 800.00),
 (5, 2, 1, 499.00), (5, 7, 1, 520.00),
 (6, 4, 1, 1200.00), (6, 6, 1, 800.00),
 (7, 5, 2, 399.00), (7, 1, 1, 350.00),
 (8, 7, 1, 520.00),
 (9, 3, 1, 450.00), (9, 8, 1, 299.00);
