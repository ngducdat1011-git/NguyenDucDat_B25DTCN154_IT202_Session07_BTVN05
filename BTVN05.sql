-- Vì scalar subquery chỉ trả về 1 giá trị duy nhất giúp giữ được từng dòng dữ liệu nhưng vẫn dùng được thông tin tổng quát. 
-- Còn dùng GROUP BY thì dữ liệu sẽ bị gom lại không chi tiết
CREATE TABLE Courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    price DECIMAL(10,2)
);

INSERT INTO Courses (title, price) 
VALUES
	('SQL Cơ Bản', 300000),
	('SQL Nâng Cao', 500000),
	('Python', 450000),
	('C++', 800000),
	('Excel', 250000);
  
SELECT title, price, 
price - (SELECT AVG(price) FROM courses) AS price_difference
FROM courses
ORDER BY price_difference DESC;