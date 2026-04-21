CREATE DATABASE btvn03_ss6;
USE btvn03_ss6;
-- Input: bảng Bookings(user_id, booking_id, status) 
-- Output: user_id có tổng booking >= 10 và số booking CANCELLED > 5 
-- Logic: GROUP BY user_id, COUNT(*) đếm tổng đơn, SUM(CASE WHEN status='CANCELLED' THEN 1 ELSE 0 END) đếm riêng đơn hủy, lọc bằng HAVING
SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_bookings
FROM Bookings
GROUP BY user_id
HAVING COUNT(*) >= 10 AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;