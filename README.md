# Loop

A mall loyalty rewards mobile app built with Flutter. Users collect stamps at participating stores, earn points, scan receipts via OCR, and redeem rewards through QR codes.

## Features

### Authentication
- Login, 2-step signup (credentials + personal details)
- JWT access/refresh token management persisted in local storage
- Auto-login on app launch when a valid token exists

### Stamp Cards
- Digital stamp cards for each store — collect stamps by scanning QR codes at checkout
- Track progress: see stamps collected vs. stamps required to complete a card
- Completed stamps can be redeemed for rewards via generated QR codes

### Points System
- Earn loyalty points across the mall (e.g., via the spin wheel game)
- Points have a cash value (10 pts ≈ 1 JD)
- Redeem points by generating a QR code for the cashier to scan

### Receipt OCR
- Take a photo of a purchase receipt to automatically process it
- Backend OCR extracts merchant name and line items, matches against known shops
- Points/stamps are attributed based on the matched merchant

### QR Code Operations
- **Collection QR**: Shop admin generates a QR; user scans it to collect stamps
- **Redemption QR**: User generates a QR to redeem a completed stamp or points; shop admin scans to confirm
- QR codes support optional expiry timestamps with countdown display

### Shop Directory
- Browse all stores in the mall
- Filter by category or search by name/keyword
- View store details: logo, cover image, social media links, offers, stamps

### Offers
- Offers grouped by shop category on the home screen
- Per-store offer listings with redeemed/unredeemed status

### Spin Wheel
- "Wheel of Fortune" mini-game to earn bonus points
- Points are persisted to the backend on spin completion

### User Profile
- Edit personal info (name, phone, gender)
- View stamp cards collection and points balance
- Settings (notifications, theme, language — mostly UI)
- Help & Support: FAQ, contact form, problem reporting, how-it-works guide

## Screens

| Screen | Description |
|--------|-------------|
| Splash | Token check → auto-login or redirect to Login |
| Login | Email + password with validation, forgot password link |
| Signup (1) | Email, phone, password entry |
| Signup (2) | First name, last name, gender selection |
| Dashboard | 5-tab shell (Home, Redeem, Scan, Search, Profile) |
| Home | Stamp cards carousel, offers by category, spin wheel card |
| Redeem | Completed stamps list with redeem buttons, points redemption input |
| Scan | QR scanner for stamps, receipt camera for OCR |
| Search | Store search with text input + category filter chips |
| Profile | Avatar, name, settings/support/logout menu |
| Store Profile | Cover image, logo, social links, offers, stamps |
| QR Scanner | Camera-based QR code scanner using `mobile_scanner` |
| Receipt Scanner | Camera capture → OCR processing |
| Redeem QR | Displays generated QR with optional countdown timer |
| Spin Wheel | Wheel of Fortune game with point rewards |
| Edit Profile | Pre-filled form to edit user details |
| Settings | Notifications, appearance, preferences, security, about |
| Help & Support | FAQ, contact, report problem, how it works |

## Tech Stack

