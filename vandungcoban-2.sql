-- 1. Phân tích nguyên nhân:
--    - Lỗi thiếu mệnh đề ORDER BY: Trong SQL, nếu không có lệnh sắp xếp, thứ tự các 
--      bản ghi trả về là không xác định (tùy thuộc vào cách hệ thống tối ưu).
--    - Sai lệch nghiệp vụ: Mỗi lần refresh kết quả bị thay đổi vì Database không 
--      biết phải ưu tiên dòng nào. Để lấy quán "mới nhất", ta bắt buộc phải neo 
--      thứ tự dựa trên cột thời gian.

-- 2. Giải pháp: Thêm ORDER BY [cột_thời_gian] DESC trước khi thực hiện LIMIT. 
SELECT restaurant_name , created_at 
FROM Restaurants 
ORDER BY created_at DESC 
LIMIT 5;  


