# OliveCare — User Stories v2.0
# Organized by Actor + Delivery Layer

---

## ACTOR 1 — VISITEUR (Visitor)
> Has no account. Sees public content only.
> Goal: discover OliveCare and create an account.

### Layer 1 — Must Have

**US-V01**
As a visitor, I want to see a marketing landing page when I open the app,
so that I understand what OliveCare does before creating an account.
- Given: I open the app for the first time
- When: I have no account and no token saved
- Then: I see the marketing page with features, hero section and CTA buttons

**US-V02**
As a visitor, I want to click "Créer un compte" on the marketing page,
so that I can register as a farmer.
- Given: I am on the marketing page
- When: I click the register CTA button
- Then: I am navigated to the registration form

**US-V03**
As a visitor, I want to fill a registration form with nom, email, password, phone and region,
so that I can create my farmer account.
- Given: I am on the registration screen
- When: I fill all fields and submit
- Then: My account is created with status "pending", a verification email is sent, I see a confirmation message

**US-V04**
As a visitor, I want my password to be validated (min 8 chars, uppercase, number, special char),
so that my account is secure.
- Given: I am filling the registration form
- When: I type a weak password
- Then: I see a real-time validation indicator showing which rules are not met

**US-V05**
As a visitor, I want to verify my email by clicking a link sent to my inbox,
so that my account email is confirmed.
- Given: I registered and received a verification email
- When: I click the verification link
- Then: My email is marked as verified and I see a success message

**US-V06**
As a visitor, I want to be informed that my account is pending admin approval after verification,
so that I understand why I cannot log in yet.
- Given: I verified my email
- When: I try to log in
- Then: I see a message "Votre compte est en attente d'approbation"

**US-V07**
As a visitor, I want to browse the public library without an account,
so that I can learn about olive trees before registering.
- Given: I am on the marketing page
- When: I navigate to the library section
- Then: I can read olive types, diseases and tips without logging in

---

## ACTOR 2 — AGRICULTEUR (Farmer)
> Approved account. Uses the mobile app.
> Authenticated with JWT.

### Layer 1 — Must Have (Auth)

**US-A01**
As a farmer, I want to log in with my email and password,
so that I can access my personal dashboard and diagnoses.
- Given: My account is approved and email verified
- When: I enter correct credentials and submit
- Then: I receive a JWT, it is saved securely, I am redirected to home

**US-A02**
As a farmer, I want to stay logged in between app sessions,
so that I don't have to re-enter my credentials each time.
- Given: I am logged in
- When: I close and reopen the app
- Then: I am still authenticated and land on the home screen

**US-A03**
As a farmer, I want to request a password reset via email,
so that I can recover access if I forget my password.
- Given: I am on the login screen
- When: I click "Mot de passe oublié" and enter my email
- Then: I receive a reset link valid for 1 hour

**US-A04**
As a farmer, I want to set a new password using the reset link,
so that I can regain access to my account.
- Given: I clicked the reset link in my email
- When: I enter and confirm my new password
- Then: My password is updated and I am redirected to login

### Layer 1 — Must Have (Diagnosis)

**US-A05**
As a farmer, I want to take a photo of an olive leaf using my phone camera,
so that the AI can analyse the tree's health.
- Given: I am on the diagnosis screen
- When: I tap "Prendre une photo" and capture the leaf
- Then: The image is previewed and I can confirm or retake

**US-A06**
As a farmer, I want to import a photo from my gallery,
so that I can analyse a photo I already took.
- Given: I am on the diagnosis screen
- When: I tap "Galerie" and select a photo
- Then: The image is previewed and ready to analyse

**US-A07**
As a farmer, I want to see the AI diagnosis result with disease name and score,
so that I know the health status of my olive tree.
- Given: I submitted a photo for analysis
- When: The AI returns a result
- Then: I see: status (SAIN/MALADE), disease class, confidence score %, reliability level

