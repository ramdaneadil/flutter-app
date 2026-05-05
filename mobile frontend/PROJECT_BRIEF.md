# OliveCare — PROJECT BRIEF
# Version 2.0 — Updated after full project review
# Read this file at the start of EVERY Claude Code session

---

## 1. WHAT IS OLIVECARE

OliveCare is a hybrid solution combining:
- A mobile app (Flutter) for olive tree farmers
- An AI diagnostic system (CNN) for leaf disease detection
- A BI analytics dashboard for data-driven decisions
- A web admin panel for platform management

Target users: olive tree farmers in North Africa (Tunisia focus)
Languages: French and English (i18n from day 1)

---

## 2. ACTORS

### Visiteur (Visitor)
- Has NO account
- Sees the public marketing landing page
- Can register to become an Agriculteur
- Can browse public information (library)

### Internaute (Generic public user)
- Supertype grouping Visiteur + Agriculteur
- Can consult public information on OliveCare
- Can search public content

### Agriculteur (Farmer) — Mobile App
- Created after Visiteur registers + admin approves
- Authenticates on mobile frontend
- Uses all core app features:
  diagnosis, history, dashboard, weather, library

### Administrateur (Admin) — Web Panel
- Manages platform security and users
- Manages roles (add, edit, delete)
- Manages internal company users (add, edit, delete + role assignment)
- Manages farmer accounts (view, approve, disapprove)
- Authenticates on backend web admin panel

### Analyste BI — Web Panel
- Has access to BI dashboard section in admin panel
- Can view and modify the BI dashboard
- No user management access

---

## 3. FULL FEATURE LIST

### F1 — Authentication & Account Creation
- Visitor: registration form (nom, email, password, phone, region)
- Email verification (send token, confirm link)
- Password strength validation (min 8 chars, uppercase, number, special)
- Password confirmation field
- Admin approves/disapproves farmer account
- Farmer: login with email + password
- JWT token (30 days)
- Refresh token mechanism
- Forgot password (email reset link)
- Change password (authenticated)
- Edit personal info (nom, phone, region, avatar)
- Notification preferences (push on/off, weather alerts on/off)
- Logout + token invalidation

### F2 — AI Diagnostic
- Take photo with camera or import from gallery
- Image sent to AI microservice (Python FastAPI)
- CNN MobileNetV2 classifies: saine / oeil_de_paon / cochenille
- Returns: classe, score (%), fiabilite (Faible/Moyenne/Elevee)
- Returns: fixed rapport (titre, statut, description, conseils)
- Result displayed with score bar and color-coded status
- Diagnosis auto-saved to history
- Mock AI available during development

### F3 — Diagnostic History
- Calendar view on diagnosis page:
  days with diagnoses highlighted in different color
  click on day → see diagnoses for that day
- List view: paginated, sorted by date desc
- Detail view: full report, image, date, score
- Filter by date range
- Filter by status (sain/malade)

### F4 — Personal Dashboard
- Total analyses count (KPI card)
- % Sain / % Malade (KPI cards)
- Most frequent disease detected (KPI card)
- Last analysis date (KPI card)
- Pie chart: disease distribution
- Line chart: analyses per month (last 6 months)
- Bar chart: health score evolution
- Pull to refresh

### F5 — Weather & Smart Notifications
- Current weather for user GPS location
- Temperature, humidity, precipitation, description
- Risk level indicator (green/orange/red)
- Risk rules:
  humidity > 75% → Risque Oeil de paon
  humidity > 85% → Risque élevé Oeil de paon
  temp < 5°C     → Risque gel
  humidity < 30% → Risque sécheresse
- Smart notifications via FCM:
  sent every 6h by cron job
  only if user has fcmToken and notificationsEnabled
  message includes specific risk and advice
- Notification history in app

### F6 — Library (Frontend only — static content)
- Section: Types d'oliviers
  article per variety (Chemlali, Chetoui, Picholine...)
  risks specific to each variety
  care tips per variety
- Section: Produits de traitement
  list of approved products
  usage instructions
  dosage information
- Section: Maladies & Ravageurs
  detailed disease cards (images, symptoms, treatment)
- Section: Conseils Saisonniers
  tips per season (spring, summer, autumn, winter)
- Search across all library content
- All content in FR and EN

### F7 — Internationalisation (i18n)
- Languages: French (default) + English
- Language switcher in settings
- All UI strings in ARB files
- Date formats localized
- flutter_localizations package

---

## 4. TECH STACK

