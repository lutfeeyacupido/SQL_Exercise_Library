CREATE SCHEMA `library_db` ;

CREATE DATABASE library_db ;

CREATE TABLE `library_db`.`books` (
  `book_id` INT NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(45) NOT NULL,
  `published_year` VARCHAR(45) NOT NULL,
  `author_id` VARCHAR(45) NOT NULL,
  `genre` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`book_id`));
  
ALTER TABLE `library_db`.`books` 
CHANGE COLUMN `genre` `genre` VARCHAR(45) NOT NULL AFTER `published_year`;
ALTER TABLE `library_db`.`books` 
CHANGE COLUMN `genre` `genre` VARCHAR(45) NOT NULL AFTER `title`;

INSERT INTO `library_db`.`books` (`book_id`, `title`, `genre`, `published_year`, `author_id`) VALUES ('1', 'The Journey of Knowledge', 'Non-Fiction', '2018', '101');
INSERT INTO `library_db`.`books` (`book_id`, `title`, `genre`, `published_year`, `author_id`) VALUES ('2', 'Adventures in Coding', 'Technology', '2021', '102');
INSERT INTO `library_db`.`books` (`book_id`, `title`, `genre`, `published_year`, `author_id`) VALUES ('3', 'The Art of Storytelling', 'Fiction', '2015', '103');
INSERT INTO `library_db`.`books` (`book_id`, `title`, `genre`, `published_year`, `author_id`) VALUES ('4', 'Learning SQLfor Beginners', 'Technology', '2020', '102');
INSERT INTO `library_db`.`books` (`book_id`, `title`, `genre`, `published_year`, `author_id`) VALUES ('5', 'Hidden Gems of South Africa Tales', 'Fiction', '2017', '104');

INSERT INTO `library_db`.`authors` (`author_id`, `name`, `country`) VALUES ('101', 'Thandiwe Mkhize', 'South Africa');
INSERT INTO `library_db`.`authors` (`author_id`, `name`, `country`) VALUES ('102', 'Johan van der Merwe', 'Netherlands');
INSERT INTO `library_db`.`authors` (`author_id`, `name`, `country`) VALUES ('103', 'Sipho Dlamini', 'South Africa');
INSERT INTO `library_db`.`authors` (`author_id`, `name`, `country`) VALUES ('104', 'Zanele Molefe', 'Zimbabwe');

SELECT * FROM books ORDER BY published_year DESC;
SELECT * FROM authors ORDER BY name ASC;
SELECT * FROM books LIMIT 3;
SELECT * FROM books LIMIT 2 OFFSET 3;
SELECT * FROM books WHERE title LIKE '%Coding%';
SELECT * FROM authors WHERE name LIKE 'S%';

SELECT 
  books.titles,
  authors.name AS author_name,
  authors.country
FROM books INNER JOIN authors
	ON books.author_id = authors.author_id;
    
SELECT 
	authors.name AS author_name,
    COUNT(books.book_id) AS total_books
FROM authors LEFT JOIN books
	ON authors.author_id = books.author_id
GROUP BY authors.author_id, authors.name;

-- bonus challenge --

SELECT 
	books.title,
    books.published_year,
    authors.name AS author_name,
    authors.country
FROM books INNER JOIN authors 
	ON books.author_id = authors.authors_id
WHERE books.published_year < 2018
	AND authors.country = 'South Africa' ;
    
ALTER TABLE books ADD ISBN VARCHAR(20);

UPDATE books SET ISBN = '123-4567891123' WHERE book_id = 1;
UPDATE books SET ISBN = '123-5567891133' WHERE book_id = 2;
UPDATE books SET ISBN = '123-4597891123' WHERE book_id = 3;
UPDATE books SET ISBN = '123-2567891123' WHERE book_id = 4;
UPDATE books SET ISBN = '123-4577891123' WHERE book_id = 5;

ALTER TABLE books ADD UNIQUE (ISBN);

