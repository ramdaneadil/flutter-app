# OliveCare — Claude Code Prompts
# Ready-to-use prompts for every block of the project
# Copy-paste directly into Claude Code terminal

---

## HOW TO START EVERY SESSION

```
Read PROJECT_BRIEF.md and HANDOFF.md carefully.
PROJECT_BRIEF.md = full project specifications.
HANDOFF.md = exact current state and where we stopped.
Do NOT redo anything already marked complete in HANDOFF.md.
Start at the task described under "Next Session — First Task".
```

---

---

# BLOCK 1 — BACKEND SETUP
# Estimated: 2h

```
Read PROJECT_BRIEF.md.

Setup the complete Express backend project from scratch:

1. Run npm init with these scripts:
   "start": "node server.js"
   "dev": "nodemon server.js"

2. Install all dependencies:
   npm install express mongoose dotenv bcryptjs jsonwebtoken
   axios multer cloudinary node-cron firebase-admin
   cors express-async-errors form-data nodemailer
   crypto

3. Install devDependencies:
   npm install --save-dev nodemon

4. Create this exact folder structure:
   config/
     db.js
     cloudinary.js
     email.js
   models/
     User.js
     InternalUser.js
     Role.js
     Diagnosis.js
     Tree.js
     Notification.js
   routes/
     auth.js
     diagnosis.js
     weather.js
     dashboard.js
     trees.js
     notifications.js
     library.js
     admin/
       auth.js
       farmers.js
       users.js
       roles.js
       stats.js
       bi.js
   controllers/
     authController.js
     diagnosisController.js
     weatherController.js
     dashboardController.js
     treesController.js
     notificationsController.js
     libraryController.js
     admin/
       authController.js
       farmersController.js
       usersController.js
       rolesController.js
       statsController.js
       biController.js
   middlewares/
     auth.js
     adminAuth.js
     upload.js
   utils/
     mockAI.js
     sendEmail.js
     generateToken.js
   .env
   .env.example
   .gitignore
   server.js

5. Create config/db.js connecting mongoose to MONGO_URI from .env
6. Create config/cloudinary.js with cloudinary v2 config
7. Create config/email.js with nodemailer transporter using EMAIL_* vars

8. Create utils/mockAI.js:
   module.exports = () => ({
     classe: "oeil_de_paon",
     score: 88.5,
     fiabilite: "Elevee",
     rapport: {
       titre: "Oeil de paon détecté",
       statut: "MALADE",
       description: "Maladie fongique identifiée sur la feuille.",
       conseils: "Appliquez un fongicide cuivrique et retirez les feuilles infectées."
     }
   })

9. Create utils/generateToken.js:
   generateEmailToken() → crypto random 32 bytes hex
   generateJWT(userId, secret, expiresIn) → jwt.sign

10. Create server.js:
    - loads dotenv
    - connects DB
    - applies cors, express.json()
    - mounts all routes
    - starts server on PORT

11. Create .gitignore (node_modules, .env)
12. Create .env.example with all keys from PROJECT_BRIEF.md (no real values)

Verify: npm run dev shows "MongoDB connecté" with no errors.
```

---

# BLOCK 2 — AUTHENTICATION BACKEND
# Estimated: 4h

