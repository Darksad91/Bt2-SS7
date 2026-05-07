-- 1. Giải thích:
-- Bảng dẫn xuất (Derived Table): Là bảng tạm được tạo ra từ Subquery nằm trong mệnh đề `FROM`.
-- Nguyên nhân lỗi: SQL bắt buộc mọi bảng (kể cả bảng tạm) phải có tên định danh (Alias) để hệ thống có thể gọi tên và tham chiếu dữ liệu. 

-- 2. Cách sửa lỗi: Chỉ cần thêm `AS ten_bang` vào ngay sau dấu ngoặc đóng của Subquery.
SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students; -- Thêm Alias ở đây