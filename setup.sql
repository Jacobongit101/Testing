-- Reset existing tables first (child table before parent table)
DROP TABLE IF EXISTS Breakfast;
DROP TABLE IF EXISTS Food_Label;

-- Enable foreign key enforcement in SQLite
PRAGMA foreign_keys = ON;

CREATE TABLE Food_Label(
  label_id INT PRIMARY KEY,
  calories INT NOT NULL
);

CREATE TABLE Breakfast(
    food_id INT PRIMARY KEY,
    food_name TEXT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    label_id INT NOT NULL,
    FOREIGN KEY (label_id) REFERENCES Food_Label(label_id)
);

CREATE INDEX idx_breakfast_label_id ON Breakfast(label_id);

-- 1. Insert into the parent table (Food_Label) FIRST
INSERT INTO Food_Label
VALUES (1, 200),
       (2, 300),
       (3,99999999);
-- 2. Insert into the child table (Breakfast) SECOND, using single quotes
INSERT INTO Breakfast
VALUES (1, 'pancake', 22.99, 1),
       (2, 'waffle', 19.99, 2),
       (3,'Gold-Plated Donut',999.99,3);

SELECT * FROM Breakfast;
SELECT * FROM Food_Label;