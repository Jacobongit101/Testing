-- Reset existing tables first (child table before parent table)
DROP TABLE IF EXISTS Breakfast;
DROP TABLE IF EXISTS Food_Label;
DROP TABLE IF EXISTS Reviews;

-- Enable foreign key enforcement in SQLite
PRAGMA foreign_keys = ON;

CREATE TABLE Food_Label(
  label_id INT PRIMARY KEY,
  calories INT NOT NULL
);

CREATE TABLE Reviews(
review_id INT PRIMARY KEY,
reviewer TEXT NOT NULL,
review TEXT NOT NULL
);

CREATE TABLE Breakfast(
    food_id INT PRIMARY KEY,
    food_name TEXT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    label_id INT NOT NULL,
    review_id INT NOT NULL,
    FOREIGN KEY (label_id) REFERENCES Food_Label(label_id),
    FOREIGN KEY (review_id) REFERENCES Reviews(review_id)
);

CREATE INDEX idx_breakfast_label_id ON Breakfast(label_id);
CREATE INDEX idx_breakfast_review_id ON Breakfast(review_id);

-- 1. Insert into the parent table (Food_Label) FIRST
INSERT INTO Food_Label
VALUES (1, 200),
       (2, 300),
       (3,99999999),
       (4,20);

INSERT INTO Reviews
VALUES (1, "John Smith","3/5, one was soggy"),
(2, "Frederick Douglass","This is good, 4/5"),
(3,"Charles Price","10/10, Amazingly Golden"),
(4,"Roshan Noufal Arayilakath", "2/100, Very Doughy");
-- 2. Insert into the child table (Breakfast) SECOND, using single quotes
INSERT INTO Breakfast
VALUES (1, 'pancake', 22.99, 1 , 1),
       (2, 'waffle', 19.99, 2 , 2),
       (3,'Gold-Plated Donut',999.99,3 , 3),
       (4,'Simple Toast',2.99,4,4);

SELECT * FROM Breakfast;
SELECT * FROM Food_Label;
SELECT * FROM Reviews;
SELECT food_id, price FROM Breakfast
ORDER BY price DESC;
SELECT COUNT(*) FROM Breakfast;