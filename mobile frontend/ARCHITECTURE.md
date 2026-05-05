# OliveCare — Complete Architecture & Action Plan

---

## 1. SYSTEM OVERVIEW

```
┌─────────────────────────────────────────────────────────┐
│                    OLIVECARE SYSTEM                       │
├──────────────────┬──────────────────┬────────────────────┤
│  Flutter Mobile  │  Flutter Web     │  Python FastAPI     │
│  (Farmer App)    │  (Admin Panel)   │  (AI Microservice) │
├──────────────────┴──────────────────┤                    │
│         Node.js + Express API        │←──── /predict ────│
├──────────┬───────────┬──────────────┤                    │
│ MongoDB  │Cloudinary │  Firebase    │  OpenWeatherMap    │
│  Atlas   │  Images   │    FCM       │     Weather API    │
└──────────┴───────────┴──────────────┴────────────────────┘
```

---

## 2. BACKEND FOLDER STRUCTURE

```
olivecare-backend/
│
├── config/
│   ├── db.js                 ← MongoDB Atlas connection
│   ├── cloudinary.js         ← Cloudinary v2 setup
│   └── email.js              ← Nodemailer SMTP setup
│
├── models/
│   ├── User.js               ← Farmers + Visitors
│   ├── InternalUser.js       ← Admin + BI Analyst
│   ├── Role.js               ← Dynamic roles
│   ├── Diagnosis.js          ← AI diagnosis results
│   ├── Tree.js               ← GPS olive trees
│   └── Notification.js       ← Push notification log
│
├── routes/
│   ├── auth.js               ← /api/auth/*
│   ├── diagnosis.js          ← /api/diagnosis/*
│   ├── weather.js            ← /api/weather
│   ├── dashboard.js          ← /api/dashboard
│   ├── trees.js              ← /api/trees/*
│   ├── notifications.js      ← /api/notifications/*
│   ├── library.js            ← /api/library/* (public)
│   └── admin/
│       ├── auth.js           ← /api/admin/auth/*
│       ├── farmers.js        ← /api/admin/farmers/*
│       ├── users.js          ← /api/admin/users/*
│       ├── roles.js          ← /api/admin/roles/*
│       ├── stats.js          ← /api/admin/stats
│       └── bi.js             ← /api/admin/bi
│
├── controllers/
│   ├── authController.js
│   ├── diagnosisController.js
│   ├── weatherController.js
│   ├── dashboardController.js
│   ├── treesController.js
│   ├── notificationsController.js
│   ├── libraryController.js
│   └── admin/
│       ├── authController.js
│       ├── farmersController.js
│       ├── usersController.js
│       ├── rolesController.js
│       ├── statsController.js
│       └── biController.js
│
├── middlewares/
│   ├── auth.js               ← Farmer JWT verification
│   ├── adminAuth.js          ← Admin JWT + requireRole()
│   └── upload.js             ← Multer image upload
│
├── utils/
│   ├── mockAI.js             ← Mock AI response
│   ├── sendEmail.js          ← Email sender helper
│   └── generateToken.js      ← JWT + crypto tokens
│
├── seed.js                   ← Creates first admin account
├── server.js                 ← App entry point
├── Procfile                  ← Render deployment
├── .env                      ← Environment variables
├── .env.example              ← Template (safe for GitHub)
├── .gitignore
├── PROJECT_BRIEF.md          ← Claude Code context
└── HANDOFF.md                ← Session continuity
```

---

## 3. FLUTTER APP FOLDER STRUCTURE

