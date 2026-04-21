CREATE DATABASE BTTH;
USE BTTH;
CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100)
);

CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_name VARCHAR(100),
    star_rating INT
);


CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    hotel_id INT,
    total_price DECIMAL(15, 2), -- Số tiền
    status VARCHAR(20), -- 'COMPLETED', 'CANCELLED', v.v.
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);
INSERT INTO Users (full_name) VALUES 
('Phạm Nhật Vượng'), ('Nguyễn Thị Phương Thảo'), ('Trần Đình Long'), 
('Hồ Hùng Anh'), ('Nguyễn Đăng Quang'), ('Trần Bá Dương'), 
('Nguyễn Văn Hải'), ('Lê Thị Kim Liên'), ('Đặng Lê Nguyên Vũ'), 
('Trương Gia Bình');

-- 4. CHÈN DỮ LIỆU BẢNG HOTELS
INSERT INTO Hotels (hotel_name, star_rating) VALUES 
('Sheraton', 5), ('Park Hyatt', 5), ('InterContinental', 5),
('Novotel', 4), ('Liberty Central', 4), ('Muong Thanh', 4),
('Ibis Hotel', 3), ('Hanoi Emerald', 3);

-- 5. CHÈN 20 BẢN GHI BOOKINGS (BAO GỒM CÁC KỊCH BẢN THỬ NGHIỆM)
INSERT INTO Bookings (user_id, hotel_id, total_price, status) VALUES
-- Khách 1: VIP 5 sao (Tổng > 50tr)
(1, 1, 30000000, 'COMPLETED'),
(1, 2, 25000000, 'COMPLETED'),
-- Khách 2: VIP 5 sao và có đơn 4 sao
(2, 1, 60000000, 'COMPLETED'), 
(2, 4, 15000000, 'COMPLETED'),
-- Khách 3: VIP 4 sao (Tổng > 50tr)
(3, 4, 40000000, 'COMPLETED'),
(3, 5, 20000000, 'COMPLETED'),
-- Khách 4: Có đơn bị hủy (Không được tính) và đơn âm (Dữ liệu rác)
(4, 1, 70000000, 'CANCELLED'), 
(4, 1, -2000000, 'COMPLETED'),
(4, 3, 10000000, 'COMPLETED'),
-- Khách 5: Sát nút 50tr (Không được hiện)
(5, 2, 49000000, 'COMPLETED'),
-- Các khách khác để làm phong phú dữ liệu
(6, 1, 55000000, 'COMPLETED'), -- VIP 5 sao
(7, 6, 52000000, 'COMPLETED'), -- VIP 4 sao
(8, 7, 60000000, 'COMPLETED'), -- VIP 3 sao
(9, 3, 20000000, 'COMPLETED'),
(10, 8, 10000000, 'COMPLETED'),
(1, 4, 5000000, 'COMPLETED'),
(2, 2, 10000000, 'COMPLETED'),
(3, 1, 5000000, 'COMPLETED'),
(6, 3, 5000000, 'COMPLETED'),
(7, 4, 2000000, 'COMPLETED');
SELECT u.full_name,h.star_rating,SUM(b.total_price) as tien_phong FROM BOOKINGS AS b
 
INNER JOIN users as u
ON b.user_id = u.user_id
INNER JOIN hotels as h
ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED' 
GROUP BY u.full_name,h.star_rating
HAVING tien_phong > 50000000
ORDER BY h.star_rating asc,tien_phong desc; 