| Layer            | Technology                    |
|------------------|-------------------------------|
| Mobile App       | Flutter (Dart)                |
| Web Admin Panel  | Flutter Web                   |
| Backend API      | Node.js + Express             |
| Database         | MongoDB Atlas (Mongoose)      |
| Image Storage    | Cloudinary                    |
| Weather          | OpenWeatherMap API            |
| Push Notifs      | Firebase Cloud Messaging      |
| AI Microservice  | Python + FastAPI (separate)   |
| AI Model         | TensorFlow + MobileNetV2      |
| Deployment       | Render (free tier)            |
| i18n             | flutter_localizations + intl  |

---

## 5. ARCHITECTURE

```
[Visitor/Farmer]          [Admin/BI Analyst]
Flutter Mobile App   ←→   Flutter Web Admin
        ↕                         ↕
   Node/Express API (port 5000)
        ↕              ↕              ↕
  MongoDB Atlas    Cloudinary    FastAPI /predict
                                 (AI microservice)
        ↕
  Firebase FCM (notifications)
  OpenWeatherMap (weather)
```

---

## 6. MONGODB MODELS

### User (Farmers + Visitors pending)
```
{
  nom: String (required),
  email: String (required, unique),
  passwordHash: String (required),
  phone: String,
  region: String,
  avatar: String (Cloudinary URL),
  role: String (enum: visiteur, agriculteur) default: visiteur,
  status: String (enum: pending, approved, disapproved) default: pending,
  isEmailVerified: Boolean default: false,
  emailVerificationToken: String,
  emailVerificationExpires: Date,
  resetPasswordToken: String,
  resetPasswordExpires: Date,
  fcmToken: String,
  notificationsEnabled: Boolean default: true,
  weatherAlertsEnabled: Boolean default: true,
  language: String (enum: fr, en) default: fr,
  lastLogin: Date,
  timestamps: true
}
```

### InternalUser (Admin + BI Analyst)
```
{
  nom: String (required),
  email: String (required, unique),
  passwordHash: String (required),
  role: String (enum: administrateur, analyste_bi),
  isActive: Boolean default: true,
  createdBy: ObjectId (ref: InternalUser),
  timestamps: true
}
```

### Role (Dynamic roles managed by admin)
```
{
  nom: String (required, unique),
  description: String,
  permissions: [String],
  isActive: Boolean default: true,
  timestamps: true
}
```

### Diagnosis
```
{
  userId: ObjectId (ref: User, required),
  treeId: ObjectId (ref: Tree, optional),
  imageUrl: String (required, Cloudinary URL),
  classe: String (enum: saine, oeil_de_paon, cochenille),
  score: Number (0-100),
  fiabilite: String (enum: Faible, Moyenne, Elevee),
  rapport: {
    titre: String,
    statut: String (enum: SAIN, MALADE),
    description: String,
    conseils: String
  },
  analysedAt: Date default: now,
  timestamps: true
}
```

### Tree
```
{
  userId: ObjectId (ref: User, required),
  nom: String (required),
  variety: String,
  location: {
    type: { type: String, default: Point },
    coordinates: [Number] [longitude, latitude]
  },
  lastStatus: String (enum: saine, malade, unknown) default: unknown,
  lastCheck: Date,
  timestamps: true
}
INDEX: 2dsphere on location
```

### Notification
```
{
  userId: ObjectId (ref: User, required),
  type: String (enum: weather_alert, system, diagnostic),
  title: String,
  body: String,
  data: Mixed,
  isRead: Boolean default: false,
  sentAt: Date default: now,
  timestamps: true
}
```

### EmailVerification (embedded in User — no separate collection needed)

### PasswordReset (embedded in User — no separate collection needed)

---

## 7. ALL API ENDPOINTS

### Public (no auth)
```
POST   /api/auth/register              → create user (status: pending)
POST   /api/auth/login                 → farmer login
POST   /api/auth/verify-email          → verify email token
POST   /api/auth/resend-verification   → resend verification email
POST   /api/auth/forgot-password       → send reset link
POST   /api/auth/reset-password        → reset with token
GET    /api/library/olivetypes         → public olive types list
GET    /api/library/diseases           → public diseases list
GET    /api/library/products           → public products list
GET    /api/library/seasonal           → public seasonal tips
```

