-- Create table book

DROP TABLE IF EXISTS book;
CREATE TABLE book(
	Book_ID SERIAL PRIMARY KEY,
	Title VARCHAR(100),
	Author VARCHAR(100),
	Genre VARCHAR(50),
	Published_Year INT,
	Price DECIMAL(10,2),
	Stock INT
);

-- import data in book

COPY
booK(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'C:\Users\ah482\OneDrive\Desktop\All Excel Practice Files\Books.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM book;

-- Create table customer

DROP TABLE IF EXISTS customer;
CREATE TABLE customer(
	Customer_ID SERIAL PRIMARY KEY,
	Name VARCHAR(100),
	Email VARCHAR(100),
	Phone VARCHAR(15),
	City VARCHAR(100),
	Country VARCHAR(150)
);

SELECT * FROM customer;

-- Create table orders
DROP TABLE IF EXISTS orders;
CREATE TABLE orders(
	Order_ID SERIAL PRIMARY KEY,
	Customer_ID INT REFERENCES customer(Customer_ID),
	Book_ID INT REFERENCES book(Book_ID),
	Order_Date DATE,
	Quantity INT,
	Total_Amount DECIMAL(10,2)
);

-- import data in orders

COPY
orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
FROM 'C:\Users\ah482\OneDrive\Desktop\All Excel Practice Files\Orders.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM orders;


-- Q1 retrieve all books in the "Fiction" genre.
SELECT book_id,title,author,genre
FROM book
WHERE genre = 'Fiction';

-- Q2 find book published after the year 1950:
SELECT * FROM book
WHERE published_year >=1950;

-- Q3 List all customer from the "canada"

SELECT * FROM customer
WHERE country = 'Canada';

-- Q4 Show orders placed in November 2023
SELECT * FROM orders
WHERE order_date BETWEEN '01,11,2023' AND '30,11,2023';

--Q5 Retrieve the total stock of book available

SELECT SUM(stock) AS toatal_stock
FROM book;

-- Q6 find the details of most expensive book.

SELECT book_id,title,price
FROM book
ORDER BY price DESC
LIMIT 1;


-- Q7 Show all customers who ordered more then 1 quantity of a book 

SELECT * FROM orders
WHERE quantity > 1;

--Q8 Retrieves all orders where the total amount exceeds $20.

SELECT * FROM orders
WHERE total_amount > 20;

-- Q9 List all genre availabel in book table
SELECT DISTINCT  genre FROM book;

-- Q10 Find the book with lowest_stock
SELECT * FROM book
ORDER BY stock
LIMIT 1;

-- Q11 Calculate total revenue generated from all orders

SELECT SUM(total_amount) AS total_revenue
FROM orders;

-- Advance query

-- Q1 Retrieve the total number of book sold for each genre.

SELECT b.genre , SUM(o.quantity) AS Total_sold_book
FROM orders o
JOIN book b ON b.book_id = o.book_id
GROUP BY b.genre;

-- Q2 find the average price of book in the "Fantasy" genre

SELECT Genre,AVG(Price) AS Averag_price
FROM book
WHERE Genre = 'Fantasy'
GROUP BY Genre;

-- Q3 Lsit of all customers who placed at least 2 orderes

SELECT o.customer_id , c.name, COUNT(o.order_id) AS order_count
FROM orders o
JOIN customer c ON c.customer_id = o.customer_id
GROUP BY o.customer_id , c.name
HAVING COUNT(o.order_id) >= 2;

-- Q4 find most frequently ordered book
SELECT o.book_id,b.title,COUNT(o.book_id) AS frequently_book
FROM orders o
JOIN book b ON o.book_id = b.book_id
GROUP BY o.book_id,b.title
ORDER BY frequently_book DESC
LIMIT 1;

-- Q5 show the top 3 expensive book on "Fantasy" genre
SELECT * FROM book
WHERE genre ='Fantasy'
ORDER BY price DESC
LIMIT 3;

-- Q6 Retrieve the total quantity of books sold by each author
SELECT b.author, SUM(o.quantity) AS total_sold_book
FROM book b
JOIN orders o ON o.book_id = b.book_id
GROUP BY b.author;

-- Q7 List the cities where costomers who spent $30 are located

SELECT c.city,o.total_amount AS spent_ovr_30
FROM customer c
JOIN orders o ON o.customer_id = c.customer_id
WHERE o.total_amount > 30;

-- Q8 find the customers who spent the most on order

SELECT c.name, SUM(o.total_amount) AS Total_spent
FROM orders o
JOIN customer c ON o.customer_id = c.customer_id
GROUP BY c.name
ORDER BY Total_spent DESC
LIMIT 1;









