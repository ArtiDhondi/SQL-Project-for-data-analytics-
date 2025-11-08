---online booked store 
-- Create databse 
CREATE DATABASE OnlineBookstore;

--switch to the database 
\c OnlineBookstore;

DROP TABLE IF EXISTS Books;
CREATE table Books (
      Book_ID SERIAL PRIMARY KEY ,
	  Title VARCHAR(100),
	  Author VARCHAR(100),
	  Genre VARCHAR(50),
	  Published_Year INT, 
	  Price NUMERIC(10,2),
	  Stock INT 
);
DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers(
     Customer_ID SERIAL PRIMARY KEY ,
	 Name VARCHAR(100),
	 Email VARCHAR(100),
	 Phone VARCHAR(15),
	 City VARCHAR(100),
	 Country VARCHAR(100)	 
);
DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
      Order_id SERIAL PRIMARY KEY ,
	  Customer_id INT REFERENCES Customers(Customer_ID),
	  Book_ID INT REFERENCES Books(Book_ID),
	  Order_Date DATE,
	  Quantity INT ,
	  Total_Amount NUMERIC(10,2)
); 

SELECT * FROM Books;
SELECT * FROM Customers ;
SELECT * FROM Orders;Title, Author 

COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM'All Excel Practice Files\CSV\Books.CSV'
CSV HEADER;