```
Read PROJECT_BRIEF.md. Block 1 is complete.

Build complete authentication system:

MODELS:
1. models/User.js with ALL fields from PROJECT_BRIEF.md section 6:
   - nom, email, passwordHash, phone, region, avatar
   - role: enum [visiteur, agriculteur] default: visiteur
   - status: enum [pending, approved, disapproved] default: pending
   - isEmailVerified: Boolean default: false
   - emailVerificationToken: String
   - emailVerificationExpires: Date
   - resetPasswordToken: String
   - resetPasswordExpires: Date
   - fcmToken, notificationsEnabled, weatherAlertsEnabled
   - language: enum [fr, en] default: fr
   - lastLogin: Date
   - timestamps: true

2. models/InternalUser.js:
   - nom, email, passwordHash
   - role: enum [administrateur, analyste_bi]
   - isActive: Boolean default: true
   - createdBy: ObjectId ref InternalUser
   - timestamps: true

CONTROLLERS — controllers/authController.js:

3. register(req, res):
   - Validate: nom, email, password, phone, region required
   - Password rules: min 8 chars, 1 uppercase, 1 number, 1 special char
   - Check email not already used
   - Hash password with bcrypt (10 rounds)
   - Generate emailVerificationToken (use generateToken.js)
   - Set emailVerificationExpires to now + 24h
   - Create User with status: pending, isEmailVerified: false
   - Send verification email (use sendEmail.js):
     subject: "Vérifiez votre email OliveCare"
     link: FRONTEND_URL/verify-email?token=TOKEN
   - Return: { message: "Compte créé. Vérifiez votre email." }

4. verifyEmail(req, res):
   - Receive token from query or body
   - Find user where emailVerificationToken = token
     AND emailVerificationExpires > now
   - If not found: return 400 "Token invalide ou expiré"
   - Set isEmailVerified: true
   - Clear emailVerificationToken and emailVerificationExpires
   - Return: { message: "Email vérifié. En attente d'approbation." }

5. resendVerification(req, res):
   - Find user by email
   - If already verified: return 400
   - Generate new token + expiry
   - Send email again
   - Return: { message: "Email de vérification renvoyé." }

6. login(req, res):
   - Find user by email
   - If not found: 404
   - Check bcrypt compare
   - If not verified: return 401 "Vérifiez votre email"
   - If status pending: return 401 "En attente d'approbation"
   - If status disapproved: return 401 "Compte désapprouvé"
   - Generate JWT (JWT_SECRET, JWT_EXPIRES_IN)
   - Update lastLogin
   - Return: { token, user: { id, nom, email, role, status } }

7. forgotPassword(req, res):
   - Find user by email (don't reveal if not found — security)
   - Generate resetPasswordToken + expires (1 hour)
   - Save to user
   - Send reset email with link: FRONTEND_URL/reset-password?token=TOKEN
   - Return: { message: "Si cet email existe, un lien a été envoyé." }

8. resetPassword(req, res):
   - Find user where resetPasswordToken = token AND expires > now
   - If not found: 400
   - Validate new password rules
   - Hash new password
   - Clear resetPasswordToken and expires
   - Return: { message: "Mot de passe réinitialisé." }

9. getMe(req, res): [protected]
   - Return current user (exclude passwordHash)

10. updateProfile(req, res): [protected]
    - Allow update: nom, phone, region, avatar (Cloudinary URL)
    - If avatar file sent: upload to Cloudinary first
    - Return updated user

11. changePassword(req, res): [protected]
    - Verify current password
    - Validate new password rules
    - Hash and save
    - Return success

12. updateFCMToken(req, res): [protected]
    - Update fcmToken field

13. updatePreferences(req, res): [protected]
    - Update notificationsEnabled, weatherAlertsEnabled, language

MIDDLEWARES:
14. middlewares/auth.js:
    - Read Authorization Bearer token
    - Verify JWT
    - Find user by decoded.userId
    - Check user.status === approved
    - Inject req.userId and req.user
    - Return 401 if any check fails

15. utils/sendEmail.js:
    - Nodemailer with EMAIL_* config from .env
    - sendEmail({ to, subject, html }) function
    - Simple HTML template with OliveCare branding

ROUTES — routes/auth.js:
POST /register
POST /login
POST /verify-email
POST /resend-verification
POST /forgot-password
POST /reset-password
GET  /me [auth middleware]
PUT  /profile [auth middleware]
PUT  /change-password [auth middleware]
PUT  /fcm-token [auth middleware]
PUT  /preferences [auth middleware]

Mount in server.js: app.use('/api/auth', authRouter)

SEED:
16. Create seed.js:
    Creates first InternalUser:
    nom: "Super Admin"
    email: admin@olivecare.com
    password: Admin123!
    role: administrateur
    Run: node seed.js

Test on Postman:
- POST /api/auth/register → 200 + verification email sent
- POST /api/auth/verify-email with token → email verified
- POST /api/auth/login before approval → 401 pending
- After admin approves → login returns token
- POST /api/auth/forgot-password → reset email sent
- GET /api/auth/me with token → user profile
```

---

# BLOCK 3 — DIAGNOSIS BACKEND
# Estimated: 3h

```
Read PROJECT_BRIEF.md. Blocks 1 and 2 complete.

Build the diagnosis system:

MODEL — models/Diagnosis.js:
All fields from PROJECT_BRIEF.md section 6.
analysedAt: Date default: Date.now

MIDDLEWARE — middlewares/upload.js:
- multer with diskStorage (tmp folder)
- Accept images only: jpeg, jpg, png, webp
- Max size: 5MB
- Field name: "image"

CONTROLLER — controllers/diagnosisController.js:

1. createDiagnosis(req, res): [protected]
   a. Check image file exists in req.file
   b. Upload to Cloudinary:
      folder: "olivecare/diagnostics"
      resource_type: "image"
      Save the secure_url
   c. Delete temp file: fs.unlinkSync(req.file.path)
   d. Call AI service:
      --- MOCK (use this now) ---
      const aiResult = getMockAIResponse()
      --- REAL (uncomment when AI ready) ---
      // const formData = new FormData()
      // formData.append('file', fs.createReadStream(imagePath))
      // const response = await axios.post(process.env.AI_SERVICE_URL, formData, {
      //   headers: formData.getHeaders(),
      //   timeout: 30000
      // })
      // const aiResult = response.data
   e. Create Diagnosis document in MongoDB
   f. If req.body.treeId exists: update Tree.lastStatus + lastCheck
   g. Return full diagnosis object

2. getHistory(req, res): [protected]
   - page: query param default 1
   - limit: query param default 10
   - filter: status query param (saine/malade/all)
   - Find by userId, apply filter if provided
   - Sort createdAt desc
   - Return: { diagnoses, total, page, totalPages }

3. getCalendarData(req, res): [protected]
   - month: query param (1-12) default current month
   - year: query param default current year
   - Find all diagnoses for userId in that month/year
   - Group by day: { "2024-03-15": [diagnosis1, diagnosis2] }
   - Return object with dates as keys

4. getDiagnosisById(req, res): [protected]
   - Find diagnosis by id where userId matches
   - Return full diagnosis or 404

ROUTES — routes/diagnosis.js:
POST /          → auth + upload.single('image') + createDiagnosis
GET  /history   → auth + getHistory
GET  /calendar  → auth + getCalendarData
GET  /:id       → auth + getDiagnosisById

Mount: app.use('/api/diagnosis', diagnosisRouter)

Test:
- POST /api/diagnosis with image file → full diagnosis returned
- Image exists on Cloudinary dashboard
- Diagnosis saved in Atlas
- GET /api/diagnosis/history → paginated list
- GET /api/diagnosis/calendar?month=3&year=2024 → grouped by day
- GET /api/diagnosis/:id → single diagnosis
```

