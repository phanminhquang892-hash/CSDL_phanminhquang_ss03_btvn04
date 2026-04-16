/*
Cách thứ nhất: là sẽ delete luôn nhứng đơn hàng bị hủy 
- sẽ xóa luôn khỏi database và mất luôn dữ liệu

Cách thứ 2 là : dùng uppdate để đánh dấu những đơn hàng đã xóa
- sẽ ko bị mất dữ liệu 

Tiêu chí				DELETE 				UPDATE 
đơn giản				có					có		
Nhanh					có 					có
Mất dữ liệu				có					không
Xem lại đơn hủy			không 				có

em sẽ chọn cách update để ko gây ảnh hưởng mất dữ liệu


*/

create database bai4;
use bai4;
-- 1. Cấu trúc bảng đơn hàng hiện tại
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY   auto_increment,  -- IDENTITY(1,1),
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
    -- Giải pháp Soft Delete thường yêu cầu thêm cột này:
    IsDeleted BIT DEFAULT 0
);

-- 2. Dữ liệu thực tế: Hỗn hợp đơn hàng thành công và đơn hàng bị hủy
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'), -- "Rác" cần xử lý
('Trần Thị B', '2023-05-20', 300000, 'Canceled'), -- "Rác" cần xử lý
('Lê Văn C', '2024-01-05', 850000, 'Completed');

update ORDERS
set IsDeleted = 1 where Status = 'Canceled';

-- 3. Vấn đề truy vấn chậm:
-- Mỗi khi tìm đơn hàng "Sống", hệ thống vẫn phải quét qua dòng đơn "Hủy"
SELECT * 
FROM ORDERS 
WHERE Status = 'Completed';



drop database bai4;