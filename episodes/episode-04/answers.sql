-- الحلقة 4: حلول التمارين

-- تمرين 1: سعر وتكلفة عصير البرتقال كل سنة
SELECT valid_from, price, cost
FROM menu_price_history
WHERE item_id = 32
ORDER BY valid_from;
-- النتيجة: التكلفة بدأت بـ 36 في 2021، ووصلت 50 في 2024 و2025

-- تمرين 2: مكسب عصير البرتقال بتكلفة السنة نفسها
SELECT EXTRACT(YEAR FROM o.ordered_at) AS year,
       SUM(oi.quantity * (oi.unit_price - h.cost)) AS profit_year_cost
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN menu_price_history h ON h.item_id = oi.item_id
     AND EXTRACT(YEAR FROM h.valid_from) = EXTRACT(YEAR FROM o.ordered_at)
WHERE oi.item_id = 32 AND o.status = 'مكتمل'
GROUP BY year
ORDER BY year;
-- النتيجة: لأ، كسبان كل سنة: 16,952 في 2021، و48,045 في 2022، و74,785 في 2023