---

# BLOCK 4 — DASHBOARD + WEATHER + NOTIFICATIONS
# Estimated: 4h

```
Read PROJECT_BRIEF.md. Blocks 1-3 complete.

Build dashboard, weather and notifications:

--- DASHBOARD ---

CONTROLLER — controllers/dashboardController.js:
getDashboard(req, res): [protected]
Use MongoDB aggregation pipeline for userId:
1. totalAnalyses: count all diagnoses
2. totalSains: count where classe === "saine"
3. totalMalades: totalAnalyses - totalSains
4. tauxSante: (totalSains/totalAnalyses)*100 rounded
5. dominantDisease: most frequent non-saine classe
6. lastAnalysisDate: most recent diagnosis date
7. monthlyData: last 6 months count:
   [{ month: "Jan", count: 3 }, ...]
8. diseaseDistribution:
   [{ name: "saine", count: 5 }, { name: "oeil_de_paon", count: 3 }]
9. scoreEvolution: last 10 scores with dates

Return all above in one response object.

ROUTE: GET /api/dashboard → auth + getDashboard

--- WEATHER ---

CONTROLLER — controllers/weatherController.js:
getWeather(req, res): [protected]
1. Get lat, lon from query params (required)
2. Call OpenWeatherMap:
   https://api.openweathermap.org/data/2.5/weather
   ?lat=LAT&lon=LON&appid=KEY&units=metric&lang=fr
3. Extract: temp, humidity, description, city, icon
4. Apply risk rules:
   const alertes = []
   if humidity > 85: alertes.push({ niveau: "danger", type: "oeil_de_paon", message: "Humidité très élevée - Risque élevé d'Oeil de paon. Inspectez vos oliviers immédiatement." })
   else if humidity > 75: alertes.push({ niveau: "warning", type: "oeil_de_paon", message: "Humidité élevée - Risque modéré d'Oeil de paon. Surveillez vos oliviers." })
   if temp < 5: alertes.push({ niveau: "warning", type: "gel", message: "Risque de gel. Protégez vos jeunes oliviers." })
   if humidity < 30: alertes.push({ niveau: "info", type: "secheresse", message: "Faible humidité. Pensez à irriguer vos oliviers." })
5. Calculate riskLevel: "faible" | "modere" | "eleve"
   faible: no alertes
   modere: warning alertes only
   eleve: at least one danger
6. Return: { meteo: {...}, alertes, riskLevel }

ROUTE: GET /api/weather → auth + getWeather

--- NOTIFICATIONS ---

MODEL — models/Notification.js: all fields from PROJECT_BRIEF.md

CONTROLLER — controllers/notificationsController.js:
1. getNotifications(req, res): [protected]
   Find all for userId, sorted by sentAt desc
   Paginated

2. markAsRead(req, res): [protected]
   Update notification isRead to true

ROUTES:
GET /api/notifications → auth + getNotifications
PUT /api/notifications/:id/read → auth + markAsRead

--- CRON JOB ---
In server.js after DB connection:
- node-cron schedule every 6 hours: '0 */6 * * *'
- Find all users where:
  notificationsEnabled: true
  weatherAlertsEnabled: true
  fcmToken: exists (not null)
  status: approved
- For each user with location:
  call OpenWeatherMap
  apply risk rules
  if alertes.length > 0:
    send FCM notification via firebase-admin
    save Notification to DB
- Log results

Test:
- GET /api/dashboard after 5+ diagnoses → correct stats
- GET /api/weather?lat=36.8&lon=10.1 → weather + risk
- GET /api/notifications → empty array (no notifs yet)
- Trigger cron manually to test FCM
```

---

# BLOCK 5 — ADMIN BACKEND
# Estimated: 4h

