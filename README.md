# كورس SQL على قاعدة بيانات «لقمة»

سلسلة فيديوهات على يوتيوب بالمصري بنتعلم فيها تحليل البيانات بـ SQL على قاعدة بيانات سلسلة مطاعم «لقمة».
«لقمة» سلسلة مطاعم مصرية: 5 فروع، 5 سنين أوردرات، عملاء، دفعات، تسويق، وتطبيق موبايل.
كل حلقة بتبدأ بسؤال حقيقي بيسأله صاحب المطعم، ونوصل لإجابته خطوة بخطوة.

## تجهيز قاعدة البيانات

محتاج [PostgreSQL](https://www.postgresql.org/download/) نسخة 16 أو أحدث (معاه pgAdmin).

1. نزّل الريبو (زرار **Code** ثم **Download ZIP**) وفك الضغط.
2. افتح pgAdmin، واعمل كليك يمين على **Databases** ثم **Create** ثم **Database**. سميها `lokma` واضغط **Save**.
3. اعمل كليك يمين على `lokma` ثم **Restore...**.
4. في **Filename** اختار الملف `lokma-db/lokma.backup`، وسيب **Format** على **Custom or tar**، واضغط **Restore**.

بياخد حوالي دقيقة. بعدها هيطلع عندك نفس الأرقام اللي في الفيديوهات بالظبط.

لو بتحب الشاشة السودا:
```bash
createdb -U postgres lokma
pg_restore -U postgres -d lokma lokma-db/lokma.backup
```

للتأكد إن كله تمام:
```sql
SELECT COUNT(*) FROM orders;   -- لازم يطلع 371017
```

تفاصيل الجداول في [`lokma-db/README.md`](lokma-db/README.md).

## الحلقات

| # | الحلقة | الملفات |
|---|---|---|
| 1 | الأوردرات المكتملة.. كلها اتدفع حقها؟ | [episodes/episode-01](episodes/episode-01) |
| 2 | الأكثر مبيعاً بيخسّر المطعم | [episodes/episode-02](episodes/episode-02) |
| 3 | المياه المعدنية خسّرت المطعم كام فعلاً؟ | [episodes/episode-03](episodes/episode-03) |
| 4 | خسارة المياه المعدنية حقيقية ولا جزء منها وهم؟ | [episodes/episode-04](episodes/episode-04) |

كل حلقة ليها فولدر فيه:
- `queries.sql`: استعلامات الحلقة وفوق كل واحد سطر بيشرحه.
- `exercises.sql`: تمرينين تحلهم بنفسك.
- `answers.sql`: الحلول.