**US-A08**
As a farmer, I want to see a treatment report after a diagnosis,
so that I know what action to take.
- Given: The diagnosis shows a disease
- When: I read the result screen
- Then: I see titre, description of disease and conseils for treatment

**US-A09**
As a farmer, I want the diagnosis to be saved automatically,
so that I can find it later in my history without extra steps.
- Given: A diagnosis result is displayed
- When: The result screen loads
- Then: The diagnosis is already saved in my history

### Layer 1 — Must Have (History)

**US-A10**
As a farmer, I want to see a calendar on the diagnosis page with highlighted days,
so that I can visually know which days had diagnoses.
- Given: I have past diagnoses
- When: I open the diagnosis screen
- Then: A calendar shows the current month with diagnosed days in a different color

**US-A11**
As a farmer, I want to tap a day on the calendar to see its diagnoses,
so that I can quickly review what happened on a specific date.
- Given: I tap a highlighted day on the calendar
- When: The day has one or more diagnoses
- Then: A list of diagnoses for that day appears below the calendar

**US-A12**
As a farmer, I want to see a list of all my past diagnoses,
so that I can track my olive trees over time.
- Given: I navigate to the history tab
- When: The list loads
- Then: I see diagnoses sorted by date descending with image thumbnail, class and date

**US-A13**
As a farmer, I want to tap a diagnosis in history to see its full report,
so that I can review the details of any past analysis.
- Given: I am on the history list
- When: I tap any diagnosis
- Then: I see the full detail screen with image, class, score, fiabilite and rapport

### Layer 2 — Should Have (Dashboard)

**US-A14**
As a farmer, I want to see my total number of analyses,
so that I know how actively I am monitoring my trees.
- Given: I have at least one diagnosis
- When: I open the dashboard
- Then: A KPI card shows the total count of my analyses

**US-A15**
As a farmer, I want to see the percentage of healthy vs sick diagnoses,
so that I have a global health overview of my orchard.
- Given: I have multiple diagnoses
- When: I look at the dashboard
- Then: I see % Sain and % Malade as KPI cards and a pie chart

**US-A16**
As a farmer, I want to see the most frequently detected disease,
so that I know which threat is most prevalent in my orchard.
- Given: I have diagnoses with diseases
- When: I check the dashboard
- Then: A KPI card shows the name of the most common disease detected

**US-A17**
As a farmer, I want to see a monthly chart of my diagnoses,
so that I can spot seasonal patterns.
- Given: I have diagnoses across multiple months
- When: I open the dashboard
- Then: A line chart shows number of diagnoses per month for the last 6 months

### Layer 2 — Should Have (Weather)

**US-A18**
As a farmer, I want to see the current weather for my location,
so that I can anticipate conditions for my trees.
- Given: I granted location permission
- When: I open the weather screen
- Then: I see temperature, humidity, precipitation and weather description

**US-A19**
As a farmer, I want to see a color-coded risk level for olive tree diseases,
so that I know if current weather is dangerous for my orchard.
- Given: The weather data is loaded
- When: I look at the risk section
- Then: A card shows Green/Orange/Red risk level with explanation

**US-A20**
As a farmer, I want to receive a push notification when weather conditions are risky,
so that I know to inspect my trees without opening the app.
- Given: I enabled notifications and my FCM token is registered
- When: The server detects risky conditions (humidity > 75%)
- Then: I receive a push notification with the risk type and advice

**US-A21**
As a farmer, I want to enable or disable weather notifications,
so that I can manage how and when I am alerted.
- Given: I am in profile settings
- When: I toggle the weather alerts switch
- Then: My preference is saved and notifications are sent or stopped accordingly

### Layer 3 — Could Have (Library)

**US-A22**
As a farmer, I want to browse a library of olive tree varieties,
so that I can learn about the specific risks of my tree type.
- Given: I open the library section
- When: I browse olive types
- Then: I see a list of varieties with articles, risks and care tips for each

