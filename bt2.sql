CREATE DATABASE restaurant_management;
USE restaurant_management;

CREATE TABLE restaurants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(255) NOT NULL,
    address VARCHAR(255),
    district VARCHAR(50),
    rating DECIMAL(2, 1),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Restaurants (restaurant_name, address, district, rating, created_at) VALUES
('Phở Hùng', '123 Nguyễn Trãi', 'Quận 1', 4.5, '2023-10-01 08:00:00'),
('Bún Bò Huế Xưa', '45 Võ Văn Tần', 'Quận 3', 4.2, '2023-10-02 09:30:00'),
('Cơm Tấm Cali', '88 Lê Lai', 'Quận 1', 3.8, '2023-10-05 12:00:00'),
('Ốc Đào', '212 Nguyễn Trãi', 'Quận 1', 4.7, '2023-10-10 18:45:00'),
('Bánh Mì Huỳnh Hoa', '26 Lê Thị Riêng', 'Quận 3', 3.5, '2023-10-12 07:15:00'),
('Pizza 4P’s', '8/15 Lê Thánh Tôn', 'Quận 1', 4.9, '2023-10-15 11:00:00'),
('Hủ Tiếu Nam Vang', '93 CMT8', 'Quận 3', 4.0, '2023-10-20 06:00:00');

SELECT restaurant_name , created_at
FROM restaurants
ORDER BY created_at DESC
LIMIT 5;

-- Theo yêu cầu đầu bài : lấy 5 nhà hàng mới được thêm gần đây -> thiếu mệnh đề để neo giữ thứ tự là sắp xếp ngày nhà hàng được thêm vào 
-- Cách sửa : dùng ORDER BY created_at DESC 