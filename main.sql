CREATE TABLE authors (
    id INT,
    name VARCHAR(50)
);

CREATE TABLE books (
    id INT,
    title VARCHAR(50),
    author_id INT
);

INSERT INTO authors VALUES
(1,'Author1'),(2,'Author2');

INSERT INTO books VALUES
(1,'Book1',1),(2,'Book2',1),(3,'Book3',2);

SELECT a.name, COUNT(b.id) AS total_books
FROM authors a
INNER JOIN books b ON a.id = b.author_id
GROUP BY a.name
HAVING COUNT(b.id) > 1;