```
olivecare_app/
│
├── lib/
│   ├── main.dart
│   │
│   ├── config/
│   │   ├── api.dart          ← Dio instance + base URL
│   │   ├── colors.dart       ← Design system colors
│   │   ├── routes.dart       ← GoRouter all routes
│   │   └── strings.dart      ← App constants
│   │
│   ├── l10n/
│   │   ├── app_fr.arb        ← French strings
│   │   └── app_en.arb        ← English strings
│   │
│   ├── models/
│   │   ├── user_model.dart
│   │   ├── diagnosis_model.dart
│   │   ├── weather_model.dart
│   │   └── notification_model.dart
│   │
│   ├── services/
│   │   ├── auth_service.dart
│   │   ├── diagnosis_service.dart
│   │   ├── weather_service.dart
│   │   ├── dashboard_service.dart
│   │   └── notification_service.dart
│   │
│   ├── providers/
│   │   ├── auth_provider.dart
│   │   └── language_provider.dart
│   │
│   ├── screens/
│   │   ├── public/           ← No auth required
│   │   │   ├── splash_screen.dart
│   │   │   ├── marketing_screen.dart      ← Visitor landing
│   │   │   ├── login_screen.dart
│   │   │   ├── register_screen.dart
│   │   │   ├── email_verify_screen.dart
│   │   │   ├── forgot_password_screen.dart
│   │   │   ├── reset_password_screen.dart
│   │   │   └── library_screen.dart        ← Public library
│   │   │
│   │   ├── farmer/           ← Authenticated farmers
│   │   │   ├── home_screen.dart           ← BottomNav hub
│   │   │   ├── diagnosis_screen.dart      ← Calendar + AI
│   │   │   ├── history_screen.dart
│   │   │   ├── diagnosis_detail_screen.dart
│   │   │   ├── dashboard_screen.dart
│   │   │   ├── weather_screen.dart
│   │   │   ├── notifications_screen.dart
│   │   │   ├── profile_screen.dart
│   │   │   ├── change_password_screen.dart
│   │   │   └── map_screen.dart
│   │   │
│   │   └── admin/            ← Flutter Web admin panel
│   │       ├── admin_login_screen.dart
│   │       ├── admin_shell.dart           ← Sidebar layout
│   │       ├── admin_dashboard_screen.dart
│   │       ├── farmers_screen.dart
│   │       ├── farmer_detail_screen.dart
│   │       ├── internal_users_screen.dart
│   │       ├── roles_screen.dart
│   │       └── bi_dashboard_screen.dart
│   │
│   └── widgets/
│       ├── common/
│       │   ├── olive_button.dart
│       │   ├── olive_text_field.dart
│       │   ├── loading_widget.dart
│       │   ├── error_widget.dart
│       │   └── status_badge.dart
│       ├── diagnosis/
│       │   ├── diagnosis_card.dart
│       │   ├── score_bar.dart
│       │   └── calendar_widget.dart
│       ├── dashboard/
│       │   ├── kpi_card.dart
│       │   └── chart_card.dart
│       └── admin/
│           └── sidebar_widget.dart
│
├── l10n.yaml
├── pubspec.yaml
└── PROJECT_BRIEF.md          ← Copy of backend brief
```

---

## 4. DATABASE RELATIONSHIPS

```
User (Farmer)
  │
  ├──< Diagnosis (userId)
  │         └── rapport {}
  │
  ├──< Tree (userId)
  │         └── location GeoJSON
  │
  └──< Notification (userId)

InternalUser (Admin / BI Analyst)
  │
  └── role → administrateur | analyste_bi

Role (Dynamic, managed by admin)
  └── permissions: []

Diagnosis
  ├── userId → User
  └── treeId → Tree (optional)
```

---

## 5. PAGE FLOW DIAGRAM

```
APP OPEN
    │
    ▼
SplashScreen (2s)
    │
    ├── Token exists? ──YES──► HomeScreen (farmer)
    │
    └── No token ──────────► MarketingScreen
                                    │
                          ┌─────────┴──────────┐
                          ▼                    ▼
                    RegisterScreen         LoginScreen
                          │                    │
                          ▼                    ▼
                   EmailVerifyScreen     [Auth Check]
                          │              pending → wait message
                          │              approved → HomeScreen
                          ▼
                   [Wait for admin approval]
                          │
                          ▼
                      LoginScreen
                          │
                      (approved)
                          │
                          ▼
                      HomeScreen
                    ┌─────┼─────┐─────────┐
                    ▼     ▼     ▼         ▼
                Diag  History  Dashboard  Weather

ADMIN FLOW:
/admin/login
    │
    ▼
AdminShell
    ├── AdminDashboard
    ├── FarmersScreen ──► FarmerDetailScreen
    ├── InternalUsersScreen
    ├── RolesScreen
    └── BIDashboardScreen
```

---

## 6. AUTHENTICATION FLOW

```
FARMER REGISTRATION:
Register Form
    │ POST /api/auth/register
    ▼
User created (status: pending, isEmailVerified: false)
    │
    ▼
Verification email sent
    │
    ▼
Farmer clicks email link
    │ POST /api/auth/verify-email?token=xxx
    ▼
isEmailVerified: true
    │
    ▼
Farmer tries to login
    │ POST /api/auth/login
    ▼
status: pending → "En attente d'approbation"
    │
    ▼
Admin approves via admin panel
    │ PUT /api/admin/farmers/:id/approve
    ▼
status: approved
    │
    ▼
Farmer can now login → receives JWT → HomeScreen

ADMIN LOGIN:
POST /api/admin/auth/login
    │
    ▼
Verify InternalUser credentials
    │
    ▼
Return admin JWT (different secret optional)
    │
    ▼
AdminShell — menus based on role
```