### Farmer Protected (JWT required + status: approved)
```
GET    /api/auth/me                    → get current user profile
PUT    /api/auth/profile               → update profile info
PUT    /api/auth/change-password       → change password
PUT    /api/auth/fcm-token             → update FCM token
PUT    /api/auth/preferences           → update notification prefs
POST   /api/diagnosis                  → create diagnosis
GET    /api/diagnosis/history          → paginated history
GET    /api/diagnosis/calendar         → diagnoses grouped by date
GET    /api/diagnosis/:id              → single diagnosis detail
GET    /api/dashboard                  → personal stats + charts data
GET    /api/weather                    → weather + risk for user location
GET    /api/notifications              → notification history
PUT    /api/notifications/:id/read     → mark as read
POST   /api/trees                      → add tree
GET    /api/trees                      → list user trees
PUT    /api/trees/:id                  → update tree
DELETE /api/trees/:id                  → delete tree
```

### Admin Auth
```
POST   /api/admin/auth/login           → internal user login
POST   /api/admin/auth/logout          → logout + invalidate token
GET    /api/admin/auth/me              → get admin profile
```

### Admin — Farmers Management (administrateur only)
```
GET    /api/admin/farmers              → list all farmers (paginated + search)
GET    /api/admin/farmers/:id          → farmer detail + their stats
PUT    /api/admin/farmers/:id/approve  → approve farmer account
PUT    /api/admin/farmers/:id/disapprove → disapprove account
DELETE /api/admin/farmers/:id          → delete farmer
```

### Admin — Internal Users (administrateur only)
```
GET    /api/admin/users                → list internal users
POST   /api/admin/users                → create internal user
PUT    /api/admin/users/:id            → update internal user
PUT    /api/admin/users/:id/role       → change role
DELETE /api/admin/users/:id            → deactivate
```

### Admin — Roles (administrateur only)
```
GET    /api/admin/roles                → list all roles
POST   /api/admin/roles                → create role
PUT    /api/admin/roles/:id            → update role
DELETE /api/admin/roles/:id            → delete role
```

### Admin — Analytics
```
GET    /api/admin/stats                → platform overview stats
GET    /api/admin/stats/farmers        → farmer registration trend
GET    /api/admin/stats/diagnoses      → diagnosis trend
GET    /api/admin/stats/diseases       → disease distribution
```

### BI Analyst — Dashboard
```
GET    /api/bi/dashboard               → BI dashboard data
PUT    /api/bi/dashboard               → update BI dashboard config
```

---

## 8. FLUTTER APP PAGES

### Public Pages (no auth required)
```
SplashScreen         → logo 2s → check auth → redirect
MarketingPage        → landing page for visitors
  sections: hero, features, how it works, CTA register
RegisterScreen       → registration form
LoginScreen          → email + password
EmailVerifyScreen    → check your email message + resend
ForgotPasswordScreen → enter email
ResetPasswordScreen  → new password form
LibraryScreen        → public library (readonly)
  OliveTypesSection
  DiseasesSection
  ProductsSection
  SeasonalTipsSection
```

### Farmer Protected Pages
```
HomeScreen           → BottomNav hub
DiagnosisScreen      → camera/gallery + calendar view + result
HistoryScreen        → list view of all diagnoses
DiagnosisDetailScreen → full report detail
DashboardScreen      → personal KPIs + charts
WeatherScreen        → weather + risk indicator
NotificationsScreen  → notification history
ProfileScreen        → personal info + preferences + language
ChangePasswordScreen → change password form
MapScreen            → olive tree map (GPS markers)
```

### Admin Web Pages (Flutter Web)
```
AdminLoginScreen     → internal user login
AdminShell           → sidebar + content layout
AdminDashboardScreen → analytics overview:
  total farmers, new this month, pending approvals,
  total diagnoses, disease distribution chart,
  registration trend chart, active users
FarmersScreen        → list + search + approve/disapprove
FarmerDetailScreen   → farmer profile + their diagnoses
InternalUsersScreen  → CRUD internal users
RolesScreen          → CRUD roles + permissions
BIDashboardScreen    → BI analyst section (embed/display BI dashboard)
AdminSettingsScreen  → platform settings
```

---

## 9. FLUTTER PACKAGES

