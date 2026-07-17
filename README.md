# 🎓 TechCourse Mobile App (تطبيق دورات تقنية)

[![Flutter Version](https://img.shields.io/badge/Flutter-v3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart Version](https://img.shields.io/badge/Dart-v3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![SQLite](https://img.shields.io/badge/SQLite-SQFlite-003B57?style=for-the-badge&logo=sqlite&logoColor=white)](https://pub.dev/packages/sqflite)
[![Laravel Backend](https://img.shields.io/badge/Laravel-v12.x_Backend-FF2D20?style=for-the-badge&logo=laravel&logoColor=white)](https://laravel.com)
[![RTL Supported](https://img.shields.io/badge/Layout-RTL_Supported-orange?style=for-the-badge)](#)

---

### 🌐 Language / اللغة
* [English Version](#-english-documentation)
* [النسخة العربية](#-الدليل-العربي للمشروع)

---

# 📖 English Documentation

**TechCourse App** is a modern, responsive, and feature-rich educational mobile application built with **Flutter**. Designed specifically for tech students and professionals, the application offers an intuitive Right-to-Left (RTL) interface utilizing the beautiful Cairo font. 

The mobile application acts as the client-side interface of the **TechCourse Ecosystem**, powered by the Laravel administrative backend: **[TechCourse Dashboard](https://github.com/mubarak-saeed/tech_course_dashboard)**.

---

## ✨ Key Features

*   ⚡ **Robust Splash Engine**: Automatically verifies local internet connectivity and Laravel server health upon startup. Prompts the user with responsive retry dialogs if connection issues arise.
*   🧭 **Interactive Onboarding**: Features high-quality introductory screens with sliding cards introducing the app's goals.
*   🔑 **Secure Authentication Flow**: Fully functional registration, login, logout, and password recovery systems connected to the backend API, alongside built-in session validation using `shared_preferences`.
*   📚 **Interactive Course Catalog**: Categorized course structure featuring horizontal scroll layouts, category badge filtering, and comprehensive course details (price, duration, instructor profile, ratings).
*   ❤️ **Offline Favorites Manager**: Integrated local database (`sqflite`) caching system, allowing users to bookmark courses to their favorites list and browse them without an internet connection.
*   🔔 **Notifications Center**: Fetches user-targeted notifications and handles reading states directly from the remote API.
*   🎨 **Beautiful Modern UI**: Custom theme utilizing deep dark colors (`#04192E`), contrasting accents (`Colors.blueAccent`), and native RTL layout support.

---

## 🏗️ System Architecture

The following diagram illustrates the relationship between the Flutter application, the local database storage, and the Laravel Dashboard backend API:

```mermaid
graph TD
    %% Client Side
    subgraph Client [Flutter Mobile App]
        UI[Material UI RTL]
        Session[Shared Preferences]
        DB[(SQFlite Local DB)]
        Splash[Splash Engine]
    end

    %% Backend Side
    subgraph Backend [Laravel Dashboard Backend]
        API[Laravel REST APIs]
        Admin[Web Admin Panel]
        MySQL[(MySQL Database)]
    end

    %% Interactions
    UI -->|Read/Write Session| Session
    UI -->|Offline Cache Favorites| DB
    Splash -->|1. Check Health| API
    UI -->|2. HTTP Requests| API
    API -->|Read/Write| MySQL
    Admin -->|Manage System| MySQL

    classDef clientStyle fill:#e1f5fe,stroke:#0288d1,stroke-width:2px;
    classDef backendStyle fill:#efebe9,stroke:#5d4037,stroke-width:2px;
    class Client clientStyle;
    class Backend backendStyle;
```

---

## 🛠️ Tech Stack & Dependencies

*   **SDK**: Flutter & Dart (`sdk: ^3.9.2`)
*   **Local Caching & Storage**:
    *   `sqflite` — SQLite database plugin for managing local offline favorites.
    *   `shared_preferences` — Used for persisting user login tokens and first-time onboarding states.
*   **Networking**:
    *   `http` — Standard HTTP client for communicating with the Laravel API endpoints.
    *   `connectivity_plus` — Evaluates active network connections (Wi-Fi, Mobile Data).
*   **UI Components**:
    *   `introduction_screen` — High-quality slider layout for onboarding.
    *   `awesome_alert` — Customizable dynamic alert cards.
    *   `modal_progress_hud_nsn` — Smooth loading HUD indicators during asynchronous tasks.
*   **Typography**: Google Cairo Font (for optimal RTL Arabic display).

---

## 📂 Project Structure

```directory
lib/
├── api/                   # Network Request Layer
│   ├── api.dart           # Base API request methods (GET, POST, PUT)
│   ├── auth_api.dart      # Registration, Login & User fetch requests
│   ├── courses_api.dart   # Fetch courses & categories catalog
│   └── user_api.dart      # Profile update operations
├── database/              # Offline Caching Layer
│   └── sql_helper.dart    # SQLite favorites database management
├── helper/                # Helpers & Utilities
│   ├── constants.dart     # System configurations, colors, and server URLs
│   ├── routes.dart        # Unified routing configuration mapping
│   ├── session.dart       # User session state manager (SharedPreferences)
│   └── show_snack_bar.dart# Uniform SnackBar alert notification utility
├── models/                # JSON to Dart Model Mappers
│   ├── category.dart
│   ├── certificate.dart
│   ├── course.dart
│   ├── instructor.dart
│   ├── notification.dart
│   └── user.dart
├── screens/               # Visual User Interfaces
│   ├── account/           # Account profile editing & Logout screen
│   ├── auth/              # Login, Register, & Forgot Password screens
│   ├── categories/        # Main categories & category-filtered courses listing
│   ├── courses/           # Course details, favorites list, and enrolled courses
│   ├── notifications/     # Server notifications center
│   ├── home_screen.dart   # Main dashboard housing the bottom navbar
│   ├── onboarding_screen.dart  # First-time user welcome sliders
│   └── splash_screen.dart # Connectivity and server status check gateway
├── widgets/               # Reusable Modular UI Widgets
│   ├── course_card.dart
│   ├── custom_appar.dart
│   ├── custom_button.dart
│   └── custom_text_field.dart
└── main.dart              # Application Entry Point
```

---

## 🚀 Getting Started

Follow these steps to set up the mobile application locally:

### 1. Prerequisites
*   [Flutter SDK](https://docs.flutter.dev/get-started/install) (latest stable version recommended)
*   An Android/iOS Emulator or physical test device
*   The backend dashboard running locally or hosted online (see **[Backend Repository Setup Guide](https://github.com/mubarak-saeed/tech_course_dashboard)**).

### 2. Configure Backend Server Address
Open [lib/helper/constants.dart](file:///c:/xampp/htdocs/msm-xampp/TechCourse/tech_app/lib/helper/constants.dart) and configure the API server address to match your local environment:
```dart
// Replace with your local machine's IP address (needed for physical device testing)
const kIpAddress = '192.168.0.100'; 

// The base path of your local Laravel installation
const String kBaseUrl = 'http://$kIpAddress/TechCourse/tech_course_dashboard/public';
```
> [!TIP]
> If testing on an Android Emulator using localhost, you can map `kIpAddress` to `10.0.2.2`.

### 3. Run the App
Navigate to the project root directory and run:
```bash
# Get dependencies
flutter pub get

# Launch the application
flutter run
```

---

## 🔗 Integrated Ecosystem

This application is built to connect seamlessly with the Laravel Administrative Dashboard.
*   **Web Dashboard Repository**: [mubarak-saeed/tech_course_dashboard](https://github.com/mubarak-saeed/tech_course_dashboard)
*   **API Mapping Reference**:
    *   `POST` `/api/login` - Secure user login.
    *   `POST` `/api/register` - New student sign up.
    *   `GET` `/api/courses` - Fetch training catalog with real-time ratings.
    *   `GET` `/api/categories` - Fetch educational tracks.
    *   `GET` `/api/notifications/{userId}` - Sync personal alerts.

---

# 📖 الدليل العربي للمشروع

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

### 1. المتطلبات الأساسية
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

## 📄 License / الترخيص

This project is licensed under the MIT License - see the LICENSE file for details.
جميع الحقوق محفوظة للمطور. مرخص بموجب رخصة MIT الحرة.
