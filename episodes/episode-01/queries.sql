-- الحلقة 1: الأوردرات المكتملة.. كلها اتدفع حقها؟
-- قاعدة البيانات: lokma (لقمة) على PostgreSQL

-- 1) بيعرض أسماء كل الجداول اللي في قاعدة البيانات
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

-- 2) بيعرض أعمدة جدول الأوردرات ونوع كل عمود
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'orders'
ORDER BY ordinal_position;

-- 3) بيجيب أول 5 أوردرات بالأعمدة المهمة بس
SELECT order_id, branch_id, customer_id, order_type, ordered_at, status
FROM orders
LIMIT 5;

-- 4) بيعرض حالات الأوردر الموجودة، كل حالة مرة واحدة
SELECT DISTINCT status
FROM orders;

-- 5) بيجيب بيانات الأوردر رقم 7 بس
SELECT *
FROM orders
WHERE order_id = 7;

-- 6) بيعرض أعمدة جدول أصناف الأوردر
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'order_items'
ORDER BY ordinal_position;

-- 7) بيجيب الأصناف اللي اتطلبت في الأوردر رقم 7
SELECT *
FROM order_items
WHERE order_id = 7;

-- 8) بيعرض أعمدة جدول الدفعات
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'payments'
ORDER BY ordinal_position;

-- 9) بيجيب الدفعة بتاعة الأوردر رقم 7
SELECT *
FROM payments
WHERE order_id = 7;

-- 10) بيعد كل الأوردرات
SELECT COUNT(*)
FROM orders;

-- 11) بيعد الأوردرات المكتملة بس
SELECT COUNT(*)
FROM orders
WHERE status = 'مكتمل';

-- 12) بيعد الدفعات
SELECT COUNT(*)
FROM payments;

-- النتيجة: 352,461 أوردر مكتمل - 348,945 دفعة = 3,516 أوردر مكتمل من غير دفعة