---

## 7. COMPLETE BUILD PLAN

### PHASE 0 — Preparation (Day 0 — 2h — YOU ONLY)
```
□ Create MongoDB Atlas account + M0 cluster
□ Create Cloudinary account + get 3 keys
□ Create OpenWeatherMap account + API key
□ Create Firebase project + FCM server key
□ Create Gmail app password for email sending
□ Create GitHub repos: olivecare-backend + olivecare-app
□ Create PROJECT_BRIEF.md (use file provided)
□ Create HANDOFF.md (use template provided)
□ Create .env with all keys filled
□ Save .env copy on Google Drive (NOT GitHub)
```

### PHASE 1 — Backend (Days 1-8)
```
Day 1-2:  BLOCK 1 — Setup + Structure         (2h)
Day 2-4:  BLOCK 2 — Auth + Email              (4h)
Day 4-5:  BLOCK 3 — Diagnosis                 (3h)
Day 5-6:  BLOCK 4 — Dashboard+Weather+Notifs  (4h)
Day 7-8:  BLOCK 5 — Admin Backend             (4h)
```

### PHASE 2 — Flutter (Days 9-18)
```
Day 9-10:  BLOCK 6 — Flutter Setup + i18n    (3h)
Day 10-11: BLOCK 7 — Public Screens          (4h)
Day 12-14: BLOCK 8 — Farmer Screens          (6h)
Day 15-17: BLOCK 9 — Admin Web Panel         (5h)
Day 18:    BLOCK 10 — AI Integration + Polish (3h)
```

### PHASE 3 — Finalization (Days 19-22)
```
Day 19: End-to-end testing + bug fixes
Day 20: Deployment (Render + Flutter Web)
Day 21: PFE report writing (technical sections)
Day 22: Demo preparation + rehearsal
```

---

## 8. RELATIONS BETWEEN BLOCKS

```
BLOCK 1 (Setup)
    └──► BLOCK 2 (Auth) ──────────────────────────────────┐
              └──► BLOCK 3 (Diagnosis) ──────────────────┐│
                        └──► BLOCK 4 (Dashboard/Weather) ││
                                   └──► BLOCK 5 (Admin)  ││
                                                          ││
BLOCK 6 (Flutter Setup)                                   ││
    └──► BLOCK 7 (Public Screens) ──────────► uses B2 ───┘│
              └──► BLOCK 8 (Farmer Screens) ─► uses B2,3,4│
                        └──► BLOCK 9 (Admin Panel) ──B5 ──┘
                                   └──► BLOCK 10 (AI + Polish)
```

**Critical dependency**: 
Block 7 needs Block 2 complete (auth endpoints)
Block 8 needs Blocks 2,3,4 complete (all farmer endpoints)
Block 9 needs Block 5 complete (all admin endpoints)
Block 10 needs AI microservice URL from teammate

---

## 9. DATA TYPES REFERENCE

| Field Type | MongoDB Type | Example |
|---|---|---|
| IDs | ObjectId | ref: User |
| Text short | String | nom, email |
| Text long | String | description |
| Numbers | Number | score: 92.5 |
| Boolean | Boolean | isActive: true |
| Dates | Date | createdAt |
| Enum | String + enum | status: pending |
| GPS | GeoJSON Point | coordinates: [10.1, 36.8] |
| Image URL | String | cloudinary URL |
| Nested object | Mixed/Object | rapport: { titre, statut } |
| Array of strings | [String] | permissions: ['read', 'write'] |
| Optional ref | ObjectId | treeId (optional) |

---

## 10. SECURITY CHECKLIST

```
□ Passwords hashed with bcrypt (10 rounds)
□ JWT secret in .env (never hardcoded)
□ Email verification before login
□ Admin approval before farmer can use app
□ Role-based access on all admin routes
□ File upload: type check + size limit (5MB)
□ Temp files deleted after Cloudinary upload
□ .env never pushed to GitHub
□ AI_SERVICE_URL in .env (never hardcoded)
□ CORS configured for specific origins in production
□ express-async-errors for unhandled promise rejections
```
