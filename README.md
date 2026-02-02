تطبيق Flutter يجلب بيانات مستخدم من API ويعرض موقعه على خريطة OpenStreetMap باستخدام
Clean Architecture + Cubit + GetIt + Dio + Hive.

✨ Features

✅ Clean Architecture (Data / Domain / Presentation)

✅ Cubit (flutter_bloc)

✅ Dependency Injection باستخدام GetIt

✅ Remote API (Dio)

✅ Local Cache باستخدام Hive

✅ Offline Support

✅ OpenStreetMap مع Marker لموقع المستخدم

🧱 Project Structure
lib/
│
├── core/
│   ├── connection/
│   ├── databases/
│   │   ├── api/
│   │   └── cache/
│   ├── di/
│   ├── errors/
│   └── params/
│
├── features/
│   └── user/
│       ├── data/
│       │   ├── datasources/
│       │   ├── models/
│       │   └── repositories/
│       │
│       ├── domain/
│       │   ├── entities/
│       │   ├── repositories/
│       │   └── usecases/
│       │
│       └── presentation/
│           ├── manager/
│           │   └── cubit/
│           └── view/
│
└── main.dart

🧠 Clean Architecture Flow
UI
 ↓
Cubit
 ↓
UseCase
 ↓
Repository
 ↓
Remote / Local DataSource

📦 Packages Used
flutter_bloc
bloc
get_it
dio
dartz
hive
hive_flutter
data_connection_checker_tv
flutter_map
latlong2

🚀 Getting Started
1️⃣ Install dependencies
flutter pub get

2️⃣ Run build_runner (Hive)
flutter packages pub run build_runner build

3️⃣ Run the app
flutter run

🗺️ OpenStreetMap

استخدام flutter_map

Marker يتم وضعه حسب:

lat

lng

المصدر: OpenStreetMap tiles

📡 API Example Response
{
  "id": 1,
  "name": "Leanne Graham",
  "email": "Sincere@april.biz",
  "address": {
    "city": "Gwenborough",
    "geo": {
      "lat": "-37.3159",
      "lng": "81.1496"
    }
  }
}

🧪 State Management

UserInitial

UserLoading

UserLoaded

UserError

🛠️ Dependency Injection

جميع الطبقات مربوطة عبر:

core/di/injection_container.dart


ولا يوجد new داخل:

Cubit

UI

📌 Notes

Cubit مسؤول فقط عن الحالة

UseCase مسؤول عن حالة واحدة فقط

Repository يقرر بين Remote / Local

UI بدون منطق أعمال

👨‍💻 Author

Amjad Sharaf
Flutter Developer
Clean Architecture Enthusiast 🚀