```
Read PROJECT_BRIEF.md. Blocks 1-4 complete.

Build complete admin backend:

--- ADMIN AUTH ---

MIDDLEWARE — middlewares/adminAuth.js:
1. verifyAdmin(req, res, next):
   Read Bearer token
   Verify with JWT_SECRET
   Find InternalUser by decoded.id
   Check isActive: true
   Inject req.admin
   Return 401/403 if fails

2. requireRole(roles): middleware factory
   Check req.admin.role is in roles array
   Return 403 if not

CONTROLLER — controllers/admin/authController.js:
1. login: find InternalUser, bcrypt compare, return JWT
2. getMe: return req.admin profile

ROUTES — routes/admin/auth.js:
POST /login
GET  /me → verifyAdmin

--- FARMERS MANAGEMENT ---

CONTROLLER — controllers/admin/farmersController.js:
1. getFarmers(req, res):
   Query params: page, limit, search, status filter
   Search by nom or email (regex)
   Return paginated list + total

2. getFarmerById(req, res):
   User detail + their last 5 diagnoses
   Total diagnoses count

3. approveFarmer(req, res):
   Set status: approved
   Send approval email to farmer

4. disapproveFarmer(req, res):
   Set status: disapproved
   Send disapproval email

5. deleteFarmer(req, res):
   Delete user + their diagnoses

ROUTES — routes/admin/farmers.js:
All require verifyAdmin + requireRole(['administrateur'])
GET    /
GET    /:id
PUT    /:id/approve
PUT    /:id/disapprove
DELETE /:id

--- INTERNAL USERS ---

CONTROLLER — controllers/admin/usersController.js:
Full CRUD for InternalUser
createUser: hash password, set createdBy: req.admin._id
updateUser: update nom, email, isActive
changeRole: update role
deleteUser: set isActive false (soft delete)

ROUTES — routes/admin/users.js:
All require verifyAdmin + requireRole(['administrateur'])
GET    /
POST   /
PUT    /:id
PUT    /:id/role
DELETE /:id

--- ROLES MANAGEMENT ---

MODEL — models/Role.js already created
CONTROLLER — controllers/admin/rolesController.js:
Full CRUD for Role model

ROUTES — routes/admin/roles.js:
All require verifyAdmin + requireRole(['administrateur'])
GET    /
POST   /
PUT    /:id
DELETE /:id

--- ADMIN STATS ---

CONTROLLER — controllers/admin/statsController.js:
getStats(req, res): [verifyAdmin]
1. totalFarmers: count Users where role: agriculteur
2. newFarmersThisMonth: count Users created this month
3. pendingApprovals: count Users where status: pending
4. totalDiagnoses: count all Diagnosis
5. diseaseDistribution: aggregate Diagnosis by classe
6. registrationTrend: last 6 months new farmer count
7. activeFarmers: users with diagnosis in last 30 days

ROUTE: GET /api/admin/stats → verifyAdmin

--- BI DASHBOARD ---

CONTROLLER — controllers/admin/biController.js:
getBIDashboard(req, res): [verifyAdmin + requireRole(['analyste_bi', 'administrateur'])]
updateBIDashboard(req, res): same roles

For now store BI config as JSON in a simple Config collection
GET returns the stored config
PUT updates it

ROUTES — routes/admin/bi.js:
GET /  → verifyAdmin + requireRole bi or admin
PUT /  → verifyAdmin + requireRole bi or admin

--- MOUNT ALL ADMIN ROUTES in server.js ---
app.use('/api/admin/auth', adminAuthRouter)
app.use('/api/admin/farmers', adminFarmersRouter)
app.use('/api/admin/users', adminUsersRouter)
app.use('/api/admin/roles', adminRolesRouter)
app.use('/api/admin/stats', adminStatsRouter)
app.use('/api/admin/bi', adminBiRouter)

Test:
- POST /api/admin/auth/login with seeded admin → token
- GET /api/admin/farmers → list
- PUT /api/admin/farmers/:id/approve → status changes
- GET /api/admin/stats → numbers correct
- GET /api/admin/users → internal users list
```

---

# BLOCK 6 — FLUTTER SETUP + i18n
# Estimated: 3h

