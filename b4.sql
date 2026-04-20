create database orders_management;
use orders_management;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    shop_name VARCHAR(100),
    total_amount DECIMAL(10, 2),
    status VARCHAR(20),
    cancel_reason VARCHAR(50)
);

INSERT INTO Orders (customer_name, shop_name, total_amount, status, cancel_reason) VALUES
('Anh Tuấn', 'Bún Chả Sinh Từ', 150000, 'CANCELLED', 'KHACH_HUY'),
('Chị Lan', 'Trà Sữa Mixue', 45000, 'COMPLETED', NULL),
('Minh Hoàng', 'Cơm Tấm Cali', 85000, 'CANCELLED', 'QUAN_DONG_CUA'),
('Thu Hà', 'The Coffee House', 120000, 'CANCELLED', 'KHONG_CO_TAI_XE'),
('Đức Thịnh', 'Gà Rán KFC', 210000, 'CANCELLED', 'BOM_HANG'),
('Ngọc Mai', 'Phở Thìn', 65000, 'CANCELLED', 'KHACH_HUY'),
('Quốc Bảo', 'Pizza Hut', 350000, 'COMPLETED', NULL),
('Huyền Trang', 'Bánh Mì Huỳnh Hoa', 95000, 'CANCELLED', 'BOM_HANG');

SELECT * FROM Orders
WHERE cancel_reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
);