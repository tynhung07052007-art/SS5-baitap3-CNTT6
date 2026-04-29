SELECT driver_id, driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= :min_trust_score
ORDER BY distance_km ASC, trust_score DESC;

-- 1. Thiết kế I/O & Luồng kiểm tra (Backend Logic)
-- Đầu vào (Input):
-- Bảng Drivers với các cột:
-- driver_id
-- status (trạng thái hoạt động)
-- trust_score (điểm tín nhiệm)
-- distance_km (khoảng cách tới quán)
-- Tham số cấu hình: min_trust_score (ví dụ: 80, nhưng có thể bị nhập nhầm thành số âm).
-- Luồng xử lý (Logic):
-- Step 1: Nhận giá trị min_trust_score từ cấu hình.
-- Step 2: Kiểm tra nếu min_trust_score < 0 → gán lại thành giá trị mặc định an toàn (ví dụ: 0 hoặc 80).
-- Step 3: Thực hiện lọc dữ liệu với các điều kiện:
-- status = 'AVAILABLE'
-- trust_score >= min_trust_score
-- Step 4: Sắp xếp kết quả theo:
-- distance_km ASC (gần nhất lên đầu)
-- Nếu bằng nhau → trust_score DESC (điểm tín nhiệm cao hơn lên trước).
-- Step 5: Trả về danh sách tài xế phù hợp.
-- Pseudo-code minh họa:
-- if min_trust_score < 0 then
--    min_trust_score = 80   // hoặc giá trị mặc định hệ thống
-- end if
-- query = "SELECT ... WHERE status='AVAILABLE' AND trust_score >= min_trust_score ORDER BY distance_km ASC, trust_score DESC"
