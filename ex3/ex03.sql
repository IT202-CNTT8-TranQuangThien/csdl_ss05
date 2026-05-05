-- function getAvailableDrivers(min_trust_score) {
--     if (min_trust_score < 0) {
--         throw new Error("Lỗi: Điểm tín nhiệm tối thiểu không được là số âm.");
--     }
--     if (isNaN(min_trust_score)) {
--         min_trust_score = 80; // Gán giá trị mặc định nếu có lỗi định dạng
--     }
--     return callDatabaseQuery(min_trust_score);
-- }

select driver_id, name, status, trust_score, distance_km
from driver 
where status = 'AVAILABLE'
and trust_scrore > 80
order by
distance_km asc,
trust_score desc;
