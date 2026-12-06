-- STEP 1: Create the database if it does not already exist.
CREATE DATABASE IF NOT EXISTS library_db;

-- STEP 2: Select library_db as the active database.
USE library_db;

-- STEP 3: Create the BOOK table.
CREATE TABLE book
(
    -- Unique identifier for each book; generated automatically.
    book_id INT PRIMARY KEY AUTO_INCREMENT,

    -- Every book must have a title.
    title VARCHAR(100) NOT NULL,

    -- ISBN values cannot be duplicated.
    isbn VARCHAR(20) UNIQUE,

    -- Book price must be greater than zero.
    price DECIMAL(10,2) CHECK (price > 0),

    -- Publication year must be 1900 or later.
    publication_year INT CHECK (publication_year >= 1900)
);

-- STEP 4: Create the MEMBER table.
CREATE TABLE member
(
    -- Unique identifier for each member; generated automatically.
    member_id INT PRIMARY KEY AUTO_INCREMENT,

    -- Every member must have a name.
    member_name VARCHAR(100) NOT NULL,

    -- Email addresses cannot be duplicated.
    email VARCHAR(100) UNIQUE,

    -- If no membership type is supplied, MySQL uses 'Regular'.
    membership_type VARCHAR(30) DEFAULT 'Regular',

    -- Member age must be 18 or above.
    age INT CHECK (age >= 18)
);

-- STEP 5: List all tables in the currently selected database.
SHOW TABLES;

-- STEP 6: Display the columns, data types, and key/null details of BOOK.
DESCRIBE book;

-- STEP 7: Display the columns, data types, and key/null details of MEMBER.
DESCRIBE member;
