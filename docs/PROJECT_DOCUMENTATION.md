# 🏋️ FitOps Enterprise Data Platform

> مشروع متكامل لقاعدة بيانات لتطبيق رياضي بمستوى شركات كبرى  
  تم التصميم والتطوير بواسطة: بسمـة ابراهيم محمد   
> التاريخ: 2026-07-28

---

## 📌 نظرة عامة

هذا المشروع يحاكي منصة بيانات لمؤسسة افتراضية تعمل في مجال التطبيقات الرياضية (FitOps)،
حيث تم تصميم قاعدة بيانات متكاملة تشمل:

- طبقة تشغيلية (OLTP)
- طبقة تحليلية (OLAP)
- نظام متابعة للشكاوى والأعطال
- نظام توثيق آلي للتعديلات (Audit)
- نظام ETL لنقل البيانات
- تحسين أداء باستخدام 
Indexes

---

## 🗂️ هيكل المشروع

```
FitOps-Enterprise-Data-Platform/
│
├── sql/
│   ├── schema/                # جداول قاعدة البيانات
│   ├── data/                  # بيانات وهمية (100+ مستخدم)
│   ├── queries/               # استعلامات تحليلية
│   ├── procedures/            # Stored Procedures
│   ├── triggers/              # Triggers
│   ├── indexes/               # تحسين الأداء
│   └── etl/                   # ETL Pipeline
│
├── docs/                      # التوثيق
├── diagrams/                  # ERD (مخطط العلاقات)
└── README.md                  # وصف المشروع
```

---

## 📊 قائمة الجداول

| الجدول | الوظيفة |
|--------|---------|
| `users` | بيانات المستخدمين الأساسية |
| `user_profiles` | الملف الشخصي التفصيلي |
| `devices` | أجهزة المستخدمين |
| `device_logs` | سجل نشاط الأجهزة |
| `workouts` | سجل التمارين |
| `incidents` | الشكاوى والأعطال |
| `incident_history` | تتبع حالة الشكاوى |
| `subscriptions` | خطط الاشتراكات |
| `payments` | عمليات الدفع |
| `invoices` | الفواتير |
| `audit_log` | سجل التعديلات |
| `error_log` | سجل الأخطاء |

---

## 📈 Stored Procedures

| الاسم | الوظيفة |
|-------|---------|
| `Get_User_Activity_Report` | تقرير شامل لنشاط مستخدم |
| `Update_Daily_Aggregates` | تحديث الإحصائيات اليومية |
| `Archive_Old_Data` | أرشفة البيانات القديمة |
| `Get_Incident_Summary` | تقرير تحليلي للشكاوى |
| `Get_User_Workout_History` | تاريخ تمارين المستخدم |
| `Get_Subscription_Report` | تحليل الاشتراكات والإيرادات |
| `Run_ETL` | تشغيل مسار ETL بالكامل |

---

## ⚙️ Triggers

| الاسم | الحدث | الوظيفة |
|-------|-------|---------|
| `users_after_insert` | INSERT | تسجيل المستخدمين الجدد في Audit Log |
| `users_after_update` | UPDATE | تسجيل أي تعديل على بيانات المستخدم |
| `users_before_delete` | DELETE | تسجيل عملية الحذف قبل تنفيذها |
| `prevent_negative_calories` | INSERT | منع إدخال قيم سالبة في التمارين |
| `auto_update_last_login` | INSERT | تحديث وقت آخر دخول تلقائياً |
| `validate_user_email` | INSERT | التحقق من صحة الإيميل قبل الإضافة |

---

## 🚀 ETL Pipeline

يتم تنفيذ الـ 
ETL 
باستخدام 
`Run_ETL`
 وتشمل:

- استخراج البيانات من OLTP
- تحويلها إلى نموذج نجمي (Star Schema)
- تحميلها في طبقة OLAP
- تسجيل العملية في `etl_log`

---

## ⚡ تحسين الأداء

تم إضافة 34 Index
 لتحسين سرعة الاستعلامات على:

- `users`
- `workouts`
- `incidents`
- `payments`
- `devices`
- `subscriptions`
- `audit_log`
- `device_logs`

---

## 🧪 كيفية تشغيل المشروع

1. استيراد ملفات SQL بالترتيب التالي:

```bash
schema/01_users_table.sql
schema/02_all_tables.sql
data/03_mass_data.sql
procedures/01_get_user_activity_report.sql
...
triggers/01_audit_log_trigger.sql
indexes/01_create_indexes.sql
etl/01_run_etl.sql
```
---

## 👩‍💻 المهارات المستخدمة

- SQL (MySQL)
- Stored Procedures
- Triggers
- ETL
- Star Schema (Data Warehouse)
- Performance Tuning (Indexes)
- Git & GitHub

---

## 📬 التواصل

- GitHub: [github.com/basmaebrahim](https://github.com/basmaebrahim)
- المشروع: [FitOps-Enterprise-Data-Platform](https://github.com/basmaebrahim/FitOps-Enterprise-Data-Platform)

---

> تم بناء هذا المشروع كجزء من بورتفوليو هندسة البيانات  
> ويعكس خبرة عملية في تصميم وإدارة قواعد البيانات على مستوى المؤسسات.