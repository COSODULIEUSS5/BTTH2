
-- 0. Khởi tạo dữ liệu mẫu
CREATE DATABASE IF NOT EXISTS CompanyDB;
USE CompanyDB;

CREATE TABLE IF NOT EXISTS Employees (
    EmpId INT,
    EmpName VARCHAR(100),
    Salary INT,
    DeptId INT,
    Phone VARCHAR(15)
);

-- Xóa dữ liệu cũ nếu có và chèn dữ liệu mới theo ảnh
TRUNCATE TABLE Employees;
INSERT INTO Employees (EmpId, EmpName, Salary, DeptId, Phone) VALUES
(101, 'Nguyễn Thị Mai', 800, 1, '0901112233'),
(102, 'Trần Văn Hùng', 400, 2, '0912223344'),
(103, 'Lê Hoàng Phúc', 1500, 1, '0923334455'),
(104, 'Nguyễn Tuấn Anh', 2500, 3, '0934445566'),
(105, 'Phạm Trà My', 600, 2, '0945556677');


-- ==========================================================
-- BƯỚC 1: Lọc cơ bản (Toán tử so sánh >)
-- Tìm tất cả nhân viên có mức lương (Salary) lớn hơn 800.
-- ==========================================================
SELECT * FROM Employees 
WHERE Salary > 800;


-- ==========================================================
-- BƯỚC 2: Lọc theo khoảng (BETWEEN)
-- Tìm các nhân viên có mức lương nằm trong khoảng từ 500 đến 1500.
-- ==========================================================
SELECT * FROM Employees 
WHERE Salary BETWEEN 500 AND 1500;


-- ==========================================================
-- BƯỚC 3: Lọc theo tập hợp (IN)
-- Lấy ra những nhân viên thuộc phòng ban số 1 và số 3.
-- ==========================================================
SELECT * FROM Employees 
WHERE DeptId IN (1, 3);


-- ==========================================================
-- BƯỚC 4: Lọc theo chuỗi (LIKE)
-- Tìm tất cả nhân viên mang họ "Nguyễn". 
-- Dùng ký tự % ở sau để đại diện cho bất kỳ ký tự nào đi sau.
-- ==========================================================
SELECT * FROM Employees 
WHERE EmpName LIKE 'Nguyễn%';


-- ==========================================================
-- BƯỚC 5: Phân loại dữ liệu (CASE WHEN)
-- Lấy EmpId, EmpName, Salary và tạo cột SalaryLevel.
-- ==========================================================
SELECT 
    EmpId, 
    EmpName, 
    Salary,
    CASE 
        WHEN Salary < 500 THEN 'Thực tập'
        WHEN Salary < 1000 THEN 'Nhân viên'
        WHEN Salary < 2000 THEN 'Trưởng nhóm'
        ELSE 'Quản lý'
    END AS SalaryLevel
FROM Employees;

/* 
   GHI CHÚ LÝ THUYẾT:
   - BETWEEN: Bao gồm cả giá trị biên (từ 500 và 1500).
   - LIKE 'Nguyễn%': Tìm các chuỗi BẮT ĐẦU bằng từ "Nguyễn".
   - CASE WHEN: Hoạt động giống như IF-ELSE. Nó sẽ kiểm tra từ trên xuống dưới, 
     thỏa mãn điều kiện nào đầu tiên thì lấy giá trị đó và thoát khỏi khối CASE.
   - Luôn nhớ kết thúc CASE bằng từ khóa END.
*/