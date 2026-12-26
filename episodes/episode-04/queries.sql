-- الحلقة 4: خسارة المياه المعدنية حقيقية ولا جزء منها وهم؟
-- قاعدة البيانات: lokma (لقمة) على PostgreSQL

-- 1) تكلفة المياه (صنف 37) اللي حسبنا بيها جاية منين؟
SELECT name, price, cost
FROM menu_items
WHERE item_id = 37;

-- 2) أنهي جداول في الداتابيز فيها عمود اسمه cost؟
SELECT table_name, column_name
FROM information_schema.columns
WHERE table_schema = 'public' AND column_name = 'cost'
ORDER BY table_name;

-- 3) جدول menu_price_history جواه إيه؟
SELECT *
FROM menu_price_history
LIMIT 5;

-- 4) تكلفة المياه (صنف 37) اتغيرت هي كمان؟
SELECT valid_from, price, cost
FROM menu_price_history
WHERE item_id = 37
ORDER BY valid_from;

-- 5) نربط إزازة أوردر رقم 2 بجدول التكلفة، عن طريق رقم الصنف
SELECT oi.order_id, oi.quantity, o.ordered_at, h.valid_from, h.cost
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN menu_price_history h ON h.item_id = oi.item_id
WHERE oi.item_id = 37 AND oi.order_id = 2
ORDER BY h.valid_from;

-- 6) أوردر رقم 2 تاني، والربط بشرطين: الصنف والسنة
SELECT oi.order_id, oi.quantity, o.ordered_at, h.valid_from, h.cost
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN menu_price_history h ON h.item_id = oi.item_id
     AND EXTRACT(YEAR FROM h.valid_from) = EXTRACT(YEAR FROM o.ordered_at)
WHERE oi.item_id = 37 AND oi.order_id = 2
ORDER BY h.valid_from;

-- 7) كل سنة: حساب الحلقة 3 (تكلفة النهارده) جنب حساب الحلقة 4 (تكلفة السنة نفسها)
SELECT EXTRACT(YEAR FROM o.ordered_at) AS year,
       SUM(oi.quantity * (oi.unit_price - m.cost)) AS profit_today_cost,
       SUM(oi.quantity * (oi.unit_price - h.cost)) AS profit_year_cost
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN menu_items m ON m.item_id = oi.item_id
JOIN menu_price_history h ON h.item_id = oi.item_id
     AND EXTRACT(YEAR FROM h.valid_from) = EXTRACT(YEAR FROM o.ordered_at)
WHERE oi.item_id = 37 AND o.status = 'مكتمل'
GROUP BY year
ORDER BY year;

-- 8) المجموع في الـ 5 سنين: الحلقة 3 جنب الحلقة 4
SELECT SUM(oi.quantity * (oi.unit_price - m.cost)) AS profit_today_cost,
       SUM(oi.quantity * (oi.unit_price - h.cost)) AS profit_year_cost
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN menu_items m ON m.item_id = oi.item_id
JOIN menu_price_history h ON h.item_id = oi.item_id
     AND EXTRACT(YEAR FROM h.valid_from) = EXTRACT(YEAR FROM o.ordered_at)
WHERE oi.item_id = 37 AND o.status = 'مكتمل';