| Layer | Technology |
|-------|-----------|
| **Mobile** | Flutter 3.11+ (Dart) |
| **State** | Provider + Get (navigation/snackbars) |
| **Backend** | ASP.NET Core 8 (C#), CQRS pattern |
| **Database** | PostgreSQL via Entity Framework Core |
| **Auth** | JWT (access + refresh tokens) |
| **QR** | `mobile_scanner` (scan), `qr_flutter` (generate) |
| **OCR** | Backend receipt OCR with merchant matching |

## Screenshots

| Login | Signup | Signup Details |
|------|-------|---------|
| ![Login](assets/screenshots/login.png) | ![Signup](assets/screenshots/signup.png) | ![Signup Details](assets/screenshots/signup_details.png) |

| Home | Redeem | Search |
|------|-------|---------|
| ![Home](assets/screenshots/home.png) | ![Redeem](assets/screenshots/redeem.png) | ![Search](assets/screenshots/search.png) |

| Search | Profile | Store Profile |
|------|-------|---------|
| ![Search](assets/screenshots/search.png) | ![Profile](assets/screenshots/profile.png) | ![Store Profile](assets/screenshots/store_profile_adidas.png) |

## Demo Video
https://justedujo-my.sharepoint.com/:v:/g/personal/haalaraj22_cit_just_edu_jo/IQA2kYnGXnwbQ7Yzt_FTTeahAal1nTmSBfIY4kx7sLrWo94?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=L5tLYR

## Project Structure

```
loop/
├── android/
├── assets/images/
├── backend/
│   └── Loop-main/
│       └── src/
│           ├── Loop.Web.Api/              # Controllers, middleware
│           ├── Loop.Application/           # CQRS commands, queries, DTOs
│           ├── Loop.Application.Receipts/  # Receipt OCR service
│           ├── Loop.Domain/                # Domain entities
│           ├── Loop.Infrastructure/        # EF Core, repositories
│           └── Loop.SharedKernel/          # Shared primitives
├── lib/
│   ├── controllers/
│   │   ├── auth_controller.dart           # AuthProvider — login, signup, logout, token mgmt
│   │   ├── dashboard_controller.dart      # DashboardProvider — shops, stamps, offers, redeem
│   │   ├── profile_controller.dart        # ProfileProvider — edit profile, gender normalization
│   │   └── scan_controller.dart           # ScanProvider — receipt OCR capture
│   ├── core/
│   │   ├── network/
│   │   │   ├── api_service.dart           # 30 API methods (auth, users, stamps, offers, etc.)
│   │   │   └── api_url.dart               # Base URL, endpoint constants, mall ID
│   │   ├── services/
│   │   │   └── auth_storage.dart          # SharedPreferences token wrapper
│   │   ├── themes/
│   │   │   └── color_palette.dart         # App color constants
│   │   └── utils/
│   │       ├── icons/app_icons.dart       # Icon name → MaterialIcon mapping
│   │       └── routes/                    # GetX route definitions
│   ├── models/
│   │   ├── user_model.dart                # id, name, email, phone, gender, points, stamps
│   │   ├── store_model.dart               # id, name, logo, cover, social links, stamps, offers
│   │   ├── offer_model.dart               # description, image, shopName, isRedeemed
│   │   ├── stamp_model.dart               # id, slots, counter, icon, isCompleted
│   │   └── category_model.dart            # id, name
│   └── views/
│       ├── screens/
│       │   ├── splash_screen.dart
│       │   ├── store_profile_screen.dart
│       │   ├── wheel_screen.dart
│       │   ├── auth/                      # login, signup(2 steps), forgot password
│       │   ├── dashboard/                 # home, redeem, scan, search, profile tabs
│       │   ├── scan/                      # qr scanner, receipt scanner
│       │   ├── redeem/                    # QR display
│       │   └── profile/                   # edit, settings, support, FAQ, contact, report
│       └── widgets/                       # reusable UI components
├── docs/
│   └── api_responses_documentation.txt    # Full API reference
└── test/
```

## API Overview

The backend exposes 25+ endpoints across 9 controllers. Key routes:

```
Auth:       POST /api/auth/{login,refresh,logout,forgot-password,reset-password}
Users:      POST/GET/PUT /api/users/{register,me,points,...}
Shops:      GET  /api/shops[/{shopId}]            (X-Mall-Id header)
Categories: GET  /api/categories?mallId=
Offers:     GET  /api/offers[/{mallId}/{shopId}]
Stamps:     GET  /api/stamps[/{completed,active}]
            POST /api/stamps/{stampId}/{redemption-qr,collection-qr}
            POST /api/stamps/{redemption-qr/confirm,collection-qr/scan}
Receipts:   POST /api/receipts/ocr                 (multipart, X-Mall-Id header)
ShopAdmins: POST /api/shop-admins/{login,refresh,points/redemption-qr/confirm}
Health:     GET  /health
```

Full documentation with request/response schemas is in `docs/api_responses_documentation.txt`.

## Getting Started

### Prerequisites

- Flutter SDK 3.11+
- Running Loop backend instance (Docker or local .NET 8)

### Setup

```sh
# Clone
git clone https://github.com/your-username/loop.git
cd loop

# Install dependencies
flutter pub get

# Configure backend URL (lib/core/network/api_url.dart)
#   static const String baseUrl = 'http://<host>:8080/api';

# Run
flutter run
```

### Backend (Docker)

```sh
cd backend/Loop-main
docker compose up
```

The API will be available at `http://localhost:8080`.

## Color Palette

| Role | Color |
|------|-------|
| Primary | `#213448` |
| Secondary | `#547792` |
| Accent | `#94B4C1` |
| Light | `#ECEFCA` |

## License

MIT
