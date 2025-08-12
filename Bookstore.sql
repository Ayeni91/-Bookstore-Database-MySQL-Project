
			#QUESTION 1
-- Q1. Create the `bookstore` schema.
-- Q2. Create all six tables with appropriate data types and constraints.
-- Q3. Include all necessary PRIMARY KEY and FOREIGN KEY relationships.
-- Q4. Add UNIQUE and NOT NULL where needed.*/


CREATE DATABASE bookstore_db;

-- Book Inventory Table
CREATE TABLE Book_Inventory (
  BookID INT AUTO_INCREMENT,
  AuthorID INT NOT NULL,
  CategoryID INT NOT NULL,
  Title VARCHAR(505) NOT NULL,
  ISBN VARCHAR(20) UNIQUE NOT NULL,
  Publisher VARCHAR(100) NOT NULL,
  PublicationDate DATE NOT NULL,
  Price DECIMAL(10, 2) NOT NULL,
  Quantity INT NOT NULL DEFAULT 0,
  PRIMARY KEY (BookID),
  FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID),
  FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
  
);

 SELECT  *
  FROM book_inventory;

-- Authors Table
CREATE TABLE Authors (
  AuthorID INT AUTO_INCREMENT,
  BookID INT NOT NULL,
  FirstName VARCHAR(50) NOT NULL,
  LastName VARCHAR(50) NOT NULL,
  Bio TEXT,
  PRIMARY KEY (AuthorID),
  FOREIGN KEY (BookID) REFERENCES Book_Inventory(BookID)
);

SELECT *
FROM Authors ;

-- Categories Table
CREATE TABLE Categories (
  CategoryID INT AUTO_INCREMENT,
  BookID INT,
  SalesID INT,
  CategoryName VARCHAR(100) NOT NULL,
  Description TEXT,
  PRIMARY KEY (CategoryID),
  FOREIGN KEY (BookID) REFERENCES Book_Inventory(BookID),
  FOREIGN KEY (SaleID) REFERENCES Sales(SaleID)
);

SELECT *
FROM categories;



-- Customer Information Table
CREATE TABLE Customers (
  CustomerID INT AUTO_INCREMENT,
  FirstName VARCHAR(50) NOT NULL,
  LastName VARCHAR(50) NOT NULL,
  Email VARCHAR(100) UNIQUE NOT NULL,
  Phone VARCHAR(20),
  Address VARCHAR(255),
  PRIMARY KEY (CustomerID)
);

SELECT *
FROM Customers ;