```yaml
dependencies:
  # HTTP & Auth
  dio: ^5.3.0
  flutter_secure_storage: ^9.0.0

  # Navigation
  go_router: ^12.0.0

  # State Management
  provider: ^6.1.0

  # Image
  image_picker: ^1.0.4
  cached_network_image: ^3.3.0

  # Charts
  fl_chart: ^0.65.0

  # Map
  flutter_map: ^6.0.0
  geolocator: ^10.0.0
  latlong2: ^0.9.0

  # Notifications
  flutter_local_notifications: ^16.0.0
  firebase_messaging: ^14.7.0
  firebase_core: ^2.24.0

  # i18n
  flutter_localizations:
    sdk: flutter
  intl: ^0.18.0

  # UI
  shimmer: ^3.0.0
  lottie: ^2.7.0
  table_calendar: ^3.0.9

  # Utils
  image_cropper: ^5.0.0
  permission_handler: ^11.0.0
  url_launcher: ^6.2.0
  share_plus: ^7.2.0
```

---

## 10. DESIGN SYSTEM

```
App Name     : OliveCare
Primary      : #1B4332  (dark olive green)
Secondary    : #2D6A4F  (medium olive)
Accent       : #52B788  (light green)
Background   : #F1F5F0  (off white)
Surface      : #FFFFFF
Danger       : #E63946  (red — sick/alert)
Warning      : #F4A261  (orange — moderate risk)
Success      : #52B788  (green — healthy)
Info         : #457B9D  (blue — info)
TextPrimary  : #1A1A1A
TextSecondary: #6B7280
Border       : #CDD4C6

Typography   : Roboto (default Flutter)
Border radius: 12px standard, 8px small, 20px cards
Shadows      : subtle (0 2px 8px rgba(0,0,0,0.08))
```

---

## 11. AI INTEGRATION POINT

AI microservice built separately by teammate.

```
Endpoint: POST http://AI_SERVICE_URL/predict
Body: multipart/form-data { file: image.jpg }

Response:
{
  "classe": "oeil_de_paon",
  "score": 92.0,
  "fiabilite": "Elevee",
  "rapport": {
    "titre": "Oeil de paon détecté",
    "statut": "MALADE",
    "description": "Maladie fongique identifiée.",
    "conseils": "Appliquez un fongicide cuivrique."
  }
}

Classes: saine | oeil_de_paon | cochenille
```

Use getMockAIResponse() until real URL available.
AI_SERVICE_URL in .env — never hardcode.

---

## 12. ENVIRONMENT VARIABLES

```
# Database
MONGO_URI=mongodb+srv://...

# Auth
JWT_SECRET=olivecare_secret_key_2024
JWT_EXPIRES_IN=30d
REFRESH_TOKEN_SECRET=olivecare_refresh_secret

# Cloudinary
CLOUDINARY_NAME=xxx
CLOUDINARY_API_KEY=xxx
CLOUDINARY_API_SECRET=xxx

# Email (for verification + reset)
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=noreply@olivecare.com
EMAIL_PASS=xxx
EMAIL_FROM=OliveCare <noreply@olivecare.com>

# External APIs
OPENWEATHER_API_KEY=xxx
AI_SERVICE_URL=http://localhost:8000/predict

# Firebase
FIREBASE_SERVICE_ACCOUNT=xxx (JSON stringified)

# App
PORT=5000
NODE_ENV=development
FRONTEND_URL=http://localhost:3000
```

---

## 13. DELIVERY LAYERS

```
Layer 1 — MVP (Week 1-2)
  Backend: Auth + Email verification + Diagnosis + History
  Flutter: Marketing page + Register + Login + Diagnosis + History

Layer 2 — Enriched (Week 3-4)
  Backend: Dashboard + Weather + Notifications + Admin farmers
  Flutter: Dashboard + Weather + Admin panel basic

Layer 3 — Complete (Week 5-6)
  Backend: Roles + Internal users + BI section + Trees
  Flutter: Library + Map + Profile + Admin full + i18n

Layer 4 — Polish (Week 7-8)
  AI real integration + Tests + Deployment + PFE report
```

---

## 14. CURRENT PROGRESS
[UPDATE EVERY DAY]
- ⬜ Phase 0: Setup & preparation
- ⬜ B1: Project structure
- ⬜ B2: Auth + Email verification
- ⬜ B3: Diagnosis endpoint
- ⬜ B4: History + Dashboard
- ⬜ B5: Weather + Notifications
- ⬜ B6: Admin backend
- ⬜ F1: Flutter setup + i18n
- ⬜ F2: Marketing page + Auth screens
- ⬜ F3: Diagnosis screen + Calendar
- ⬜ F4: History + Dashboard
- ⬜ F5: Weather screen
- ⬜ F6: Library (static)
- ⬜ F7: Admin web panel
- ⬜ F8: AI integration
