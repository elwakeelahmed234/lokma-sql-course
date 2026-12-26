-- الحلقة 3: حلول التمارين

-- تمرين 1: مبيعات مكس جريل كل سنة بكل سعر
SELECT EXTRACT(YEAR FROM o.ordered_at) AS year, oi.unit_price, SUM(oi.quantity) AS pieces
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
WHERE oi.item_id = 5
GROUP BY year, oi.unit_price
ORDER BY year, oi.unit_price;
-- النتيجة: من 723 قطعة بـ 315 في 2021، لـ 3,141 قطعة بـ 495 في 2025

-- تمرين 2: مكسب عصير البرتقال كل سنة
SELECT EXTRACT(YEAR FROM o.ordered_at) AS year,
       SUM(oi.quantity * (oi.unit_price - m.cost)) AS profit
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN menu_items m ON m.item_id = oi.item_id
WHERE oi.item_id = 32 AND o.status = 'مكتمل'
GROUP BY year
ORDER BY year;
-- النتيجة: سالب 42,380 في 2021، وسالب 48,065 في 2022، وسالب 20 في 2023، وبعدها مكسب