```
Read PROJECT_BRIEF.md.

Setup Flutter project with complete architecture:

1. Create Flutter project (if not exists):
   flutter create olivecare_app
   cd olivecare_app

2. Add all packages to pubspec.yaml from PROJECT_BRIEF.md section 9.
   Run: flutter pub get

3. Enable Flutter Web:
   flutter create --platforms web .

4. Create this folder structure under lib/:
   config/
     api.dart        ← base URL + dio instance
     colors.dart     ← all colors from PROJECT_BRIEF.md
     routes.dart     ← GoRouter configuration
     strings.dart    ← app name and constants
   l10n/
     app_en.arb      ← English strings
     app_fr.arb      ← French strings
   models/
     user_model.dart
     diagnosis_model.dart
     weather_model.dart
     notification_model.dart
   services/
     auth_service.dart
     diagnosis_service.dart
     weather_service.dart
     dashboard_service.dart
     notification_service.dart
   providers/
     auth_provider.dart
     language_provider.dart
   screens/
     public/
       splash_screen.dart
       marketing_screen.dart
       login_screen.dart
       register_screen.dart
       email_verify_screen.dart
       forgot_password_screen.dart
       reset_password_screen.dart
       library_screen.dart
     farmer/
       home_screen.dart
       diagnosis_screen.dart
       history_screen.dart
       diagnosis_detail_screen.dart
       dashboard_screen.dart
       weather_screen.dart
       notifications_screen.dart
       profile_screen.dart
       change_password_screen.dart
       map_screen.dart
     admin/
       admin_login_screen.dart
       admin_shell.dart
       admin_dashboard_screen.dart
       farmers_screen.dart
       farmer_detail_screen.dart
       internal_users_screen.dart
       roles_screen.dart
       bi_dashboard_screen.dart
   widgets/
     common/
       olive_button.dart       ← reusable primary button
       olive_text_field.dart   ← reusable input field
       loading_widget.dart     ← circular + shimmer
       error_widget.dart       ← error message display
       status_badge.dart       ← SAIN/MALADE badge
     diagnosis/
       diagnosis_card.dart
       score_bar.dart
       calendar_widget.dart    ← table_calendar wrapper
     dashboard/
       kpi_card.dart
       chart_card.dart
     admin/
       sidebar_widget.dart

5. Create lib/config/colors.dart:
   All colors from PROJECT_BRIEF.md as static const Color values.

6. Create lib/config/api.dart:
   const String baseUrl = 'https://YOUR_RENDER_URL/api';
   Dio getDio() with interceptor reading JWT from secure_storage
   adding Authorization Bearer header automatically.
   Handle 401 → clear token → redirect to login.

7. Create l10n/app_fr.arb and l10n/app_en.arb:
   Include all key strings:
   {
     "appName": "OliveCare",
     "login": "Connexion",
     "register": "Créer un compte",
     "email": "Email",
     "password": "Mot de passe",
     "diagnosis": "Diagnostic",
     "history": "Historique",
     "dashboard": "Tableau de bord",
     "weather": "Météo",
     "library": "Bibliothèque",
     "profile": "Profil",
     "logout": "Déconnexion",
     "healthy": "Sain",
     "sick": "Malade",
     "analysing": "Analyse en cours...",
     "takePhoto": "Prendre une photo",
     "fromGallery": "Depuis la galerie",
     "analyse": "Analyser",
     ... (add all strings you need)
   }

8. Update pubspec.yaml to add l10n configuration:
   flutter:
     generate: true

9. Create l10n.yaml file in project root.

10. Create lib/providers/language_provider.dart:
    ChangeNotifier managing current locale (fr or en)
    saveLanguage() to secure_storage
    loadLanguage() on startup

11. Create lib/config/routes.dart:
    GoRouter with all routes from PROJECT_BRIEF.md section 8.
    Redirect logic:
      if no token → /marketing
      if token but pending → /email-verify
      if token and approved → /home
    Admin routes: /admin/* redirect to /admin/login if no admin token

12. Update main.dart:
    MultiProvider with auth_provider + language_provider
    MaterialApp.router with GoRouter
    localizationsDelegates + supportedLocales

Verify: flutter run → app launches on emulator
        flutter run -d chrome → web version launches
```

---

# BLOCK 7 — FLUTTER PUBLIC SCREENS
# Estimated: 4h

