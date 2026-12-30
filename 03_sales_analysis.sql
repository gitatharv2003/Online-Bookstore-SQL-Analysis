-- Online Bookstore SQL Analysis | PostgreSQL
-- 11 basic and 9 advanced business questions
-- Run after the schema and CSV imports are complete.

-- BASIC 01: Retrieve all fiction books.
SELECT *
FROM books
WHERE genre = 'Fiction';

-- BASIC 02: Find books published after 1950.
SELECT *
FROM books
WHERE published_year > 1950;

-- BASIC 03: List customers from Canada.
SELECT *
FROM customers
WHERE country = 'Canada';

-- BASIC 04: Show orders placed in November 2023.
SELECT *
FROM orders
WHERE order_date >= DATE '2023-11-01'
  AND order_date < DATE '2023-12-01';

-- BASIC 05: Calculate total stock.
SELECT SUM(stock) AS total_stock
FROM books;

-- BASIC 06: Find the most expensive book.
SELECT *
FROM books
WHERE price IS NOT NULL
ORDER BY price DESC, book_id
LIMIT 1;

-- BASIC 07: Find customers who bought more than one unit in an order.
-- Avoid exposing email or phone in the output.
SELECT DISTINCT c.customer_id, c.name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.quantity > 1
ORDER BY c.customer_id;

-- BASIC 08: Retrieve orders above 20 currency units.
SELECT *
FROM orders
WHERE total_amount > 20;

-- BASIC 09: List available genres.
SELECT DISTINCT genre
FROM books
ORDER BY genre;

-- BASIC 10: Find the book with the lowest stock.
SELECT *
FROM books
WHERE stock IS NOT NULL
ORDER BY stock ASC, book_id
LIMIT 1;

-- BASIC 11: Calculate total revenue.
SELECT SUM(total_amount) AS total_revenue
FROM orders;

-- ADVANCED 01: Find quantity sold by genre.
SELECT b.genre, SUM(o.quantity) AS total_books_sold
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.genre
ORDER BY total_books_sold DESC, b.genre;

-- ADVANCED 02: Find average Fantasy book price.
SELECT AVG(price) AS avg_price
FROM books
WHERE genre = 'Fantasy';

-- ADVANCED 03: Find customers with at least two orders.
SELECT c.customer_id, c.name, COUNT(o.order_id) AS order_count
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) >= 2
ORDER BY order_count DESC, c.customer_id;

-- ADVANCED 04: Find the most frequently ordered book (order count).
SELECT b.book_id, b.title, COUNT(o.order_id) AS order_count
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY order_count DESC, b.book_id
LIMIT 1;

-- ADVANCED 05: Find the three most expensive Fantasy books.
SELECT *
FROM books
WHERE genre = 'Fantasy' AND price IS NOT NULL
ORDER BY price DESC, book_id
LIMIT 3;

-- ADVANCED 06: Calculate quantity sold by author.
SELECT b.author, SUM(o.quantity) AS total_books_sold
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.author
ORDER BY total_books_sold DESC, b.author;

-- ADVANCED 07: List cities with customers whose cumulative spend exceeds 30.
WITH customer_spend AS (
    SELECT customer_id, SUM(total_amount) AS total_spend
    FROM orders
    GROUP BY customer_id
    HAVING SUM(total_amount) > 30
)
SELECT DISTINCT c.city
FROM customer_spend s
JOIN customers c ON s.customer_id = c.customer_id
WHERE c.city IS NOT NULL
ORDER BY c.city;

-- ADVANCED 08: Find the customer with the highest cumulative spend.
SELECT c.customer_id, c.name, SUM(o.total_amount) AS total_spend
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spend DESC NULLS LAST, c.customer_id
LIMIT 1;

-- ADVANCED 09: Estimate remaining stock after all orders.
-- Assumes books.stock is the starting inventory, before these orders.
SELECT b.book_id, b.title, b.stock,
       COALESCE(SUM(o.quantity), 0) AS order_quantity,
       b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_stock
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id, b.title, b.stock
ORDER BY b.book_id;
