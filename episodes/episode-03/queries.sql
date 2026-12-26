-- الحلقة 3: المياه المعدنية خسّرت المطعم كام فعلاً؟
-- قاعدة البيانات: lokma (لقمة) على PostgreSQL

-- 1) المياه (صنف 37) اتباعت بأنهي أسعار؟
SELECT DISTINCT unit_price
FROM order_items
WHERE item_id = 37
ORDER BY unit_price;

-- 2) كام إزازة اتباعت بكل سعر؟
SELECT unit_price, SUM(quantity) AS bottles
FROM order_items
WHERE item_id = 37
GROUP BY unit_price
ORDER BY unit_price;

-- 3) أول ربط: كل إزازة جنب تاريخ وحالة الأوردر بتاعها
SELECT oi.order_id, oi.quantity, oi.unit_price, o.ordered_at, o.status
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
WHERE oi.item_id = 37
ORDER BY oi.order_id
LIMIT 5;

-- 4) كام إزازة اتباعت في كل سنة، بكل سعر؟
SELECT EXTRACT(YEAR FROM o.ordered_at) AS year, oi.unit_price, SUM(oi.quantity) AS bottles
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
WHERE oi.item_id = 37
GROUP BY year, oi.unit_price
ORDER BY year, oi.unit_price;

-- 5) مين الـ 4 إزايز اللي اتباعوا بـ 10 في 2023؟
SELECT o.order_id, o.ordered_at, oi.quantity, oi.unit_price
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
WHERE oi.item_id = 37 AND oi.unit_price = 10 AND EXTRACT(YEAR FROM o.ordered_at) = 2023
ORDER BY o.ordered_at;

-- 6) أول إزازة اتباعت بـ 15 كانت إمتى؟
SELECT MIN(o.ordered_at) AS first_sale_at_15
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
WHERE oi.item_id = 37 AND oi.unit_price = 15;

-- 7) الإزايز موزعة إزاي على حالات الأوردر (مكتمل، ملغي، مرتجع)؟
SELECT o.status, SUM(oi.quantity) AS bottles
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
WHERE oi.item_id = 37
GROUP BY o.status;

-- 8) لكل سنة: الإزايز، والإيراد، والتكلفة، والمكسب، ومكسب الإزازة (المكتمل بس)
SELECT EXTRACT(YEAR FROM o.ordered_at) AS year,
       SUM(oi.quantity) AS bottles,
       SUM(oi.quantity * oi.unit_price) AS revenue,
       SUM(oi.quantity * m.cost) AS total_cost,
       SUM(oi.quantity * (oi.unit_price - m.cost)) AS profit,
       ROUND(SUM(oi.quantity * (oi.unit_price - m.cost)) / SUM(oi.quantity), 2) AS profit_per_bottle
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN menu_items m ON m.item_id = oi.item_id
WHERE oi.item_id = 37 AND o.status = 'مكتمل'
GROUP BY year
ORDER BY year;

-- 9) المكسب كل سنة: بسعر المنيو جنب سعر البيع
SELECT EXTRACT(YEAR FROM o.ordered_at) AS year,
       SUM(oi.quantity * (m.price - m.cost)) AS profit_menu_price,
       SUM(oi.quantity * (oi.unit_price - m.cost)) AS profit_sale_price
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN menu_items m ON m.item_id = oi.item_id
WHERE oi.item_id = 37 AND o.status = 'مكتمل'
GROUP BY year
ORDER BY year;

-- 10) الخسارة الكلية للمياه في الـ 5 سنين (المكتمل بس)
SELECT SUM(oi.quantity) AS bottles,
       SUM(oi.quantity * oi.unit_price) AS revenue,
       SUM(oi.quantity * m.cost) AS total_cost,
       SUM(oi.quantity * (oi.unit_price - m.cost)) AS profit
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN menu_items m ON m.item_id = oi.item_id
WHERE oi.item_id = 37 AND o.status = 'مكتمل';