```
Read PROJECT_BRIEF.md. Flutter setup complete.

Build all public screens (no auth required):

--- SPLASH SCREEN ---
screens/public/splash_screen.dart:
- Show OliveCare logo centered on primary color background
- Animated logo (scale + fade in)
- After 2 seconds:
  check token in secure_storage
  if exists → navigate to /home
  else → navigate to /marketing

--- MARKETING PAGE ---
screens/public/marketing_screen.dart:
This is what Visiteurs see. Make it look professional.
Sections (scrollable):
1. Hero section:
   Background: olive green gradient
   OliveCare logo + tagline: "Protégez vos oliviers avec l'IA"
   Two CTA buttons: [Créer un compte] [Se connecter]
   Small olive leaf illustration or icon

2. Features section (3 cards horizontal):
   🔬 Diagnostic IA — Analysez une feuille en secondes
   📊 Tableau de bord — Suivez la santé de vos oliviers
   🌤️ Alertes météo — Anticipez les risques climatiques

3. How it works section (3 steps):
   1. Prenez une photo de la feuille
   2. L'IA analyse et détecte la maladie
   3. Recevez le rapport et les conseils

4. CTA section:
   "Rejoignez des milliers d'agriculteurs"
   [Créer mon compte gratuit] button → /register

5. Footer: OliveCare © 2024 | FR/EN toggle button

All text from l10n ARB files.

--- LOGIN SCREEN ---
screens/public/login_screen.dart:
- OliveCare logo at top
- Title from l10n
- Email field (olive_text_field.dart)
- Password field with show/hide toggle
- [Se connecter] button (olive_button.dart)
- "Mot de passe oublié ?" link → /forgot-password
- "Pas de compte ? Créer un compte" link → /register
- Show loading state while API calls
- Show error snackbar if login fails
- Call auth_service.login()
- On success: save token, navigate to /home

--- REGISTER SCREEN ---
screens/public/register_screen.dart:
- Back button to marketing
- Title: "Créer un compte"
- Fields: nom, email, phone, region (dropdown), password, confirm password
- Password strength indicator (real-time):
  shows rules: 8 chars ✓, uppercase ✓, number ✓, special char ✓
- [Créer mon compte] button
- Terms text: "En créant un compte vous acceptez nos conditions"
- Call auth_service.register()
- On success: navigate to /email-verify with email shown

--- EMAIL VERIFY SCREEN ---
screens/public/email_verify_screen.dart:
- Icon: email envelope animation (lottie or simple)
- Title: "Vérifiez votre email"
- Body: "Nous avons envoyé un lien à {email}"
- [Renvoyer l'email] button with 60s cooldown timer
- Info: "Une fois vérifié, un admin approuvera votre compte"
- Back to login link

--- FORGOT PASSWORD SCREEN ---
screens/public/forgot_password_screen.dart:
- Email field
- [Envoyer le lien] button
- On success: show "Si cet email existe, un lien a été envoyé"

--- RESET PASSWORD SCREEN ---
screens/public/reset_password_screen.dart:
- Reads token from URL query params (?token=xxx)
- New password + confirm password fields
- Password strength indicator
- [Réinitialiser] button
- On success → navigate to /login with success message

--- LIBRARY SCREEN (PUBLIC) ---
screens/public/library_screen.dart:
Static content — no API needed for now.
TabBar with 4 tabs:
1. Types d'oliviers:
   Cards for: Chemlali, Chetoui, Picholine, Arbequina
   Each card: name, image placeholder, short description
   Tap → LibraryDetailScreen with full article

2. Maladies:
   Cards for: Oeil de paon, Cochenille, Verticilliose, Anthracnose
   Each: name, symptoms, treatment summary

3. Produits:
   List of treatment products
   Each: name, type (fongicide/insecticide), usage

4. Conseils saisonniers:
   4 cards (Printemps, Eté, Automne, Hiver)
   Each with seasonal tips list

Search bar at top that filters across all tabs.
All content in FR/EN via l10n.

Test:
- Marketing page shows correctly on emulator
- Register creates account on backend
- Login works with approved account
- Library shows static content
- Language switch works on marketing page
```

---

# BLOCK 8 — FLUTTER FARMER SCREENS
# Estimated: 6h

