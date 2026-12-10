# تجهيز تطبيق Android — مدينة التوابل - الإدارة

هذا الأرشيف هو مشروع المصدر المجهز لإضافة Android بواسطة Capacitor؛ **ليس ملف APK جاهزاً بعد**.

## المتطلبات
- Node.js 20 أو أحدث
- Android Studio بإصدار حديث
- Android SDK مثبت من Android Studio
- اتصال بالإنترنت لأول تثبيت للحزم

## إنشاء APK
1. فك ضغط هذا الأرشيف على الكمبيوتر.
2. افتح مجلد المشروع في Terminal.
3. نفّذ:
   ```bash
   npm install
   npm run build
   npx cap add android
   npx cap sync android
   npx cap open android
   ```
4. انتظر فتح Android Studio واكتمال Gradle Sync.
5. من Android Studio اختر **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
6. بعد نجاح البناء اضغط **locate** للحصول على ملف APK.

## عند تعديل الموقع لاحقاً
نفّذ:
```bash
npm run build
npx cap sync android
```
ثم أعد بناء APK من Android Studio.

## إعدادات الاتصال
المشروع يستخدم Supabase الموجود في ملف `.env` عبر متغيرات الواجهة `VITE_SUPABASE_URL` و`VITE_SUPABASE_ANON_KEY`.
لا تضف أبداً `service_role` أو أي مفتاح سري إلى تطبيق الهاتف.

## تنبيه
- ملف المتجر مخصص للزبائن.
- ملف الإدارة تطبيق مستقل ولا ينبغي توزيعه على الزبائن.
- يجب اختبار تسجيل الدخول، تحميل المنتجات، السلة وفتح واتساب على جهاز Android قبل نشر التطبيق.
