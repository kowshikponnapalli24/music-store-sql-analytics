CREATE DATABASE music_store;
USE music_store;

-- 1. Tables
CREATE TABLE employee (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    title VARCHAR(100),
    levels INT
);

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    country VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE artist (
    artist_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE album (
    album_id INT PRIMARY KEY,
    title VARCHAR(100),
    artist_id INT,
    FOREIGN KEY (artist_id) REFERENCES artist(artist_id)
);

CREATE TABLE genre (
    genre_id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE track (
    track_id INT PRIMARY KEY,
    name VARCHAR(100),
    album_id INT,
    genre_id INT,
    milliseconds INT,
    unit_price DECIMAL(5,2),
    FOREIGN KEY (album_id) REFERENCES album(album_id),
    FOREIGN KEY (genre_id) REFERENCES genre(genre_id)
);

CREATE TABLE invoice (
    invoice_id INT PRIMARY KEY,
    customer_id INT,
    invoice_date DATE,
    billing_city VARCHAR(50),
    billing_country VARCHAR(50),
    total DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE invoice_line (
    invoice_line_id INT PRIMARY KEY,
    invoice_id INT,
    track_id INT,
    unit_price DECIMAL(5,2),
    quantity INT,
    FOREIGN KEY (invoice_id) REFERENCES invoice(invoice_id),
    FOREIGN KEY (track_id) REFERENCES track(track_id)
);

-- 2. Insert Data
INSERT INTO employee VALUES
(1, 'John', 'Smith', 'General Manager', 5),
(2, 'Mary', 'Johnson', 'Sales Manager', 4),
(3, 'David', 'Brown', 'Sales Executive', 3);

INSERT INTO customer VALUES
(1, 'Rahul', 'Sharma', 'rahul@gmail.com', 'India', 'Hyderabad'),
(2, 'Priya', 'Reddy', 'priya@gmail.com', 'India', 'Bangalore'),
(3, 'Alex', 'Morgan', 'alex@gmail.com', 'USA', 'New York'),
(4, 'Emma', 'Watson', 'emma@gmail.com', 'UK', 'London'),
(5, 'Liam', 'Scott', 'liam@gmail.com', 'Canada', 'Toronto');

INSERT INTO artist VALUES
(1, 'Rock Legends'),
(2, 'Pop Stars'),
(3, 'Jazz Masters'),
(4, 'Metal Kings');

INSERT INTO album VALUES
(1, 'Rock Forever', 1),
(2, 'Pop Hits', 2),
(3, 'Smooth Jazz', 3),
(4, 'Heavy Metal', 4);

INSERT INTO genre VALUES
(1, 'Rock'),
(2, 'Pop'),
(3, 'Jazz'),
(4, 'Metal');

INSERT INTO track VALUES
(1, 'Rock Song A', 1, 1, 300000, 0.99),
(2, 'Rock Song B', 1, 1, 280000, 0.99),
(3, 'Pop Song A', 2, 2, 240000, 0.99),
(4, 'Jazz Song A', 3, 3, 350000, 1.29),
(5, 'Metal Song A', 4, 4, 400000, 1.49),
(6, 'Rock Song C', 1, 1, 320000, 0.99);

INSERT INTO invoice VALUES
(1, 1, '2024-01-10', 'Hyderabad', 'India', 3.96),
(2, 2, '2024-01-15', 'Bangalore', 'India', 5.45),
(3, 3, '2024-02-01', 'New York', 'USA', 2.97),
(4, 4, '2024-02-05', 'London', 'UK', 4.47),
(5, 5, '2024-03-01', 'Toronto', 'Canada', 6.44),
(6, 1, '2024-03-10', 'Hyderabad', 'India', 7.43);

INSERT INTO invoice_line VALUES
(1, 1, 1, 0.99, 2),
(2, 1, 3, 0.99, 2),
(3, 2, 4, 1.29, 3),
(4, 2, 5, 1.49, 1),
(5, 3, 1, 0.99, 3),
(6, 4, 5, 1.49, 3),
(7, 5, 4, 1.29, 5),
(8, 6, 1, 0.99, 4),
(9, 6, 6, 0.99, 3);