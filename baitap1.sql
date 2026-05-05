-- Sửa code lại cho code chạy đúng yêu cầu:

SELECT restaurant_name, address, rating
FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3')
  AND rating > 4.0;
  -- Giải thích 
  -- AND có độ ưu tiên cao hơn OR
  -- Do thiếu dấu ngoặc, nên SQL hiểu sai logic:
  
  SELECT restaurant_name, address, rating
FROM Restaurants
WHERE district = 'Quận 1' OR (district = 'Quận 3' AND rating > 4.0);

-- Điều này dẫn đến khi hiển thị danh sách quán ở quận 1 sẽ không chạy code đến phần rating

