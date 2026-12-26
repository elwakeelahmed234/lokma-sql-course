-- الحلقة 2: الأكثر مبيعاً بيخسّر المطعم
-- قاعدة البيانات: lokma (لقمة) على PostgreSQL

-- 1) أعمدة جدول المنيو ونوع كل عمود
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'menu_items'
ORDER BY ordinal_position;

-- 2) كام صنف في المنيو؟
SELECT COUNT(*)
FROM menu_items;

-- 3) كام صنف متوقف؟
SELECT COUNT(*)
FROM menu_items
WHERE is_active = false;

-- 4) أقسام المنيو
SELECT *
FROM categories;

-- 5) أعلى سعر في المنيو كام؟
SELECT MAX(price)
FROM menu_items;

-- 6) الصنف اللي سعره 495
SELECT item_id, name, price
FROM menu_items
WHERE price = 495;

-- 7) أغلى 5 أصناف
SELECT name, price
FROM menu_items
ORDER BY price DESC
LIMIT 5;

-- 8) لكل قسم: عدد الأصناف، وأرخص وأغلى سعر، والمتوسط
SELECT category_id, COUNT(*) AS items, MIN(price) AS cheapest, MAX(price) AS priciest, AVG(price) AS avg_price
FROM menu_items
GROUP BY category_id
ORDER BY category_id;

-- 9) نفس الاستعلام، والمتوسط متقرّب بـ ROUND
SELECT category_id, COUNT(*) AS items, MIN(price) AS cheapest, MAX(price) AS priciest, ROUND(AVG(price)) AS avg_price
FROM menu_items
GROUP BY category_id
ORDER BY category_id;

-- 10) أكتر 5 أصناف مكسبهم في القطعة عالي
SELECT name, price, cost, price - cost AS profit
FROM menu_items
ORDER BY profit DESC
LIMIT 5;

-- 11) أقل 5 أصناف مكسبهم في القطعة
SELECT name, price, cost, price - cost AS profit
FROM menu_items
ORDER BY profit
LIMIT 5;

-- 12) أصناف سعرها أقل من تكلفتها
SELECT name, price, cost
FROM menu_items
WHERE price < cost;

-- 13) كام قطعة اتباعت من مكس جريل (صنف 5)؟
SELECT SUM(quantity)
FROM order_items
WHERE item_id = 5;

-- 14) أكتر 5 أصناف اتباعت منهم قطع
SELECT item_id, SUM(quantity) AS sum_of_quantities
FROM order_items
GROUP BY item_id
ORDER BY sum_of_quantities DESC
LIMIT 5;

-- 15) أسامي وأسعار وتكلفة الـ 5 دول
SELECT item_id, name, price, cost
FROM menu_items
WHERE item_id IN (37, 22, 32, 13, 6);

-- 16) أكتر 5 أصناف جابوا فلوس
SELECT item_id, SUM(quantity * unit_price) AS revenue
FROM order_items
GROUP BY item_id
ORDER BY revenue DESC
LIMIT 5;

-- 17) أسامي وأسعار الـ 5 دول
SELECT item_id, name, price
FROM menu_items
WHERE item_id IN (12, 3, 13, 2, 1);

-- 18) مجموع مبيعات كل الأصناف
SELECT SUM(quantity * unit_price) AS total_revenue
FROM order_items;

-- 19) مبيعات مكس جريل لوحده
SELECT SUM(quantity * unit_price) AS revenue
FROM order_items
WHERE item_id = 5;

-- 20) مكس جريل اتباع بأنهي أسعار؟
SELECT DISTINCT unit_price
FROM order_items
WHERE item_id = 5
ORDER BY unit_price;
