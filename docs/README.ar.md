# 🎓 تطبيق TechCourse للهواتف المحمولة

[![Flutter Version](https://img.shields.io/badge/Flutter-v3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart Version](https://img.shields.io/badge/Dart-v3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![SQLite](https://img.shields.io/badge/SQLite-SQFlite-003B57?style=for-the-badge&logo=sqlite&logoColor=white)](https://pub.dev/packages/sqflite)
[![Laravel Backend](https://img.shields.io/badge/Laravel-v12.x_Backend-FF2D20?style=for-the-badge&logo=laravel&logoColor=white)](https://laravel.com)
[![RTL Supported](https://img.shields.io/badge/Layout-RTL_Supported-orange?style=for-the-badge)](#)

---

**تطبيق TechCourse** هو تطبيق تعليمي تفاعلي حديث للهواتف المحمولة تم بناؤه باستخدام إطار العمل **Flutter**. يتميز التطبيق بواجهة مستخدم متناسقة تدعم الكتابة والقراءة من اليمين إلى اليسار (RTL) بشكل كامل مع استخدام خط Cairo المميز.

يمثل هذا التطبيق الواجهة الأمامية للمستخدم النهائي في **نظام TechCourse المتكامل**، حيث يتم التحكم بالنظام وإدارته بالكامل عبر لوحة تحكم Laravel المخصصة: **[لوحة تحكم TechCourse](https://github.com/mubarak-saeed/tech_course_dashboard)**.

---

## ✨ الميزات الرئيسية للتطبيق

*   ⚡ **بوابة فحص الاتصال (Splash Screen)**: يقوم التطبيق تلقائياً عند بدء التشغيل بفحص حالة اتصال الإنترنت وفحص جهوزية خادم Laravel. في حال وجود مشكلة، يتم إظهار تنبيهات ذكية تتيح للمستخدم إمكانية إعادة المحاولة بسهولة.
*   🧭 **شاشات الترحيب والتهيئة (Onboarding)**: توفر شاشات ترحيبية تفاعلية جذابة تحتوي على بطاقات منزلقة تمنح المستخدم فكرة واضحة عن أهداف المنصة وكيفية الاستفادة منها.
*   🔑 **نظام مصادقة متكامل**: يدعم تسجيل مستخدم جديد، تسجيل الدخول، تسجيل الخروج، واستعادة كلمة المرور عبر واجهة برمجية (API) مؤمنة، بالإضافة إلى حفظ الجلسات محلياً باستخدام `shared_preferences`.
*   📚 **دليل الكورسات المصنف**: يعرض الكورسات مقسمة حسب الفئات والمسارات التدريبية مع إمكانية التصفية التفاعلية وعرض تفاصيل الكورس (المدرب، التقييم، الوصف، السعر، وتاريخ البدء والانتهاء).
*   ❤️ **إدارة المفضلة دون اتصال بالإنترنت**: يعتمد على قاعدة بيانات محلية (`sqflite`) تمكن المستخدم من إضافة الكورسات للمفضلة وتصفحها لاحقاً حتى في حال انقطاع اتصال الإنترنت.
*   🔔 **مركز التنبيهات**: يستقبل التنبيهات الخاصة بكل مستخدم من الخادم مباشرة مع دعم لتغيير حالة قراءة التنبيه.
*   🎨 **تصميم عصري وجذاب**: واجهات مستخدم احترافية بالكامل تدعم المظهر الداكن (`#04192E`) والخطوط المخصصة بما يضمن تجربة مستخدم فاخرة وسلسة.

---

## 🏗️ البنية البرمجية للنظام

يوضح المخطط التالي كيفية ترابط تطبيق الفلاتر، قاعدة البيانات المحلية، واللوحة الإدارية المبنية بـ Laravel:

```mermaid
graph TD
    %% Client Side
    subgraph Client [تطبيق الهاتف - فلاتر]
        UI[واجهات مستخدم RTL]
        Session[إدارة الجلسات محلياً]
        DB[(قاعدة بيانات SQLite المحلية)]
        Splash[محرك فحص الاتصال]
    end

    %% Backend Side
    subgraph Backend [لوحة تحكم النظام - لارفيل]
        API[واجهات REST APIs]
        Admin[لوحة التحكم الإدارية للويب]
        MySQL[(قاعدة بيانات MySQL)]
    end

    %% Interactions
    UI -->|قراءة وكتابة الجلسات| Session
    UI -->|تخزين المفضلة محلياً| DB
    Splash -->|1. فحص الاتصال بالخادم| API
    UI -->|2. طلب البيانات| API
    API -->|قراءة وكتابة| MySQL
    Admin -->|إدارة محتوى النظام| MySQL

    classDef clientStyle fill:#e1f5fe,stroke:#0288d1,stroke-width:2px;
    classDef backendStyle fill:#efebe9,stroke:#5d4037,stroke-width:2px;
    class Client clientStyle;
    class Backend backendStyle;
```

---

## 🛠️ التقنيات والمكتبات المستخدمة

*   **بيئة التطوير**: Flutter & Dart (`sdk: ^3.9.2`)
*   **التخزين وقواعد البيانات المحلية**:
    *   `sqflite` — لإدارة المفضلة محلياً دون الحاجة للاتصال بالإنترنت.
    *   `shared_preferences` — لتخزين حالة تسجيل الدخول وبيانات الجلسة الحالية.
*   **الشبكات والاتصال**:
    *   `http` — لإرسال واستقبال الطلبات من الخادم.
    *   `connectivity_plus` — لفحص حالة الشبكة النشطة بالجهاز.
*   **العناصر المرئية والتنبيهات**:
    *   `introduction_screen` — لتصميم شاشات الترحيب والتهيئة.
    *   `awesome_alert` — لتصميم تنبيهات تفاعلية جذابة.
    *   `modal_progress_hud_nsn` — لعرض مؤشرات التحميل أثناء معالجة البيانات الخلفية.
*   **الخط المستخدم**: خط Cairo المعتمد رسمياً لعرض النصوص العربية بوضوح ممتاز.

---

## 🚀 دليل الإعداد والتشغيل المحلي

لتشغيل تطبيق الهاتف المحمول على جهازك المحلي، اتبع الخطوات التالية:

### 1. المتمتطلبات الأساسية
*   تثبيت بيئة عمل [Flutter SDK](https://docs.flutter.dev/get-started/install) (يفضل أحدث نسخة مستقرة).
*   مُحاكي (Emulator) أو جهاز حقيقي للتجربة.
*   لوحة التحكم الخلفية قيد التشغيل محلياً أو مستضافة على الويب (راجع **[دليل تشغيل لوحة التحكم](https://github.com/mubarak-saeed/tech_course_dashboard)**).

### 2. ضبط عنوان خادم Laravel
افتح الملف [lib/helper/constants.dart](file:///c:/xampp/htdocs/msm-xampp/TechCourse/tech_app/lib/helper/constants.dart) وقم بتعديل عنوان الـ IP ليناسب شبكتك المحلية:
```dart
// استبدله بـ IP جهازك الحالي لتتمكن من فحص التطبيق من هاتف حقيقي متصل بالشبكة
const kIpAddress = '192.168.0.100'; 

// المسار الكامل للوحة تحكم Laravel المحلية الخاصة بك
const String kBaseUrl = 'http://$kIpAddress/TechCourse/tech_course_dashboard/public';
```
> [!TIP]
> إذا كنت تستخدم محاكي الأندرويد الافتراضي، يمكنك تعيين قيمة الـ IP كـ `10.0.2.2` للاتصال بالـ Localhost للجهاز المضيف.

### 3. تحميل الحزم وتشغيل التطبيق
افتح موجه الأوامر في مجلد المشروع الرئيسي وقم بتنفيذ الأوامر التالية:
```bash
# تحميل المكتبات المطلوبة
flutter pub get

# تشغيل التطبيق
flutter run
```

---

## 📄 الترخيص / License

This project is licensed under the MIT License - see the LICENSE file for details.
جميع الحقوق محفوظة للمطور. مرخص بموجب رخصة MIT الحرة.
