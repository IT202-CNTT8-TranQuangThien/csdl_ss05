-- toán sử and có độ ưu tiên cao hơn or. vì vậy, hệ thống sẽ hiểu câu lệnh là district = 'Quận 1' hoặc (district = 'Quận 3' AND rating > 4.0)
SELECT restaurant_name, address, rating
FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3') AND rating > 4.0;