-- Sales Table
CREATE TABLE Sales (
  SaleID INT AUTO_INCREMENT,
  CustomerID INT NOT NULL,
  SaleDate DATE NOT NULL,
  Total DECIMAL(10, 2) NOT NULL,
  PRIMARY KEY (SaleID),
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

SELECT *
FROM sales;



-- Transactions Table
CREATE TABLE Transactions (
  TransactionID INT AUTO_INCREMENT,
  SaleID INT NOT NULL,
  BookID INT NOT NULL,
  Quantity INT NOT NULL, 
  Price DECIMAL(10, 2) NOT NULL,
  PRIMARY KEY (TransactionID),
  FOREIGN KEY (SaleID) REFERENCES Sales(SaleID),
  FOREIGN KEY (BookID) REFERENCES book_inventory(BookID)
);

SELECT *
FROM Transactions ;


# Book Categories Table (Many-to-Many Relationship)

CREATE TABLE BookCategories (
  BookID INT NOT NULL,
  CategoryID INT NOT NULL,
  PRIMARY KEY (BookID, CategoryID),
  FOREIGN KEY (BookID) REFERENCES book_inventory(BookID),
  FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

SELECT *
FROM BookCategories;



# Book Authors Table (Many-to-Many Relationship)

CREATE TABLE BookAuthors (
  BookID INT NOT NULL,
  AuthorID INT NOT NULL,
  PRIMARY KEY (BookID, AuthorID),
  FOREIGN KEY (BookID) REFERENCES book_inventory(BookID),
  FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

SELECT *
FROM BookAuthors ;


					#QUESTION 2
-- Q5. Insert at least 40 authors, 10 categories, 40 books, 40 customers.
-- Q6. Insert 40 OR MORE sales and corresponding sale items.

-- Inserting Books
INSERT INTO Book_Inventory (BookID, Title, ISBN, Publisher, PublicationDate, Price, Quantity) 
VALUES
(1, 'To Kill a Mockingbird', '9780061120084', 'HarperCollins', '1960-07-11', 15.99, 10),
(2, 'The Lord of the Rings', '9780261102385', 'Allen & Unwin', '1954-07-29', 24.99, 5),
(3, 'The Hunger Games', '9780439023511', 'Scholastic Press', '2008-09-14', 12.99, 15),
(4, 'Pride and Prejudice', '9781853260509', 'Penguin Books', '1813-01-28', 10.99, 8),
(5, 'The Great Gatsby', '9780743273565', 'Scribner', '1925-04-10', 14.99, 12),
(6, 'The Catcher in the Rye', '9780316769174', 'Little, Brown and Company', '1951-07-16', 11.99, 9),
(7, 'The Lion, the Witch and the Wardrobe', '9780064471190', 'HarperCollins', '1950-11-16', 13.99, 11),
(8, 'The Picture of Dorian Gray', '9780486280620', 'Dover Publications', '1890-06-20', 9.99, 7),
(9, 'Wuthering Heights', '9781853260510', 'Penguin Books', '1847-06-01', 10.99, 6),
(10, 'The Adventures of Huckleberry Finn', '9780486280621', 'Dover Publications', '1884-12-10', 12.99, 8),
(11, 'The Count of Monte Cristo', '9781853264026', 'Penguin Books', '1844-08-28', 16.99, 10),
(12, 'The Scarlet Letter', '9780486280480', 'Dover Publications', '1850-03-16', 11.99, 9),
(13, 'The Grapes of Wrath', '9780143039439', 'Penguin Books', '1939-04-14', 14.99, 12),
(14, 'Moby-Dick', '9780486280619', 'Dover Publications', '1851-10-18', 15.99, 11),
(15, 'The War of the Worlds', '9780486295941', 'Dover Publications', '1898-01-01', 10.99, 8),
(16, 'The Time Machine', '9780486425639', 'Dover Publications', '1895-01-01', 9.99, 7),
(17, 'Pride', '9780061120091', 'HarperCollins', '2017-08-01', 14.99, 10),
(18, 'The Girl with the Dragon Tattoo', '9780307454545', 'Knopf', '2008-01-01', 16.99, 12),
(19, 'The Da Vinci Code', '9780385504201', 'Doubleday', '2003-04-01', 15.99, 11),
(20, 'The Hitchhiker''s Guide to the Galaxy', '9781400052920', 'Del Rey Books', '1979-10-12', 13.99, 9),
(21, 'The Handmaid''s Tale', '9780385490818', 'McClelland & Stewart', '1985-01-01', 14.99, 10),
(22, 'The Bell Jar', '9780062670422', 'Harper & Row', '1963-01-01', 12.99, 8),
(23, 'The Awakening', '9780486295958', 'Dover Publications', '1899-04-22', 10.99, 7),
(24, 'The Age of Innocence', '9780684829357', 'Scribner', '1920-01-01', 14.99, 12),
(25, 'The Secret Garden', '9780140368084', 'Penguin Books', '1911-01-01', 11.99, 9),
(26, 'The Adventures of Tom Sawyer', '9780486400775', 'Dover Publications', '1991-12-09', 13.45, 14),
(27, 'The Lord of the Flies', '9780140379233', 'Penguin Books', '1954-09-17', 12.99, 8),
(28, 'The Giver', '9780544336267', 'Houghton Mifflin Harcourt', '1993-01-01', 11.99, 10),
(29, 'The Maze Runner', '9780385737958', 'Delacorte Press', '2009-10-13', 13.99, 12),
(30, 'Divergent', '9780062024027', 'HarperCollins', '2011-05-03', 14.99, 11),
(31, 'The Fault in Our Stars', '9780525954890', 'Penguin Books', '2012-08-10', 15.99, 9),
(32, 'The Perks of Being a Wallflower', '9780670035103', 'Farrar, Straus and Giroux', '1999-02-01', 12.99, 8),
(33, 'The Book Thief', '9780375842207', 'Alfred A. Knopf', '2005-01-01', 14.99, 10),
(34, 'The Mortal Instruments: City of Bones', '9781416987101', 'Simon & Schuster', '2007-03-27', 13.99, 12),
(35, 'The Selection', '9780062059899', 'HarperTeen', '2012-04-24', 12.99, 9),
(36, 'The Darkest Minds', '9780061726858', 'Disney-Hyperion', '2012-12-18', 14.99, 11),
(37, 'The Red Queen', '9780545552999', 'Scholastic Press', '2015-01-06', 13.99, 10),
(38, 'The 5th Wave', '9780545509262', 'Penguin Books', '2013-05-07', 12.99, 8),
(39, 'The Forest of Hands and Teeth', '9780142414514', 'Penguin Books', '2009-01-06', 11.99, 7),
(40, 'The Illuminae Files: Illuminae', '9780375972534', 'Alfred A. Knopf', '2015-11-17', 16.99, 12);


SELECT *
FROM Book_inventory ;


-- Inserting Authors
INSERT INTO Authors (AuthorID, BookID, FirstName, LastName, Bio) 
VALUES
(1, 1, 'John', 'Grisham', 'American author of legal thrillers'),
(2, 2, 'J.K.', 'Rowling', 'British author of the Harry Potter series'),
(3, 3, 'Stephen', 'King', 'American author of horror and suspense novels'),
(4, 4, 'Jane', 'Austen', 'English novelist known for her works of romantic fiction'),
(5, 5, 'J.R.R.', 'Tolkien', 'English author of fantasy novels'),
(6, 6, 'George', 'Orwell', 'English novelist, essayist, and journalist'),
(7, 7, 'F. Scott', 'Fitzgerald', 'American author of novels and short stories'),
(8, 8, 'Harper', 'Lee', 'American author of To Kill a Mockingbird'),
(9, 9, 'Charles', 'Dickens', 'English author of classic novels'),
(10, 10, 'Jules', 'Verne', 'French author of science fiction novels'),
(11, 11, 'Mark', 'Twain', 'American author and humorist'),
(12, 12, 'Edgar Allan', 'Poe', 'American writer, editor, and literary critic'),
(13, 13, 'Herman', 'Melville', 'American novelist, short story writer, and poet'),
(14, 14, 'Leo', 'Tolstoy', 'Russian author of novels and short stories'),
(15, 15, 'Fyodor', 'Dostoevsky', 'Russian author of novels and short stories'),
(16, 16, 'Virginia', 'Woolf', 'English author and feminist'),
(17, 17, 'James', 'Joyce', 'Irish novelist and poet'),
(18, 18, 'Ernest', 'Hemingway', 'American novelist, short story writer, and journalist'),
(19, 19, 'William', 'Faulkner', 'American novelist and screenwriter'),
(20, 20, 'Toni', 'Morrison', 'American novelist, essayist, and professor'),
(21, 21, 'Gabriel', 'Garcia Marquez', 'Colombian novelist, short story writer, and journalist'),
(22, 22, 'Isabel', 'Allende', 'Chilean author of novels and memoirs'),
(23, 23, 'Dan', 'Brown', 'American author of thriller novels'),
(24, 24, 'Nicholas', 'Sparks', 'American author of romance novels'),
(25, 25, 'John', 'Green', 'American author of young adult novels'),
(26, 26, 'Veronica', 'Roth', 'American author of young adult dystopian novels'),
(27, 27, 'Suzanne', 'Collins', 'American author of young adult dystopian novels'),
(28, 28, 'Rick', 'Riordan', 'American author of fantasy novels'),
(29, 29, 'Jodi', 'Picoult', 'American author of novels and short stories'),
(30, 30, 'Nicholas', 'Carr', 'American author of non-fiction books'),
(31, 31, 'Malcolm', 'Gladwell', 'Canadian author of non-fiction books'),
(32, 32, 'Steven', 'Levitan', 'American author and television producer'),
(33, 33, 'David', 'Sedaris', 'American author and humorist'),
(34, 34, 'Aldous', 'Huxley', 'English novelist and philosopher'),
(35, 35, 'George', 'Eliot', 'English novelist'),
(36, 36, 'Charlotte', 'Bronte', 'English novelist and poet'),
(37, 37, 'Emily', 'Bronte', 'English novelist and poet'),
(38, 38, 'Harriet', 'Beecher Stowe', 'American author and abolitionist'),
(39, 39, 'Louisa May', 'Alcott', 'American novelist'),
(40, 40, 'Mary', 'Shelley', 'English novelist');

SELECT *
FROM Authors ;


-- Inserting Categories
INSERT INTO Categories (CategoryID, BookID, SalesID, CategoryName, Description) 
VALUES
(1, 11, 4, 'Fiction', 'Novels and short stories'),
(2, 22, 3, 'Non-Fiction', 'Biographies, memoirs, and essays'),
(3, 14, 5, 'Science Fiction', 'Books that explore the impact of science and technology'),
(4, 2, 4, 'Fantasy', 'Books that feature magical or supernatural elements'),
(5, 8, 31, 'Romance', 'Books that focus on the emotional journey of the characters'),
(6, 6, 7, 'Mystery', 'Books that involve solving a puzzle or crime'),
(7, 7, 13, 'Thriller', 'Books that are suspenseful and exciting'),
(8, 6, 8, 'Horror', 'Books that are intended to scare or unsettle the reader'),
(9, 31, 9, 'Historical Fiction', 'Books that are set in a specific historical time period'),
(10, 1, 2, 'Young Adult', 'Books written for readers in their teens');

SELECT *
FROM Categories ;




INSERT INTO Categories (CategoryID, SalesID, CategoryName, Description)
VALUES
  (11, 1, 'Biography', 'Books about famous people''s lives'),
  (12, 2, 'Self-Help', 'Books that provide guidance on personal development'),
  (13, 3, 'Travel', 'Books about traveling and exploring new places'),
  (14, 4, 'Cooking', 'Books containing recipes and cooking techniques'),
  (15, 5, 'Sports', 'Books about various sports and fitness activities'),
  (16, 6, 'History', 'Books about historical events and periods'),
  (17, 7, 'Science', 'Books about scientific discoveries and principles'),
  (18, 8, 'Technology', 'Books about emerging technologies and innovations'),
  (19, 9, 'Art', 'Books about art, design, and creativity'),
  (20, 10, 'Music', 'Books about music, musicians, and music history'),
  (21, 11, 'Fiction', 'Books of fictional stories and novels'),
  (22, 12, 'Non-Fiction', 'Books of factual information and stories'),
  (23, 13, 'Romance', 'Books about romantic relationships and love stories'),
  (24, 14, 'Mystery', 'Books about solving mysteries and crimes'),
  (25, 15, 'Thriller', 'Books that are suspenseful and thrilling'),
  (26, 16, 'Horror', 'Books that are scary and frightening'),
  (27, 17, 'Science Fiction', 'Books about science fiction and futuristic worlds'),
  (28, 18, 'Fantasy', 'Books about magical and imaginary worlds'),
  (29, 19, 'Children''s Books', 'Books for children and young readers'),
  (30, 20, 'Young Adult', 'Books for young adult readers'),
  (31, 1, 'Business', 'Books about business, entrepreneurship, and management'),
  (32, 2, 'Economics', 'Books about economics, finance, and trade'),
  (33, 3, 'Philosophy', 'Books about philosophical ideas and concepts'),
  (34, 4, 'Psychology', 'Books about psychology, behavior, and mental health'),
  (35, 5, 'Sociology', 'Books about sociology, culture, and society'),
  (36, 6, 'Health and Wellness', 'Books about health, fitness, and wellness'),
  (37, 7, 'Education', 'Books about education, learning, and teaching'),
  (38, 8, 'Environment', 'Books about environmental issues and sustainability'),
  (39, 9, 'Politics', 'Books about politics, government, and current events'),
  (40, 10, 'Spirituality', 'Books about spirituality, faith, and personal growth');



-- Inserting Customers 

INSERT INTO Customers (CustomerID, FirstName, LastName, Email, Phone, Address) 
VALUES
(1, 'Emily', 'Chen', 'emily.chen@example.com', '123-456-7890', '123 Main St'),
(2, 'Liam', 'Brown', 'liam.brown@example.com', '987-654-3210', '456 Elm St'),
(3, 'Ava', 'Davis', 'ava.davis@example.com', '555-123-4567', '789 Oak St'),
(4, 'Noah', 'Miller', 'noah.miller@example.com', '901-234-5678', '321 Maple St'),
(5, 'Sophia', 'Wilson', 'sophia.wilson@example.com', '111-222-3333', '901 Broadway'),
(6, 'Mason', 'Moore', 'mason.moore@example.com', '444-555-6666', '234 Pine St'),
(7, 'Olivia', 'Taylor', 'olivia.taylor@example.com', '777-888-9999', '567 Cedar St'),
(8, 'Ethan', 'Anderson', 'ethan.anderson@example.com', '333-444-5555', '890 Walnut St'),
(9, 'Isabella', 'Thomas', 'isabella.thomas@example.com', '666-777-8888', '345 Spruce St'),
(10, 'Logan', 'Jackson', 'logan.jackson@example.com', '999-000-1111', '678 Fir St'),
(11, 'Charlotte', 'White', 'charlotte.white@example.com', '222-333-4444', '901 Beech St'),
(12, 'William', 'Harris', 'william.harris@example.com', '555-666-7777', '234 Ash St'),
(13, 'Amelia', 'Martin', 'amelia.martin@example.com', '888-999-0000', '567 Cypress St'),
(14, 'Benjamin', 'Thompson', 'benjamin.thompson@example.com', '111-222-3333', '890 Magnolia St'),
(15, 'Harper', 'Garcia', 'harper.garcia@example.com', '444-555-6666', '345 Sycamore St'),
(16, 'Caleb', 'Martinez', 'caleb.martinez@example.com', '777-888-9999', '678 Redwood St'),
(17, 'Evelyn', 'Robinson', 'evelyn.robinson@example.com', '333-444-5555', '901 Poplar St'),
(18, 'Jaxon', 'Lee', 'jaxon.lee@example.com', '666-777-8888', '234 Willow St'),
(19, 'Abigail', 'Hall', 'abigail.hall@example.com', '999-000-1111', '567 Oakwood St'),
(20, 'Elijah', 'Allen', 'elijah.allen@example.com', '222-333-4444', '890 Maplewood St'),
(21, 'Lily', 'Scott', 'lily.scott@example.com', '555-666-7777', '901 Park Ave'),
(22, 'James', 'Young', 'james.young@example.com', '888-999-0000', '234 Main St'),
(23, 'Madison', 'King', 'madison.king@example.com', '111-222-3333', '567 Broadway'),
(24, 'Alexander', 'Wright', 'alexander.wright@example.com', '444-555-6666', '890 Elm St'),
(25, 'Victoria', 'Scott', 'victoria.scott@example.com', '777-888-9999', '234 Oak St'),
(26, 'Gabriel', 'Mitchell', 'gabriel.mitchell@example.com', '333-444-5555', '901 Maple St'),
(27, 'Jessica', 'Carter', 'jessica.carter@example.com', '666-777-8888', '567 Pine St'),
(28, 'Michael', 'Phillips', 'michael.phillips@example.com', '999-000-1111', '890 Cedar St'),
(29, 'Samantha', 'Evans', 'samantha.evans@example.com', '222-333-4444', '234 Walnut St'),
(30, 'Daniel', 'Turner', 'daniel.turner@example.com', '555-666-7777', '901 Spruce St'),
(31, 'Avery', 'Parker', 'avery.parker@example.com', '888-999-0000', '567 Fir St'),
(32, 'Sydney', 'Watson','Sydney.watson@rxample.com', '777-123-0000', '123 Mark St'),
(33, 'Julian', 'Brooks', 'julian.brooks@example.com', '111-222-3333', '901 Beech St'),
(34, 'Aubrey', 'Russell', 'aubrey.russell@example.com', '444-555-6666', '234 Ash St'),
(35, 'Cameron', 'Foster', 'cameron.foster@example.com', '777-888-9999', '567 Cypress St'),
(36, 'Riley', 'Sanchez', 'riley.sanchez@example.com', '333-444-5555', '890 Magnolia St'),
(37, 'Zoey', 'Jenkins', 'zoey.jenkins@example.com', '666-777-8888', '234 Sycamore St'),
(38, 'Parker', 'Reed', 'parker.reed@example.com', '999-000-1111', '901 Redwood St'),
(39, 'Savannah', 'Cook', 'savannah.cook@example.com', '222-333-4444', '567 Poplar St'),
(40, 'Cooper', 'Baker', 'cooper.baker@example.com', '555-666-7777', '890 Willow St');

SELECT *
FROM customers ;


#Inserting  Slaes 

INSERT INTO Sales (SaleID, CustomerID, SaleDate, Total)
VALUES 
(1, 1, '2022-01-01', 19.99),
(2, 2, '2022-01-05', 29.98),
(3, 3, '2022-01-10', 9.99),
(4, 1, '2022-01-15', 39.96),
(5, 4, '2022-01-20', 14.99),
(6, 5, '2022-01-25', 24.98),
(7, 2, '2022-02-01', 19.99),
(8, 6, '2022-02-05', 29.98),
(9, 3, '2022-02-10', 9.99),
(10, 1, '2022-02-15', 39.96),
(11, 7, '2022-02-20', 14.99),
(12, 8, '2022-02-25', 24.98),
(13, 4, '2022-03-01', 19.99),
(14, 9, '2022-03-05', 29.98),
(15, 5, '2022-03-10', 9.99),
(16, 2, '2022-03-15', 39.96),
(17, 10, '2022-03-20', 14.99),
(18, 1, '2022-03-25', 24.98),
(19, 11, '2022-04-01', 19.99),
(20, 12, '2022-04-05', 29.98),
(21, 6, '2022-04-10', 9.99),
(22, 3, '2022-04-15', 39.96),
(23, 13, '2022-04-20', 14.99),
(24, 4, '2022-04-25', 24.98),
(25, 14, '2022-05-01', 19.99),
(26, 15, '2022-05-05', 29.98),
(27, 7, '2022-05-10', 9.99),
(28, 5, '2022-05-15', 39.96),
(29, 16, '2022-05-20', 14.99),
(30, 8, '2022-05-25', 24.98),
(31, 17, '2022-06-01', 19.99),
(32, 18, '2022-06-05', 29.98),
(33, 9, '2022-06-10', 9.99),
(34, 6, '2022-06-15', 39.96),
(35, 19, '2022-06-20', 14.99),
(36, 10, '2022-06-25', 24.98),
(37, 20, '2022-07-01', 19.99),
(38, 11, '2022-07-05', 29.98),
(39, 12, '2022-07-10', 9.99),
(40, 13, '2022-07-15', 39.96);

Select *
FROM sALES ;

#Inserting Transaction

INSERT INTO Transactions (TransactionID, SaleID, BookID, Quantity, Price)
VALUES
  (1, 1, 1, 2, 10.99),
  (2, 1, 2, 1, 5.99),
  (3, 2, 3, 3, 7.99),
  (4, 2, 1, 8, 10.99),
  (5, 3, 4, 2, 12.99),
  (6, 3, 5, 9, 8.99),
  (7, 4, 2, 2, 5.99),
  (8, 4, 6, 1, 15.99),
  (9, 5, 1, 10, 10.99),
  (10, 5, 7, 16, 9.99),
  (11, 6, 3, 9, 7.99),
  (12, 6, 8, 4, 11.99),
  (13, 7, 4, 7, 12.99),
  (14, 7, 9, 4, 14.99),
  (15, 8, 5, 1, 8.99),
  (16, 8, 10, 17, 16.99),
  (17, 9, 2, 11, 5.99),
  (18, 9, 11, 5, 13.99),
  (19, 10, 6, 5, 15.99),
  (20, 10, 12, 2, 18.99),
  (21, 11, 1, 3, 10.99),
  (22, 11, 13, 1, 19.99),
  (23, 12, 7, 2, 9.99),
  (24, 12, 14, 1, 20.99),
  (25, 13, 3, 6, 7.99),
  (26, 13, 15, 4, 21.99),
  (27, 14, 4, 9, 12.99),
  (28, 14, 16, 1, 22.99),
  (29, 15, 5, 4, 8.99),
  (30, 15, 17, 2, 23.99),
  (31, 16, 2, 5, 5.99),
  (32, 16, 18, 3, 24.99),
  (33, 17, 6, 2, 15.99),
  (34, 17, 19, 1, 25.99),
  (35, 18, 1, 1, 10.99),
  (36, 18, 20, 2, 26.99),
  (37, 19, 8, 8, 11.99),
  (38, 19, 21, 8, 27.99),
  (39, 20, 9, 5, 14.99),
  (40, 20, 22, 10, 28.99)
  ;

  SELECT *
  FROM transactions ;
  
  
# Inserting BookAuthors

INSERT INTO bookauthors (BookID, AuthorID)
VALUES
  (1, 1),
  (1, 2),
  (2, 3),
  (3, 1),
  (4, 4),
  (5, 2),
  (6, 5),
  (7, 1),
  (8, 3),
  (9, 6),
  (10, 2),
  (11, 7),
  (12, 1),
  (13, 8),
  (14, 4),
  (15, 5),
  (16, 9),
  (17, 2),
  (18, 10),
  (19, 1),
  (20, 6),
  (21, 11),
  (22, 12),
  (23, 13),
  (24, 14),
  (25, 15),
  (26, 2),
  (27, 16),
  (28, 17),
  (29, 18),
  (30, 19),
  (31, 20),
  (32, 1),
  (33, 21),
  (34, 22),
  (35, 1),
  (36, 23),
  (37, 24),
  (38, 25),
  (39, 26),
  (40, 1);


#Inserting BookCategories 

INSERT INTO bookcategories (BookID, CategoryID)
VALUES
  (1, 1),
  (1, 2),
  (2, 3),
  (3, 1),
  (4, 4),
  (5, 2),
  (6, 5),
  (7, 1),
  (8, 3),
  (9, 6),
  (10, 2);
  
  INSERT INTO bookcategories (BookID, CategoryID)
VALUES
   (11, 7),
  (12, 1),
  (13, 8),
  (14, 4),
  (15, 5),
  (16, 9),
  (17, 2),
  (18, 10),
  (19, 1),
  (20, 6),
  (21, 11),
  (22, 12),
  (23, 13),
  (24, 14),
  (25, 15),
  (26, 16),
  (27, 17),
  (28, 18),
  (29, 19),
  (30, 20),
  (31, 1),
  (32, 2),
  (33, 3),
  (34, 4),
  (35, 5),
  (36, 6),
  (37, 7),
  (38, 8),
  (39, 9),
  (40, 10)
;

  
  SELECT *
  FROM bookcategories
  ;


---


-- Q7. List all books with title, author, category, price, and stock quantity.

SELECT
	CONCAT(A.FirstName, " ", A.LastName) AS Authors,
	B.Title,
	C.CategoryName,
	B.Price,
	B.Quantity AS Stock_Quantity
FROM
	book_inventory as B 
JOIN 
	BookAuthors AS BA ON BA.BookID = B.BookID
JOIN
	Authors AS A  ON A.AuthorID=BA.AuthorID
JOIN
	BookCategories BC ON B.BookID = BC.BookID 
JOIN
	categories AS C ON C.CategoryID=BC.CategoryID
;



-- Q8. Show all books under the category “Children Books”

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

  SELECT *
  FROM categories;
  
  
  
-- 9 Display all sales including date, customer name, and total amount.

SELECT 
	S.SaleID,
    C.CustomerID,
	CONCAT(C.FirstName, " ", C.LastName ) AS CustomerName,
	S.SaleDate,
	S.Total
FROM 
	sales  AS S
Join 
	customers C ON C.CustomerID=S.CustomerID
    ;
    
    
    -- Q10. Show all items sold in a particular sale.
    
    SELECT 
		BI.BookID,
		BI.Title,
		T. Quantity,
		T.Price,
		(T.Quantity * T.Price) AS TotalSales
    FROM
		transactions  AS T 
	JOIN 
		Book_inventory AS BI ON BI.BookId=T.BookID
    ;
    

    
    -- Q11. Calculate total sales made on a specific day.
    
SELECT 
	S.SaleID,
    S.SaleDate,
    T. Quantity,
	T.Price,
	(T.Quantity * T.Price) AS TotalSales
FROM
	sales S
JOIN 
	transactions T ON T.TransactionID=S.SaleID
;



-- Q12. Find top 3 bestselling books based on quantity sold.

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
 
 
 
 -- Q13. List all customers who have made more than one purchase.
 SELECT 
	 C.CustomerID,
	 CONCAT(C.FirstName, " ", C.lastName) AS FullName,
	 C.Email,
	 C.Phone,
	 C.Address,
	 COUNT(S.SaleID) AS Number_Of_Purchase
 FROM
	customers C
JOIN 
	sales AS S on S.CustomerID=C.CustomerID
GROUP BY 
	C.CustomerID,
	CONCAT(C.FirstName, " ", C.lastName),
	C.Email,
	C.Phone,
	C.Address
HAVING
	Number_Of_Purchase>1
;


-- Q14. Show stock levels for all books (useful for restocking).

SELECT 
	BookID,
    Title,
    Quantity
FROM
	book_inventory
WHERE 
	Quantity <=10
ORDER BY Quantity ASC
;


-- Q15. Show books written by a particular author

SELECT
	B.Title,
    CONCAT(A.FirstName, " ", A.LastName) AS Authors
FROM
	book_inventory as B 
JOIN 
	BookAuthors AS BA ON BA.BookID = B.BookID
JOIN
	Authors AS A  ON A.AuthorID=BA.AuthorID
JOIN
	BookCategories BC ON B.BookID = BC.BookID 
JOIN
	categories AS C ON C.CategoryID=BC.CategoryID
;


SELECT 
	COUNT(B.Title) Title,
    A.FirstName  AS Authors
FROM 
	book_inventory AS B
JOIN 
	bookauthors AS BA ON B.BookID=BA.BookID
JOIN
	authors AS A ON A.AuthorID=BA.AuthorID
GROUP BY
	Authors,
    B.Title
HAVING
	A.FirstName = "Authors"