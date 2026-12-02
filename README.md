# Game Admin Panel App (Flutter)

Android + Windows Admin Panel Application.

## Features

- Login with API token
- Dynamic Sidebar Menu (server se aata hai)
- Dashboard Stats
- Same structure as Web Admin Panel
- Jab aap web panel mein naya menu add karoge, app mein bhi aa jayega

## Setup

1. `lib/utils/constants.dart` mein apna API URL check karo:
   ```dart
   static const String baseUrl = 'https://wt2.42web.io/admin_api';
   ```

2. Flutter install karke:
   ```bash
   flutter pub get
   flutter run
   ```

## GitHub pe kaise daalein (PC ke bina)

### Method 1: GitHub Website se

1. GitHub.com pe naya repository banao (example: `admin-app`)
2. Is pure folder ko zip se extract karke files upload karo
3. Ya GitHub Desktop / mobile se push karo

### Method 2: Cloud Build (APK banane ke liye)

Agar PC nahi hai to yeh services use kar sakte ho:

- **Codemagic** (https://codemagic.io) → Free plan pe Android APK build
- **GitHub Actions** → Repo mein workflow add karke APK bana sakte ho

## Project Structure

```
lib/
├── main.dart
├── models/
│   └── menu_model.dart
├── screens/
│   ├── login_screen.dart
│   ├── home_screen.dart
│   ├── dashboard_screen.dart
│   └── placeholder_screen.dart
├── services/
│   └── api_service.dart
└── utils/
    └── constants.dart
```

## API Endpoints used

- POST `/auth/login.php`
- POST `/auth/logout.php`
- GET  `/menu.php`
- GET  `/dashboard.php`

## Next Steps

1. Baaki screens (Users, Deposits, etc.) add karna
2. Push notifications
3. Windows build
