-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
CustomerID INT PRIMARY KEY  auto_increment , -- IDENTITY(1,1)
FullName VARCHAR(100),
Email VARCHAR(100),
City VARCHAR(50),
LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
-- Trạng thái tài khoản (Active, Locked ... )

Status VARCHAR(20),
Gender VARCHAR(10),
Date0fBirth DATE,
Points INT,
Address VARCHAR(255)
);

-- 2. Dữ liệu mâu với các "Bay dữ liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyen Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active' ),
-- Khách tiềm năng (hơn 6 tháng)
(N'Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active' ),
-- Mới mua (loại)
(N'Lê Văn C', NULL, 'Ha Noi', '2025-01-15', 'Active' ),
-- Loi: Không co Email
(N'Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked' ), 
-- Lôi: Tài khoản bị khóa
(N'Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active' );
-- Lôi: Sai thành phố
-- 1. PHÂN TÍCH (I/O)
-- Input: bảng CUSTOMERS
-- Output: chỉ cần 2 cột → FullName, Email
-- Không dùng SELECT *
-- Vì:
-- - Bảng có hàng chục cột -> tốn tài nguyên
-- - Dữ liệu lớn -> chậm hệ thống (nghẽn cổ chai)
-- - Lấy dư dữ liệu không cần thiết
-- 2. LOGIC LỌC DỮ LIỆU
-- Điều kiện cần:
-- 1. City = 'Hà Nội'
-- 2. LastPurchaseDate <= '2025-10-01' (tức là > 6 tháng tính từ 01/04/2026)
-- 3. Email IS NOT NULL (tránh lỗi gửi mail)
-- 4. Status = 'Active' (loại tài khoản bị khóa)
-- 3. CODE ĐÚNG
SELECT FullName, Email
FROM CUSTOMERS
WHERE City = 'Hà Nội'
  AND LastPurchaseDate <= '2025-10-01'
  AND Email IS NOT NULL
  AND Status = 'Active';