```
Read PROJECT_BRIEF.md. Flutter setup + public screens complete.

Build all farmer authenticated screens:

--- HOME SCREEN ---
screens/farmer/home_screen.dart:
BottomNavigationBar with 4 tabs:
  Index 0: DiagnosisScreen
  Index 1: HistoryScreen
  Index 2: DashboardScreen
  Index 3: WeatherScreen
AppBar with:
  OliveCare title
  Notification bell icon → /notifications
  Profile avatar → /profile
Keep state between tabs (IndexedStack).

--- DIAGNOSIS SCREEN ---
screens/farmer/diagnosis_screen.dart:

TOP HALF: Calendar section
- table_calendar widget showing current month
- Load calendar data: GET /api/diagnosis/calendar?month=X&year=Y
- Days with diagnoses: marker dot in accent color (#52B788)
- Selected day shows diagnoses list below calendar
- Default: today selected

BOTTOM HALF: changes based on calendar selection
IF selected day has diagnoses:
  Show list of DiagnosisCard widgets for that day
  Each card: image thumbnail + class + score + date

IF no day selected or no diagnoses on selected day:
  Show analysis CTA:
    Two buttons: [📷 Prendre une photo] [🖼️ Galerie]
    Using image_picker

IMAGE SELECTED STATE:
  Preview image (full width, 250px height, rounded)
  [Analyser cet olivier] primary button
  [Choisir une autre] text button

LOADING STATE:
  Lottie animation or circular progress
  "Analyse en cours..." text
  Cannot navigate away (WillPopScope)

RESULT STATE:
  Image from Cloudinary URL (cached_network_image)
  status_badge.dart (SAIN green / MALADE red)
  Disease name bold large
  score_bar.dart: animated progress bar 0-100%
  Fiabilite chip
  Description text
  Conseils in highlighted olive pale box
  [Nouvelle analyse] button → reset state
  Calendar auto-updates with new dot

--- HISTORY SCREEN ---
screens/farmer/history_screen.dart:
AppBar: "Mes diagnostics"
Filter chips row: Tous | Sains | Malades
ListView.builder with pagination (10 per page)
Each item: DiagnosisHistoryTile
  Left: 70x70 image (cached, rounded corners)
  Center: class name + date formatted
  Right: status_badge (mini version)
  Tap → DiagnosisDetailScreen
Load more on scroll to bottom (infinite scroll).
Empty state: illustration + "Aucun diagnostic" + CTA button.

screens/farmer/diagnosis_detail_screen.dart:
Hero animation from list to detail.
Full image (300px height).
All diagnosis fields displayed.
Share button (share_plus): share diagnosis as text.

--- DASHBOARD SCREEN ---
screens/farmer/dashboard_screen.dart:
Pull to refresh.
Loading: shimmer on all cards.

Row 1 — 2x2 KPI grid (kpi_card.dart):
  Total analyses (blue icon)
  Taux santé % (green icon)
  Malades count (red icon)
  Dernière analyse date (grey icon)

Row 2 — Pie chart (fl_chart):
  Disease distribution
  Legend: color + name + count

Row 3 — Line chart (fl_chart):
  Analyses per month (last 6 months)
  X: month names, Y: count

Row 4 — Bar chart (fl_chart):
  Score evolution (last 10 analyses)

--- WEATHER SCREEN ---
screens/farmer/weather_screen.dart:
On init: request GPS permission, get location, call weather API.
Show loading skeleton while loading.

City name + date at top.
Temperature large (48px bold).
Weather description + icon.
Humidity + precipitation row.

Risk section:
  If riskLevel === "faible": green card, "Conditions favorables"
  If riskLevel === "modere": orange card, show alertes list
  If riskLevel === "eleve": red card, show alertes list with warning icons

Each alerte: icon + message text.
Refresh button in AppBar.

--- NOTIFICATIONS SCREEN ---
screens/farmer/notifications_screen.dart:
List of notifications from GET /api/notifications.
Each item: icon by type + title + body + time ago + read/unread indicator.
Tap → mark as read (PUT /api/notifications/:id/read).
Empty state: "Aucune notification pour le moment".

--- PROFILE SCREEN ---
screens/farmer/profile_screen.dart:
Avatar (circular, tappable to change via image_picker → upload Cloudinary).
Nom, email, phone, region displayed.
[Modifier mes informations] button → edit form modal.
[Changer mon mot de passe] → ChangePasswordScreen.
Language selector: FR | EN toggle.
Notification preferences:
  Switch: Notifications activées
  Switch: Alertes météo
[Déconnexion] button at bottom (clear token → /marketing).

screens/farmer/change_password_screen.dart:
Current password field.
New password field + strength indicator.
Confirm new password.
[Modifier] button → call API.

Test on emulator and real device:
- Full diagnosis flow: photo → result → calendar updated ✅
- History infinite scroll ✅
- Dashboard charts display correct data ✅
- Weather loads for real GPS location ✅
- Profile edit saves to backend ✅
- Language switch changes all text ✅
```

---

# BLOCK 9 — FLUTTER ADMIN WEB PANEL
# Estimated: 5h

