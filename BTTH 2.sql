-- Tao database
CREATE DATABASE BookWorkdb;
USE BookWorkdb;

-- bang tac gia 
CREATE TABLE authors ( 
	id INT PRIMARY KEY AUTO_INCREMENT,
	full_name VARCHAR(30) NOT NULL,
	birth_year INT,
	nationality VARCHAR(30)
);
-- bang SACH 
CREATE TABLE books ( 
	id INT PRIMARY KEY AUTO_INCREMENT,
	book_name VARCHAR(30) NOT NULL,
	category VARCHAR(30),
	author_id INT,
	price DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
	publish_year INT,
	FOREIGN KEY (author_id) REFERENCES authors(id)
);
-- bang khach hang  
CREATE TABLE customers ( 
	id INT PRIMARY KEY AUTO_INCREMENT,
	full_name VARCHAR(30) NOT NULL,
	email VARCHAR(50) NOT NULL UNIQUE,
	phone VARCHAR(10) NOT NULL UNIQUE,
	registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
);
-- Them du lieu 
-- them tac gia 
INSERT INTO Authors (author_name, nationality,) 
VALUES 
('Nguyễn Nhật Ánh', 'Việt Nam'),
('Conan Doyle', 'Anh'),
('Dale Carnegie', 'Mỹ');
INSERT INTO Books (book_title, category, price, author_id) 
VALUES 
('Mắt Biếc', 'Văn học', 110000, 1),
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 95000, 1),
('Sherlock Holmes: Chiếc nhẫn tình cờ', 'Trinh thám', 150000, 2),
('Sherlock Holmes: Thung lũng khủng khiếp', 'Trinh thám', 155000, 2),
('Đắc Nhân Tâm', 'Kỹ năng', 86000, 3),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 79000, 3),
('Bàn có năm chỗ ngồi', 'Văn học', 65000, 1),
('Dấu bộ tứ', 'Trinh thám', 140000, 2);
INSERT INTO Customers (customer_name, email, phone) 
VALUES 
('Phạm Việt Thành', 'thanh.pv@gmail.com', '0901234567'),
('Lê Văn Tám', 'tam.le@yahoo.com', '0912345678'),
('Nguyễn Thị Minh', 'minh.ng@hotmail.com', '0988776655'),
('Trần Hoàng Nam', 'nam.th@gmail.com', '0933445566'),
('Đặng Mỹ Linh', 'linh.dm@outlook.com', '0977112233');
-- EMAIL BI TRUNG 
INSERT INTO customers (customer_name,email, phone) 
VALUES 
('Nguyễn Thị Minh', 'minh.ng@hotmail.com', '0988776677'); 
-- se xay ra loi Duplicate entry 'vana@gmail.com' for key 'email'( xuat hien 2 email trung nhau)