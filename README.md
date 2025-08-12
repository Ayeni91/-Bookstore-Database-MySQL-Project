# 📚 Bookstore Database – MySQL Project

## 📌 Project Overview

This project contains a **Bookstore Management System** implemented in **MySQL Workbench**.
It is designed to store and manage information about books, authors, customers, and sales transactions.

The database structure supports:

* Storing book and author details
* Managing customer records
* Tracking sales transactions
* Understanding purchasing trends

---

## 🗄️ Database Structure

The Bookstore database includes tables for:

* **Books** – Information about each book (title, genre, price, stock, etc.)
* **Authors** – Author details and their relationship to books
* **Customers** – Buyer details (name, contact info)
* **Orders** – Records of each purchase transaction
* **Order\_Details** – Specific books included in each order

---

## 🖼️ Entity Relationship Diagram (ERD)

![Entity Relationship Diagram](bookstore_ERD.png)


The ERD shows the relationships between tables, primary keys, and foreign keys for better database understanding.

---

## 🛠️ Tools Used

* **MySQL Workbench** – For database design, ER diagram creation, and query execution
* **SQL** – For database definition and analysis
* **Workbench Forward Engineering** – To create the physical database

---

## 📊 Example Queries

-- -- Q8. Show all books under the category “Children Books”

SELECT 
	C.CategoryName,
	C.Description,
	B.Title,
	B.Publisher,
	B.PublicationDate,
	B.Price,
	B.Quantity
FROM 
	categories C
JOIN 
	book_inventory AS B ON B.BookID=C.CategoryID
WHERE 
	CategoryName="Children's Books";


-- -- Q12. Find top 3 bestselling books based on quantity sold.

SELECT 
	B.Title, 
    SUM(T.Quantity) AS Total_Quantity_Sold
FROM
	book_inventory AS B
JOIN transactions AS T ON T.BookID=B.BookID
GROUP BY 
	B.Title
ORDER BY 
	Total_Quantity_Sold DESC
 LIMIT 3;

---

## 📈 Potential Insights

* Best-selling books and genres
* High-value customers
* Monthly sales trends
* Inventory stock monitoring

---

## 📂 How to Use This Project

1. Clone this repository
2. Open `Bookstore.sql` in **MySQL Workbench**
3. Execute the script to create and populate the database
4. View the ER Diagram under the "Model" tab
5. Run the sample queries or create new ones for analysis

