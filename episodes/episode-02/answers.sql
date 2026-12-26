-- الحلقة 2: حلول التمارين

-- تمرين 1: أرخص 5 أصناف
SELECT name, price
FROM menu_items
ORDER BY price
LIMIT 5;
-- النتيجة: أرخص صنف هو المياه المعدنية بـ 15

-- تمرين 2: أقل 5 أصناف مبيعًا
SELECT item_id, SUM(quantity) AS sum_of_quantities
FROM order_items
GROUP BY item_id
ORDER BY sum_of_quantities
LIMIT 5;
-- النتيجة: أقل صنف هو رقم 4 (ريش ضاني)، 5,196 قطعة
