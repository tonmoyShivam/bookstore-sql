-- Analysis queries. Each block is labelled so you can run them one at a time.

-- Q1. Basic JOIN: every order with customer name and total
SELECT o.order_id, c.full_name, o.order_date, o.status, t.order_total
FROM orders o
JOIN customers c      ON c.customer_id = o.customer_id
JOIN v_order_totals t ON t.order_id = o.order_id
ORDER BY o.order_date;

-- Q2. Revenue by category (excluding cancelled orders)
SELECT c.name AS category,
       SUM(oi.quantity * oi.unit_price) AS revenue,
       SUM(oi.quantity)                 AS units
FROM order_items oi
JOIN orders o     ON o.order_id = oi.order_id AND o.status <> 'cancelled'
JOIN books b      ON b.book_id = oi.book_id
JOIN categories c ON c.category_id = b.category_id
GROUP BY c.name
ORDER BY revenue DESC;

-- Q3. Top 3 customers by lifetime spend (cancelled excluded)
SELECT c.full_name, c.city, ROUND(SUM(t.order_total), 2) AS lifetime_spend
FROM customers c
JOIN v_order_totals t ON t.customer_id = c.customer_id
WHERE t.status <> 'cancelled'
GROUP BY c.customer_id
ORDER BY lifetime_spend DESC
LIMIT 3;

-- Q4. Monthly revenue with running total (window functions)
WITH monthly AS (
    SELECT strftime('%Y-%m', order_date) AS month,
           SUM(order_total)              AS revenue
    FROM v_order_totals
    WHERE status <> 'cancelled'
    GROUP BY month
)
SELECT month,
       revenue,
       SUM(revenue) OVER (ORDER BY month) AS running_total
FROM monthly
ORDER BY month;

-- Q5. Best-selling book within each category (RANK window function)
SELECT category, title, units_sold
FROM (
    SELECT category, title, units_sold,
           RANK() OVER (PARTITION BY category ORDER BY units_sold DESC) AS rnk
    FROM v_book_sales
) ranked
WHERE rnk = 1 AND units_sold > 0
ORDER BY category;

-- Q6. Books that have never been ordered (anti-join)
SELECT b.book_id, b.title
FROM books b
LEFT JOIN order_items oi ON oi.book_id = b.book_id
WHERE oi.book_id IS NULL;

-- Q7. Customers who ordered in more than one month (HAVING + DISTINCT)
SELECT c.full_name, COUNT(DISTINCT strftime('%Y-%m', o.order_date)) AS active_months
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id
HAVING active_months > 1;

-- Q8. Authors with their books (many-to-many, GROUP_CONCAT)
SELECT a.name AS author, GROUP_CONCAT(b.title, ' | ') AS books
FROM authors a
JOIN book_authors ba ON ba.author_id = a.author_id
JOIN books b         ON b.book_id = ba.book_id
GROUP BY a.author_id
ORDER BY a.name;

-- Q9. Low-stock alert
SELECT title, stock
FROM books
WHERE stock < 10
ORDER BY stock;

-- Q10. Average order value per city
SELECT c.city, COUNT(*) AS orders, ROUND(AVG(t.order_total), 2) AS avg_order_value
FROM v_order_totals t
JOIN customers c ON c.customer_id = t.customer_id
WHERE t.status <> 'cancelled'
GROUP BY c.city
ORDER BY avg_order_value DESC;
