START TRANSACTION;

DROP TABLE IF EXISTS library, course_materials, books, item_needed;

CREATE TABLE library (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE books (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    library_id INT NOT NULL REFERENCES library(id),
    title VARCHAR(100) NOT NULL
);

CREATE TABLE course_materials (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    class_name VARCHAR(100) NOT NULL
);

CREATE TABLE item_needed (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    class_id INT NOT NULL REFERENCES course_materials(id),
    item VARCHAR(100) NOT NULL,
    quantity INT
);

INSERT INTO library (name) 
VALUES 
("Main Library"),
("Second Library");

INSERT INTO books (library_id, title) 
VALUES 
(1, "A Game of Thrones"),
(2, "Catcher in the Rye");

INSERT INTO course_materials (class_name) 
VALUES 
("Math"),
("Science");

INSERT INTO item_needed (class_id, item, quantity) 
VALUES 
(1, "calculator", 1),
(1, "paper", 10),
(2, "lab coat", 1),
(2, "beaker", 3);

COMMIT;