**US-A23**
As a farmer, I want to browse treatment products,
so that I know which products to buy and how to use them.
- Given: I open the products section in library
- When: I tap a product
- Then: I see usage instructions and dosage information

**US-A24**
As a farmer, I want to search library content by keyword,
so that I can quickly find specific information.
- Given: I am in the library
- When: I type in the search bar
- Then: Results filter in real time across all library sections

**US-A25**
As a farmer, I want to switch the app language between French and English,
so that I can use the app in my preferred language.
- Given: I am in profile settings
- When: I select a different language
- Then: The entire app UI switches to the selected language immediately

### Layer 3 — Could Have (Profile)

**US-A26**
As a farmer, I want to update my personal information (nom, phone, region, avatar),
so that my profile stays up to date.
- Given: I am on the profile screen
- When: I edit fields and save
- Then: My profile is updated on the backend and shown correctly

**US-A27**
As a farmer, I want to change my password while logged in,
so that I can update my security credentials.
- Given: I am on the change password screen
- When: I enter current password + new password + confirm
- Then: Password is updated and I receive a confirmation

---

## ACTOR 3 — ADMINISTRATEUR (Admin)
> Internal user. Uses the web admin panel.
> Manages the entire platform.

### Layer 2 — Should Have

**US-AD01**
As an admin, I want to log in to the web admin panel with my credentials,
so that I can access the management tools.
- Given: I am on the admin login page
- When: I enter correct email and password
- Then: I receive an admin JWT and am redirected to the admin dashboard

**US-AD02**
As an admin, I want to see a platform analytics overview on the dashboard,
so that I have a real-time picture of platform health.
- Given: I am logged in as admin
- When: I open the admin dashboard
- Then: I see total farmers, new farmers this month, pending approvals,
        total diagnoses, disease distribution chart, registration trend

**US-AD03**
As an admin, I want to see the list of all farmer accounts,
so that I can monitor who is using the platform.
- Given: I navigate to Farmers section
- When: The list loads
- Then: I see paginated list with nom, email, status, region, date registered

**US-AD04**
As an admin, I want to approve a pending farmer account,
so that the farmer can start using the app.
- Given: A farmer registered and verified email
- When: I click Approve on their account
- Then: Account status changes to approved, farmer can now log in

**US-AD05**
As an admin, I want to disapprove a farmer account,
so that I can block access if needed.
- Given: A farmer account exists
- When: I click Disapprove
- Then: Account status changes to disapproved, farmer cannot log in

**US-AD06**
As an admin, I want to view a farmer's full profile and their diagnosis history,
so that I can understand their usage patterns.
- Given: I click on a farmer in the list
- When: The detail page loads
- Then: I see their profile info, registration date, total analyses and recent diagnoses

### Layer 3 — Could Have

**US-AD07**
As an admin, I want to create internal user accounts with specific roles,
so that I can give team members access to the admin panel.
- Given: I navigate to Internal Users
- When: I fill the create user form (nom, email, password, role) and submit
- Then: The internal user is created and can log in to the admin panel

**US-AD08**
As an admin, I want to change an internal user's role,
so that I can adjust their permissions.
- Given: An internal user exists
- When: I change their role and save
- Then: Their permissions are updated immediately

**US-AD09**
As an admin, I want to create and manage roles with specific permissions,
so that I can control what each type of internal user can do.
- Given: I navigate to Roles section
- When: I create a role with a name and permissions list
- Then: The role is available to assign to internal users

**US-AD10**
As an admin, I want to deactivate an internal user account,
so that I can revoke access without deleting the account history.
- Given: An internal user is active
- When: I toggle their status to inactive
- Then: They can no longer log in but their record remains

---

## ACTOR 4 — ANALYSTE BI (BI Analyst)
> Internal user with BI access. Uses web admin panel.

### Layer 3 — Could Have

**US-BI01**
As a BI analyst, I want to access the BI dashboard section in the admin panel,
so that I can monitor agricultural and health data trends.
- Given: I am logged in as analyste_bi
- When: I navigate to the BI Dashboard section
- Then: I see the full BI dashboard with charts and metrics

