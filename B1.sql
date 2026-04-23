-- 1. Tạo bảng sản phẩm
CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY,          -- Mã sản phẩm duy nhất
    ProductName VARCHAR(100),           -- Tên sản phẩm
    Category VARCHAR(50),               -- Ngành hàng (Electronics, Food, ...)
    OriginalPrice DECIMAL(18, 2)        -- Giá gốc
);

-- 2. Chèn dữ liệu mẫu (bao gồm cả Điện tử và Thực phẩm)
INSERT INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

-- 3. Lỗi logic của thực tập sinh:
-- Dùng UPDATE mà không có điều kiện WHERE
-- => Toàn bộ sản phẩm trong bảng đều bị giảm giá 10%
-- Đây là "con dao hai lưỡi" vì chỉ thiếu một dòng WHERE
-- đã làm hỏng toàn bộ dữ liệu siêu thị

-- 4. Đoạn mã đúng nghiệp vụ Marketing:
-- Chỉ giảm giá 10% cho sản phẩm thuộc ngành hàng Electronics
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';
