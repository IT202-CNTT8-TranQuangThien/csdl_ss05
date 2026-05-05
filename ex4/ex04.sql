-- so sánh
-- Giải pháp 1 (OR) :                                                                                     | Giải pháp 2 (IN)
-- Mức độ code sạch: Thấp. Code bị dài dòng, lặp lại tên cột reason nhiều lần.							  |Cao. Ngắn gọn, dễ đọc và thể hiện rõ ý định lọc theo tập hợp.
-- Khả năng mở rộng: Rất kém. Câu lệnh sẽ trở nên cực kỳ đồ sộ và khó kiểm soát lỗi cú pháp.              |Rất tốt. Chỉ cần thêm các phần tử vào trong dấu ngoặc đơn ().
-- Hiệu năng (SQL Engine)	Thường chậm hơn khi danh sách dài vì phải đánh giá từng biểu thức riêng biệt. |Tối ưu hơn. SQL Engine có thể tối ưu hóa việc tìm kiếm trong tập hợp (thường dùng b-tree hoặc hash).

-- logic xử lí backend
-- function getFailedOrders(reasonsArray) {
--     if (!reasonsArray || reasonsArray.length === 0) {
--         console.log("Không có nguyên nhân nào được chọn. Trả về kết quả rỗng.");
--         return []; 
--     }
--     const sql = `SELECT * FROM Orders WHERE reason IN (${reasonsArray.map(r => `'${r}'`).join(', ')})`;
--     return executeQuery(sql);
-- }

-- câu truy vấn tốt nhất
select * from orders
where reason in('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');