**US-BI02**
As a BI analyst, I want to modify and configure the BI dashboard,
so that I can adjust the visualizations to my analytical needs.
- Given: I am on the BI dashboard
- When: I edit the dashboard configuration
- Then: My changes are saved and reflected in the dashboard

---

## ACTOR 5 — INTERNAUTE (Generic public user)

**US-I01**
As a public internet user, I want to browse the OliveCare library without an account,
so that I can find information about olive trees.
- Given: I land on the OliveCare app or website
- When: I access the library section
- Then: I can read all public content without being prompted to log in

**US-I02**
As a public internet user, I want to search for specific content,
so that I can quickly find what I am looking for.
- Given: I am browsing public content
- When: I use the search feature
- Then: Results appear filtered by my search query

---

## SUMMARY TABLE

| ID     | Actor         | Layer | Priority |
|--------|---------------|-------|----------|
| US-V01 | Visiteur      | 1     | Must     |
| US-V02 | Visiteur      | 1     | Must     |
| US-V03 | Visiteur      | 1     | Must     |
| US-V04 | Visiteur      | 1     | Must     |
| US-V05 | Visiteur      | 1     | Must     |
| US-V06 | Visiteur      | 1     | Must     |
| US-V07 | Visiteur      | 3     | Could    |
| US-A01 | Agriculteur   | 1     | Must     |
| US-A02 | Agriculteur   | 1     | Must     |
| US-A03 | Agriculteur   | 1     | Must     |
| US-A04 | Agriculteur   | 1     | Must     |
| US-A05 | Agriculteur   | 1     | Must     |
| US-A06 | Agriculteur   | 1     | Must     |
| US-A07 | Agriculteur   | 1     | Must     |
| US-A08 | Agriculteur   | 1     | Must     |
| US-A09 | Agriculteur   | 1     | Must     |
| US-A10 | Agriculteur   | 1     | Must     |
| US-A11 | Agriculteur   | 1     | Must     |
| US-A12 | Agriculteur   | 1     | Must     |
| US-A13 | Agriculteur   | 1     | Must     |
| US-A14 | Agriculteur   | 2     | Should   |
| US-A15 | Agriculteur   | 2     | Should   |
| US-A16 | Agriculteur   | 2     | Should   |
| US-A17 | Agriculteur   | 2     | Should   |
| US-A18 | Agriculteur   | 2     | Should   |
| US-A19 | Agriculteur   | 2     | Should   |
| US-A20 | Agriculteur   | 2     | Should   |
| US-A21 | Agriculteur   | 2     | Should   |
| US-A22 | Agriculteur   | 3     | Could    |
| US-A23 | Agriculteur   | 3     | Could    |
| US-A24 | Agriculteur   | 3     | Could    |
| US-A25 | Agriculteur   | 3     | Could    |
| US-A26 | Agriculteur   | 3     | Could    |
| US-A27 | Agriculteur   | 3     | Could    |
| US-AD01| Admin         | 2     | Should   |
| US-AD02| Admin         | 2     | Should   |
| US-AD03| Admin         | 2     | Should   |
| US-AD04| Admin         | 2     | Should   |
| US-AD05| Admin         | 2     | Should   |
| US-AD06| Admin         | 2     | Should   |
| US-AD07| Admin         | 3     | Could    |
| US-AD08| Admin         | 3     | Could    |
| US-AD09| Admin         | 3     | Could    |
| US-AD10| Admin         | 3     | Could    |
| US-BI01| Analyste BI   | 3     | Could    |
| US-BI02| Analyste BI   | 3     | Could    |
| US-I01 | Internaute    | 3     | Could    |
| US-I02 | Internaute    | 3     | Could    |

Total: 46 User Stories
Layer 1 (Must): 18
Layer 2 (Should): 14
Layer 3 (Could): 14