```
Read PROJECT_BRIEF.md. All farmer screens complete.

Build Flutter Web Admin Panel:

--- ADMIN LOGIN ---
screens/admin/admin_login_screen.dart:
Full screen centered card (max width 400px for web).
OliveCare Admin logo.
Email + password fields.
[Se connecter] button.
Call POST /api/admin/auth/login.
Save admin token in secure_storage with key: admin_token.
Redirect to /admin/dashboard.

--- ADMIN SHELL ---
screens/admin/admin_shell.dart:
Row layout (web sidebar pattern):
LEFT: SidebarWidget (240px fixed width)
  Logo + "Admin Panel" text
  NavItems with icons:
    📊 Dashboard → /admin/dashboard
    👥 Agriculteurs → /admin/farmers
    🔐 Utilisateurs → /admin/users [admin only]
    🏷️ Rôles → /admin/roles [admin only]
    📈 BI Dashboard → /admin/bi [bi + admin]
  Bottom: admin name + role chip + logout button
  Hide role-restricted items based on admin role

RIGHT: Expanded(child: content widget)
  Top bar: page title + admin name
  Scrollable content area

--- ADMIN DASHBOARD ---
screens/admin/admin_dashboard_screen.dart:
Load GET /api/admin/stats.

Row 1 — KPI cards (responsive grid 2-4 per row):
  Total agriculteurs
  Nouveaux ce mois
  En attente d'approbation (clickable → farmers with pending filter)
  Total diagnostics
  Diagnostics ce mois

Row 2 — Charts:
  Pie chart: disease distribution (from admin stats)
  Line chart: farmer registrations per month (last 6 months)

Row 3:
  Recent pending approvals table (max 5):
  nom | email | date inscription | [Approuver] [Refuser] buttons
  Clicking approve/disapprove calls API + refreshes

--- FARMERS SCREEN ---
screens/admin/farmers_screen.dart:
Search bar + status filter dropdown (Tous/Pending/Approved/Disapproved).
DataTable (or ListView for web):
  Columns: Nom | Email | Région | Status | Date | Actions
  Status chip: pending (orange) / approved (green) / disapproved (red)
  Actions: [Voir] [Approuver] [Désapprouver] [Supprimer]
Pagination controls at bottom.
Clicking Approve/Disapprove: confirm dialog → API call → refresh.

screens/admin/farmer_detail_screen.dart:
Farmer profile card (avatar, nom, email, phone, region, dates).
Status + action buttons at top.
Recent diagnoses section: last 5 diagnoses as cards.
Total stats: total diagnoses, % sain.

--- INTERNAL USERS SCREEN ---
screens/admin/internal_users_screen.dart:
[+ Créer un utilisateur] button → opens create dialog.
Table: Nom | Email | Rôle | Statut | Actions.
Create dialog: nom, email, password, role dropdown.
Edit: change role only (dropdown).
Deactivate: toggle switch.

--- ROLES SCREEN ---
screens/admin/roles_screen.dart:
List of roles with name and description.
[+ Créer un rôle] button → create dialog.
Each role: name | description | [Modifier] [Supprimer].
Create/Edit dialog: nom, description, permissions (text input for now).

--- BI DASHBOARD SCREEN ---
screens/admin/bi_dashboard_screen.dart:
Load GET /api/admin/bi.
Display stored BI dashboard configuration.
For now: show a placeholder with message
"Section réservée à l'Analyste BI.
 Intégration du dashboard BI à venir."
[Modifier la configuration] button → JSON editor (TextField + save).
Access restricted to analyste_bi and administrateur roles.

--- ADMIN ROUTES in routes.dart ---
Add admin-specific routes:
/admin/login
/admin/dashboard  [verifyAdminToken]
/admin/farmers    [verifyAdminToken]
/admin/farmers/:id [verifyAdminToken]
/admin/users      [verifyAdminToken + admin role]
/admin/roles      [verifyAdminToken + admin role]
/admin/bi         [verifyAdminToken + bi or admin role]

Create adminGuard redirect: reads admin_token from storage.
If no admin_token → redirect to /admin/login.

Test on Chrome (flutter run -d chrome):
- Admin login with seeded account ✅
- Dashboard shows real platform stats ✅
- Approve pending farmer → farmer can login ✅
- Create internal user ✅
- Role-based menu shows/hides correctly ✅
```

---

# BLOCK 10 — AI INTEGRATION + FINAL POLISH
# Estimated: 3h

```
Read PROJECT_BRIEF.md and HANDOFF.md.
All screens complete. AI microservice URL is ready.
AI_SERVICE_URL is updated in backend .env.

1. In controllers/diagnosisController.js:
   Replace getMockAIResponse() with real axios call:

   const FormData = require('form-data')
   const fs = require('fs')

   const formData = new FormData()
   formData.append('file', fs.createReadStream(req.file.path))

   let aiResult
   try {
     const response = await axios.post(
       process.env.AI_SERVICE_URL,
       formData,
       {
         headers: formData.getHeaders(),
         timeout: 30000
       }
     )
     aiResult = response.data
   } catch (error) {
     console.error('AI service error:', error.message)
     aiResult = getMockAIResponse() // fallback to mock
   }

2. Test with real olive leaf photos:
   - Healthy leaf → classe: saine, score high
   - Diseased leaf → correct disease, score > 70%
   - Blurry photo → fiabilite: Faible shown correctly

3. Flutter final polish:
   - Add shimmer loading on all data screens
   - Add pull-to-refresh on history, dashboard, weather
   - Ensure all error messages are in French and English (via l10n)
   - Test language switch on every screen
   - Add app icon (olive branch) in android/ios assets
   - Test on real Android device (not just emulator)

4. Backend final checks:
   - All endpoints return proper error messages
   - No console.log left in production code (use proper logging)
   - Confirm all .env variables documented in .env.example
   - Create Procfile for Render: web: node server.js

5. Deploy to Render:
   - Push final code to GitHub
   - Connect GitHub repo to Render
   - Add all .env variables in Render dashboard
   - Test all Postman endpoints against Render URL
   - Update Flutter api.dart baseUrl to Render URL

6. Final end-to-end test:
   a. Visitor opens app → sees marketing page ✅
   b. Visitor registers → verification email received ✅
   c. Admin approves farmer → farmer can login ✅
   d. Farmer logs in → reaches home ✅
   e. Farmer takes photo → AI diagnosis → result shown ✅
   f. Calendar shows dot on today ✅
   g. History shows the new diagnosis ✅
   h. Dashboard stats updated ✅
   i. Weather loads with risk level ✅
   j. Admin panel: stats updated with new farmer ✅
```

---

## END OF SESSION TEMPLATE

After every session, run this in Claude Code:

```
Summarize what we completed in this session as bullet points.
Format it for HANDOFF.md under these sections:
- What is now complete
- Current file and line if stopped mid-task
- Any bugs found
- Next session first task
```

Then update HANDOFF.md and push to GitHub.
