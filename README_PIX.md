# Pix - شبكة التواصل الاجتماعي الآمنة 🚀

تطبيق Pix هو شبكة تواصل اجتماعي حديثة مبنية بـ Flutter مع التركيز على الأمان والخصوصية. يوفر التطبيق تجربة مستخدم متقدمة مع ميزات شاملة للتواصل الاجتماعي.

## ✨ الميزات الرئيسية

### 🔐 الأمان والخصوصية
- تشفير شامل للبيانات
- نظام مصادقة متقدم مع Firebase
- حماية متعددة الطبقات للحسابات
- تحقق قوي من كلمات المرور
- معالجة شاملة للأخطاء

### 📱 ميزات التطبيق
- **المنشورات**: إنشاء ومشاركة المنشورات
- **التفاعل**: إعجاب، إعادة تغريد، تعليق
- **الردود المتداخلة**: نظام ردود متقدم
- **البحث**: البحث في المنشورات والمستخدمين
- **الملف الشخصي**: تخصيص الملف الشخصي
- **المتابعة**: نظام متابعة المستخدمين
- **الرسائل المباشرة**: دردشة خاصة
- **الإشعارات**: إشعارات فورية
- **التحقق**: شارة التحقق للحسابات الموثقة
- **مشاركة المنشورات**: مشاركة خارجية
- **ترجمة المنشورات**: ترجمة لعدة لغات
- **رمز QR**: مسح ومشاركة رموز QR
- **معاينة الروابط**: عرض معاينة للروابط

### 🎨 واجهة المستخدم
- تصميم عصري ومتجاوب
- دعم الوضع المظلم والفاتح
- خطوط Google Fonts المحسنة
- رسوم متحركة سلسة
- دعم كامل للغة العربية

### 🔑 المصادقة
- تسجيل الدخول بـ Google
- تسجيل الدخول بالبريد الإلكتروني
- إنشاء حسابات جديدة
- إعادة تعيين كلمة المرور
- حساب اختبار مدمج

## 🧪 حساب الاختبار

للاختبار السريع، يمكنك استخدام الحساب التجريبي:
- **البريد الإلكتروني**: `pix@voxin.com`
- **كلمة المرور**: `PixTest2024!`

## 🏗️ هيكل المشروع

```
lib/
├── config/
│   └── test_account.dart          # إعدادات حساب الاختبار
├── helper/
│   ├── validator.dart             # التحقق من البيانات
│   ├── error_handler.dart         # معالجة الأخطاء
│   ├── utility.dart               # أدوات مساعدة
│   └── routes.dart                # مسارات التطبيق
├── model/
│   ├── user.dart                  # نموذج المستخدم
│   ├── feedModel.dart             # نموذج المنشورات
│   └── chatModel.dart             # نموذج الدردشة
├── state/
│   ├── authState.dart             # حالة المصادقة
│   ├── feedState.dart             # حالة المنشورات
│   └── searchState.dart           # حالة البحث
├── ui/
│   ├── theme/
│   │   └── app_theme.dart         # ثيم التطبيق
│   └── page/
│       ├── auth/                  # صفحات المصادقة
│       ├── feed/                  # صفحات المنشورات
│       ├── profile/               # صفحات الملف الشخصي
│       └── search/                # صفحات البحث
└── main.dart                      # نقطة البداية
```

## 🛠️ التبعيات الرئيسية

<details>
<summary>انقر للعرض</summary>

### Firebase
- `firebase_core`: الأساس
- `firebase_auth`: المصادقة
- `firebase_database`: قاعدة البيانات
- `cloud_firestore`: Firestore
- `firebase_storage`: التخزين
- `firebase_messaging`: الإشعارات

### UI/UX
- `google_fonts`: الخطوط
- `cached_network_image`: الصور المحسنة
- `shimmer`: تأثيرات التحميل
- `auto_size_text`: النصوص المتجاوبة
- `lottie`: الرسوم المتحركة

### الأمان والأداء
- `crypto`: التشفير
- `encrypt`: التشفير المتقدم
- `local_auth`: المصادقة المحلية
- `connectivity_plus`: فحص الاتصال
- `device_info_plus`: معلومات الجهاز

### الاختبارات
- `flutter_test`: اختبارات Flutter
- `mockito`: محاكاة الكائنات
- `test`: اختبارات Dart

</details>

## 🚀 البدء

### 1. إعداد Flutter
```bash
# تأكد من تثبيت Flutter
flutter doctor
```

### 2. استنساخ المشروع
```bash
git clone <repository-url>
cd Fwitter
```

### 3. إعداد Firebase

1. إنشاء مشروع Firebase جديد في [Firebase Console](https://console.firebase.google.com)

2. تفعيل المصادقة:
   - اذهب إلى Authentication
   - فعل Google Sign-in
   - فعل Email/Password

3. إعداد Firestore:
   - اذهب إلى Firestore Database
   - إنشاء قاعدة بيانات في وضع الاختبار

4. إعداد Android:
   - إنشاء تطبيق Android بـ package name: `com.voxin.pix`
   - تحميل `google-services.json` ووضعه في `android/app/`

5. إعداد iOS:
   - إنشاء تطبيق iOS
   - تحميل `GoogleService-Info.plist` ووضعه في `ios/Runner/`

### 4. تثبيت التبعيات
```bash
flutter pub get
```

### 5. تشغيل التطبيق
```bash
flutter run
```

## 🧪 تشغيل الاختبارات

```bash
# تشغيل جميع الاختبارات
flutter test

# تشغيل اختبارات محددة
flutter test test/widget_test.dart
```

## 📦 بناء APK

```bash
# بناء APK للإصدار
flutter build apk --release

# بناء APK مقسم حسب المعمارية
flutter build apk --split-per-abi
```

## 🔧 التحسينات المضافة

### الأمان
- ✅ نظام تحقق متقدم من كلمات المرور
- ✅ معالجة شاملة للأخطاء
- ✅ تشفير البيانات الحساسة
- ✅ حماية من الهجمات الشائعة

### الأداء
- ✅ تحسين استهلاك الذاكرة
- ✅ تحميل الصور المحسن
- ✅ إدارة الحالة المحسنة
- ✅ تأثيرات تحميل سلسة

### تجربة المستخدم
- ✅ ثيم محسن مع دعم الوضع المظلم
- ✅ رسائل خطأ واضحة باللغة العربية
- ✅ واجهة مستخدم متجاوبة
- ✅ رسوم متحركة محسنة

### الاختبارات
- ✅ اختبارات شاملة للتحقق من البيانات
- ✅ اختبارات معالجة الأخطاء
- ✅ اختبارات واجهة المستخدم
- ✅ اختبارات الأداء

## 📞 التواصل

للدعم الفني أو الاستفسارات:
- **البريد الإلكتروني**: support@voxin.com
- **الموقع**: https://voxin.com

## 📄 الترخيص

```
Copyright 2024 Voxin

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

   http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
```

---

**Pix** - شبكة التواصل الاجتماعي الآمنة 🔒✨