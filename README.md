# 🎓 TechCourse Mobile App (تطبيق دورات تقنية)

[![Flutter Version](https://img.shields.io/badge/Flutter-v3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart Version](https://img.shields.io/badge/Dart-v3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![SQLite](https://img.shields.io/badge/SQLite-SQFlite-003B57?style=for-the-badge&logo=sqlite&logoColor=white)](https://pub.dev/packages/sqflite)
[![Laravel Backend](https://img.shields.io/badge/Laravel-v12.x_Backend-FF2D20?style=for-the-badge&logo=laravel&logoColor=white)](https://laravel.com)
[![RTL Supported](https://img.shields.io/badge/Layout-RTL_Supported-orange?style=for-the-badge)](#)

---

### 🌐 Language / اللغة
* [English Version](#-english-documentation)
* [النسخة العربية (Arabic Version)](docs/README.ar.md)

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

# 📖 Arabic Documentation / الدليل العربي للمشروع

لقراءة توثيق المشروع باللغة العربية، يرجى الانتقال إلى الملف المخصص عبر الرابط التالي:
👉 **[الدليل العربي للمشروع (docs/README.ar.md)](docs/README.ar.md)**

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
