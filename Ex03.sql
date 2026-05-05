-- Nếu thiếu order_id hoặc product_id hoặc quantity → chặn (return lỗi)
-- Nếu quantity <= 0 → chặn
-- Nếu price < 0 → chặn
-- Nếu discount < 0 hoặc points < 0 → chặn
-- Tính subtotal = quantity * price
-- Nếu có discount:
-- Nếu discount > subtotal → chặn
-- Ngược lại → total = subtotal - discount
-- Nếu có points:
-- Lấy current_points của user
-- Nếu points > current_points → chặn
-- Quy đổi points_value
-- Nếu points_value > subtotal → chặn
-- Ngược lại → total = subtotal - points_value
-- Nếu total < 0 → chặn
-- Kiểm tra tồn kho:
-- Nếu quantity > stock → chặn
-- Nếu tất cả hợp lệ → cho phép gọi SQL (INSERT/UPDATE)

select * from Drivers
where status = 'AVAILABLE'and trust_score <= 80
order by distance_km asc, trust_score desc
limit 1;
