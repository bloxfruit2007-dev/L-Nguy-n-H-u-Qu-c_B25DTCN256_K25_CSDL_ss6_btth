CREATE DATABASE IF NOT EXISTS hotel_booking;
USE hotel_booking;

CREATE TABLE Users (
    userId INT PRIMARY KEY AUTO_INCREMENT,
    fullName VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(20),
    createdAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Hotels (
    hotelId INT PRIMARY KEY AUTO_INCREMENT,
    hotelName VARCHAR(200)  NOT NULL,
    starRating TINYINT NOT NULL CHECK (starRating BETWEEN 1 AND 5),
    city VARCHAR(100),
    address TEXT
);

CREATE TABLE Bookings (
    bookingId INT PRIMARY KEY AUTO_INCREMENT,
    userId INT NOT NULL,
    hotelId INT NOT NULL,
    checkIn DATE NOT NULL,
    checkOut DATE NOT NULL,
    totalAmount BIGINT NOT NULL CHECK (totalAmount > 0),
    status ENUM('PENDING','COMPLETED','CANCELLED') NOT NULL DEFAULT 'PENDING',
    createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (userId)  REFERENCES Users(userId)   ON DELETE CASCADE,
    FOREIGN KEY (hotelId) REFERENCES Hotels(hotelId) ON DELETE CASCADE
);



INSERT INTO Users (fullName, email, phone) VALUES
('Nguyễn Văn An',   'an.nguyen@gmail.com',   '0901111111'),
('Trần Thị Bình',   'binh.tran@gmail.com',   '0902222222'),
('Lê Văn Cường',    'cuong.le@gmail.com',    '0903333333'),
('Phạm Thị Dung',   'dung.pham@gmail.com',   '0904444444'),
('Hoàng Văn Em',    'em.hoang@gmail.com',    '0905555555');

INSERT INTO Hotels (hotelName, starRating, city, address) VALUES
('Vinpearl Luxury Nha Trang',     5, 'Nha Trang',   '29 Trần Phú, Lộc Thọ'),
('InterContinental Saigon',       5, 'Hồ Chí Minh', '2 Hai Bà Trưng, Bến Nghé'),
('Mường Thanh Grand Hà Nội',      4, 'Hà Nội',      '83A Lý Thường Kiệt'),
('Silk Path Hotel Hà Nội',        4, 'Hà Nội',      '1 Hàng Tre, Hoàn Kiếm'),
('Hòa Bình Hotel',                3, 'Hà Nội',      '27 Lý Thường Kiệt');

INSERT INTO Bookings (userId, hotelId, checkIn, checkOut, totalAmount, status) VALUES
-- Nguyễn Văn An
(1, 1, '2024-01-10', '2024-01-15', 70000000,  'COMPLETED'),
(1, 1, '2024-03-05', '2024-03-08', 52000000,  'COMPLETED'),  
(1, 3, '2024-02-01', '2024-02-04', 65000000,  'COMPLETED'),  

-- Trần Thị Bình
(2, 2, '2024-01-20', '2024-01-25', 85000000,  'COMPLETED'),

-- Lê Văn Cường
(3, 1, '2024-02-10', '2024-02-12', 40000000,  'COMPLETED'), 
(3, 4, '2024-03-15', '2024-03-20', 70000000,  'COMPLETED'), 

-- Phạm Thị Dung
(4, 5, '2024-01-05', '2024-01-10', 30000000,  'COMPLETED'),
(4, 5, '2024-04-01', '2024-04-05', 25000000,  'COMPLETED'),

-- Hoàng Văn Em
(5, 2, '2024-02-15', '2024-02-20', 90000000,  'CANCELLED'),
(5, 3, '2024-03-01', '2024-03-03', 20000000,  'COMPLETED'); 

SELECT u.fullName, h.starRating, SUM(b.totalAmount)
FROM Bookings b
JOIN Users u on b.userId = u.userId
JOIN Hotels h on b.hotelId = h.hotelId
WHERE  b.status = 'COMPLETED'
GROUP BY u.userId, u.fullName, h.starRating
HAVING SUM(b.totalAmount) > 50000000
ORDER BY h.starRating DESC, SUM(b.totalAmount) DESC;