-- الحلقة 1: حلول التمارين

-- تمرين 1: أعمدة جدول الفروع، وبعدها كل الفروع
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'branches'
ORDER BY ordinal_position;

SELECT *
FROM branches;

-- تمرين 2: عدد الأوردرات الملغية
SELECT COUNT(*)
FROM orders
WHERE status = 'ملغي';
-- النتيجة: 14,835 أوردر ملغي
