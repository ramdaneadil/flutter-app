# OliveCare — FRONTEND BRIEF
# Description complète de toutes les pages Flutter
# Mobile App + Admin Web Panel
# Version 2.0

---

## 1. DESIGN SYSTEM

### Palette de couleurs

| Token | Hex | Usage |
|---|---|---|
| Primary | `#1B4332` | AppBar, Sidebar, Boutons primaires |
| Secondary | `#2D6A4F` | Survol, états actifs, boutons secondaires |
| Accent | `#52B788` | Succès, indicateurs positifs, graphiques sains |
| Background | `#F1F5F0` | Fond de page général |
| Surface | `#FFFFFF` | Cards, modales, tables, inputs |
| Danger | `#E63946` | Supprimer, refuser, alertes critiques, MALADE |
| Warning | `#F4A261` | En attente, risque modéré, pending |
| Info | `#457B9D` | Info, liens, indicateurs neutres |
| TextPrimary | `#1A1A1A` | Titres, body text |
| TextSecondary | `#6B7280` | Sous-titres, placeholders, labels |
| Border | `#CDD4C6` | Bordures fines, séparateurs |

### Typographie
```
Font family  : Roboto (défaut Flutter)
H1 Title     : 24px Bold   #1A1A1A
H2 Section   : 20px Bold   #1A1A1A
H3 Card      : 16px SemiBold #1A1A1A
Body         : 14px Regular #1A1A1A
Caption      : 12px Regular #6B7280
Button       : 14px SemiBold #FFFFFF
```

### Composants de base
```
Border radius  : 12px cards, 8px inputs/buttons, 20px chips/badges
Elevation      : 2dp cards, 0dp inputs
Padding card   : 16px
Spacing        : 8px base unit (8, 16, 24, 32)
Button height  : 48px (min touch target)
Input height   : 52px
AppBar height  : 56px
BottomNav      : 60px
```

---

## 2. ARCHITECTURE DES PAGES

```
APP
├── PUBLIC (pas d'auth)
│   ├── SplashScreen
│   ├── MarketingScreen
│   ├── LoginScreen
│   ├── RegisterScreen
│   ├── EmailVerifyScreen
│   ├── ForgotPasswordScreen
│   ├── ResetPasswordScreen
│   └── LibraryScreen (public)
│
├── FARMER (auth requise + status approved)
│   ├── HomeScreen (BottomNav)
│   │   ├── Tab 0 : DiagnosisScreen
│   │   ├── Tab 1 : HistoryScreen
│   │   ├── Tab 2 : DashboardScreen
│   │   └── Tab 3 : WeatherScreen
│   ├── DiagnosisDetailScreen
│   ├── NotificationsScreen
│   ├── ProfileScreen
│   └── ChangePasswordScreen
│
└── ADMIN WEB (Flutter Web)
    ├── AdminLoginScreen
    └── AdminShell (Sidebar)
        ├── AdminDashboardScreen
        ├── FarmersScreen
        ├── FarmerDetailScreen
        ├── InternalUsersScreen
        ├── RolesScreen
        └── BIDashboardScreen
```

---

## 3. PAGES PUBLIQUES

---

### P01 — SplashScreen

**Rôle :** Point d'entrée de l'app. Vérifie l'état d'authentification.

**Layout :**
```
┌─────────────────────────┐
│                         │
│                         │
│          🫒             │
│       [Logo SVG]        │
│                         │
│       OliveCare         │
│  Protégez vos oliviers  │
│                         │
│    [Loading indicator]  │
│                         │
└─────────────────────────┘
```

**Comportement :**
- Background : `#1B4332` (primary)
- Logo centré, animation fade-in + scale (500ms)
- Texte : "OliveCare" Bold 28px `#FFFFFF`
- Tagline : 14px `#52B788`
- Après 2s : vérifier token → redirect
  - Token valide → `/home`
  - Token invalide → `/marketing`

---

### P02 — MarketingScreen

**Rôle :** Landing page pour les visiteurs. Présente OliveCare et incite à l'inscription.

**Layout (scrollable) :**
```
┌─────────────────────────┐
│  🌿 OliveCare      [FR] │  ← AppBar transparent
├─────────────────────────┤
│                         │
│   [Hero Illustration]   │  ← Background gradient #1B4332→#2D6A4F
│                         │
│  Protégez vos oliviers  │
│    avec l'Intelligence  │
│       Artificielle      │
│                         │
│ [Créer un compte] [Login]│  ← Bouton blanc + outline blanc
│                         │
├─────────────────────────┤
│  FONCTIONNALITÉS        │
│ ┌──────┐┌──────┐┌──────┐│
│ │  🔬  ││  📊  ││  🌤️  ││
│ │Diagn.││Dashb.││Météo ││
│ └──────┘└──────┘└──────┘│
├─────────────────────────┤
│  COMMENT ÇA MARCHE      │
│                         │
│  1. 📷 Prenez une photo │
│  2. 🤖 IA analyse       │
│  3. 📋 Recevez rapport  │
│                         │
├─────────────────────────┤
│  [Créer mon compte] CTA │  ← Background #52B788
├─────────────────────────┤
│  © OliveCare 2024       │
└─────────────────────────┘
```

**Spécifications :**
- Section Hero : gradient vertical `#1B4332` → `#2D6A4F`, hauteur 60% écran
- Bouton principal : `#FFFFFF` text `#1B4332`, border-radius 24px
- Bouton secondaire : outline `#FFFFFF`, text `#FFFFFF`
- Feature cards : Surface `#FFFFFF`, border `#CDD4C6`, radius 12px, ombre légère
- Switch langue FR/EN : coin haut droit, chips toggles
- Section CTA : Background `#52B788`

---

### P03 — LoginScreen

**Rôle :** Connexion des agriculteurs.

**Layout :**
```
┌─────────────────────────┐
│                         │
│     🫒  OliveCare       │  ← Logo + nom centré
│                         │
│  Bon retour 👋           │
│  Connectez-vous         │
│                         │
│ ┌─────────────────────┐ │
│ │ 📧 Email            │ │  ← Input Surface #FFFFFF
│ └─────────────────────┘ │
│ ┌─────────────────────┐ │
│ │ 🔒 Mot de passe  👁 │ │  ← Toggle show/hide
│ └─────────────────────┘ │
│                         │
│    Mot de passe oublié? │  ← Info #457B9D
│                         │
│ ┌─────────────────────┐ │
│ │    Se connecter     │ │  ← Primary #1B4332
│ └─────────────────────┘ │
│                         │
│  Pas de compte ?        │
│  Créer un compte →      │  ← Lien #457B9D
│                         │
└─────────────────────────┘
```

**Spécifications :**
- Background : `#F1F5F0`
- Logo : 80px, centré, padding top 60px
- Inputs : Surface `#FFFFFF`, border `#CDD4C6`, focus border `#1B4332`
- Bouton : full width, height 48px, radius 8px, `#1B4332`
- Loading : CircularProgressIndicator sur le bouton
- Erreur : SnackBar rouge `#E63946` en bas

---

### P04 — RegisterScreen

**Rôle :** Inscription d'un nouveau visiteur.

**Layout :**
```
┌─────────────────────────┐
│ ←  Créer un compte      │  ← AppBar #1B4332
├─────────────────────────┤
│                         │
│ ┌─────────────────────┐ │
│ │ 👤 Nom complet      │ │
│ └─────────────────────┘ │
│ ┌─────────────────────┐ │
│ │ 📧 Email            │ │
│ └─────────────────────┘ │
│ ┌─────────────────────┐ │
│ │ 📱 Téléphone        │ │
│ └─────────────────────┘ │
│ ┌─────────────────────┐ │
│ │ 📍 Région       ▼  │ │  ← Dropdown régions Tunisie
│ └─────────────────────┘ │
│ ┌─────────────────────┐ │
│ │ 🔒 Mot de passe  👁 │ │
│ └─────────────────────┘ │
│                         │
│  Force du mot de passe  │
│  ✅ 8 caractères min    │
│  ✅ 1 majuscule         │
│  ❌ 1 chiffre           │
│  ❌ 1 caractère spécial │
│                         │
│ ┌─────────────────────┐ │
│ │ 🔒 Confirmer mdp 👁 │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │   Créer mon compte  │ │  ← Primary #1B4332
│ └─────────────────────┘ │
└─────────────────────────┘
```

**Spécifications :**
- Indicateur force mdp : 4 règles en temps réel
  - Couleur check : `#52B788` si valide, `#E63946` si invalide
- Dropdown région : liste fixe des régions tunisiennes
- Bouton désactivé si formulaire invalide (opacity 0.5)

---

### P05 — EmailVerifyScreen

**Rôle :** Confirmation que l'email de vérification a été envoyé.

**Layout :**
```
┌─────────────────────────┐
│                         │
│        ✉️              │  ← Illustration email (Lottie ou SVG)
│                         │
│   Vérifiez votre email  │
│                         │
│  Nous avons envoyé un   │
│  lien de vérification   │
│  à user@email.com       │  ← email en gras #1B4332
│                         │
│ ┌─────────────────────┐ │
│ │  Renvoyer l'email   │ │  ← Outline #1B4332 (cooldown 60s)
│ └─────────────────────┘ │
│                         │
│  ⏱ Renvoyer dans 45s   │  ← Timer visible
│                         │
│  ℹ️ Après vérification, │
│  un admin approuvera    │
│  votre compte.          │  ← Info box #457B9D bg
│                         │
│  ← Retour à la connexion│
└─────────────────────────┘
```

---

### P06 — ForgotPasswordScreen

**Rôle :** Demande de réinitialisation de mot de passe.

**Layout :**
```
┌─────────────────────────┐
│ ← Mot de passe oublié   │
├─────────────────────────┤
│                         │
│         🔑              │
│                         │
│  Entrez votre email     │
│  pour recevoir un lien  │
│  de réinitialisation    │
│                         │
│ ┌─────────────────────┐ │
│ │ 📧 Email            │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │   Envoyer le lien   │ │  ← Primary #1B4332
│ └─────────────────────┘ │
│                         │
│  [Success state]        │
│  ✅ Si cet email existe,│
│  un lien a été envoyé.  │  ← Info box #52B788 bg
└─────────────────────────┘
```

---

### P07 — ResetPasswordScreen

**Rôle :** Saisie du nouveau mot de passe via le lien reçu par email.

**Layout :**
```
┌─────────────────────────┐
│ ← Nouveau mot de passe  │
├─────────────────────────┤
│                         │
│  Choisissez un nouveau  │
│  mot de passe sécurisé  │
│                         │
│ ┌─────────────────────┐ │
│ │ 🔒 Nouveau mdp   👁 │ │
│ └─────────────────────┘ │
│                         │
│  [Indicateur de force]  │
│                         │
│ ┌─────────────────────┐ │
│ │ 🔒 Confirmer     👁 │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ Réinitialiser mdp   │ │  ← Primary #1B4332
│ └─────────────────────┘ │
└─────────────────────────┘
```

---

## 4. PAGES FARMER (AUTHENTIFIÉES)

---

### P08 — HomeScreen + Navigation

**Rôle :** Hub principal avec BottomNavigationBar.

**Layout :**
```
┌─────────────────────────┐
│ 🫒 OliveCare   🔔  👤  │  ← AppBar #1B4332
├─────────────────────────┤
│                         │
│    [Contenu de l'onglet │
│     actif]              │
│                         │
├─────────────────────────┤
│  🔬    📋    📊    🌤️  │  ← BottomNav
│ Diagn. Hist. Dash. Météo│
└─────────────────────────┘
```

**Spécifications BottomNav :**
- Background : `#FFFFFF`
- Icône active : `#1B4332`
- Icône inactive : `#6B7280`
- Indicateur actif : pill `#F1F5F0` sous l'icône
- Badge notification : `#E63946` sur cloche

---

### P09 — DiagnosisScreen

**Rôle :** Cœur de l'app. Calendrier + prise de photo + résultat IA.

**Layout — État Initial (calendrier + CTA) :**
```
┌─────────────────────────┐
│ 🫒 OliveCare   🔔  👤  │
├─────────────────────────┤
│  ← Mars 2024 →          │
│  L  M  M  J  V  S  D   │
│  1  2  3  4  5  6  7   │
│  8  9  10 11 12 13 14  │
│     🟢       🔴        │  ← Dots colorés sur jours avec diagno
│  15 16 17 18 19 20 21  │
│           🟢           │
│  22 23 24 25 26 27 28  │
│  29 30 31               │
├─────────────────────────┤
│  Analysez votre olivier │
│                         │
│  ┌────────┐  ┌────────┐ │
│  │  📷   │  │  🖼️   │ │
│  │ Caméra │  │ Galerie│ │
│  └────────┘  └────────┘ │
└─────────────────────────┘
```

**Layout — Image sélectionnée :**
```
┌─────────────────────────┐
│        [CALENDRIER]     │
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │                     │ │
│ │   [Preview image]   │ │  ← 220px hauteur, radius 12px
│ │                     │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │  🔬 Analyser cet    │ │  ← Primary #1B4332
│ │     olivier         │ │
│ └─────────────────────┘ │
│                         │
│    Choisir autre photo  │  ← Lien #457B9D
└─────────────────────────┘
```

**Layout — Loading :**
```
┌─────────────────────────┐
│        [CALENDRIER]     │
├─────────────────────────┤
│                         │
│   [Lottie animation]    │  ← Feuille qui tourne
│                         │
│   Analyse en cours...   │
│   Notre IA examine      │
│   votre feuille         │
│                         │
└─────────────────────────┘
```

**Layout — Résultat SAIN :**
```
┌─────────────────────────┐
│        [CALENDRIER]     │
│        🟢 dot ajouté    │
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │  ✅ SAIN            │ │  ← Badge #52B788 bg
│ │  Olivier en bonne   │ │
│ │  santé              │ │
│ │  Score : ████░ 97%  │ │  ← Barre #52B788
│ │  Fiabilité : Élevée │ │
│ ├─────────────────────┤ │
│ │  📋 Description     │ │
│ │  Aucune maladie...  │ │
│ ├─────────────────────┤ │
│ │  💡 Conseils        │ │  ← Box #F1F5F0
│ │  Continuez l'entre- │ │
│ │  tien habituel...   │ │
│ └─────────────────────┘ │
│                         │
│ [Nouvelle analyse]      │
└─────────────────────────┘
```

**Layout — Résultat MALADE :**
```
┌─────────────────────────┐
│        [CALENDRIER]     │
│        🔴 dot ajouté    │
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │  ⚠️ MALADE          │ │  ← Badge #E63946 bg
│ │  Oeil de paon       │ │
│ │  détecté            │ │
│ │  Score : ████░ 92%  │ │  ← Barre #E63946
│ │  Fiabilité : Élevée │ │
│ ├─────────────────────┤ │
│ │  📋 Description     │ │
│ │  Maladie fongique...│ │
│ ├─────────────────────┤ │
│ │  💊 Traitement      │ │  ← Box #FFF3F3
│ │  Appliquez un fong- │ │
│ │  icide cuivrique... │ │
│ └─────────────────────┘ │
│                         │
│ [Nouvelle analyse]      │
└─────────────────────────┘
```

**Spécifications Calendrier :**
- Package : `table_calendar`
- Dots : 🟢 `#52B788` pour sain, 🔴 `#E63946` pour malade
- Jour sélectionné : background `#1B4332`, text `#FFFFFF`
- Jour aujourd'hui : border `#52B788`
- Navigation mois : chevrons `#1B4332`

---

### P10 — HistoryScreen

**Rôle :** Liste paginée de tous les diagnostics passés.

**Layout :**
```
┌─────────────────────────┐
│ ← Mes diagnostics       │
├─────────────────────────┤
│ [Tous] [Sains] [Malades]│  ← Filter chips
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │ [img] Oeil de paon  │ │
│ │ 70x70  15 mars 2024 │ │  ← DiagnosisHistoryTile
│ │        Score: 92%   │ │
│ │               MALADE│ │  ← Badge #E63946
│ └─────────────────────┘ │
│ ┌─────────────────────┐ │
│ │ [img] Saine         │ │
│ │        14 mars 2024 │ │
│ │        Score: 97%   │ │
│ │                SAIN │ │  ← Badge #52B788
│ └─────────────────────┘ │
│ ┌─────────────────────┐ │
│ │ [img] Cochenille    │ │
│ │        12 mars 2024 │ │
│ │        Score: 85%   │ │
│ │               MALADE│ │
│ └─────────────────────┘ │
│                         │
│    [Loading more...]    │  ← Infinite scroll
└─────────────────────────┘
```

**Spécifications :**
- Chips filter : active background `#1B4332` text `#FFFFFF`
- Tile : Surface `#FFFFFF`, radius 12px, margin 8px
- Image : 70x70, radius 8px, `cached_network_image`
- Empty state : illustration + "Aucun diagnostic" + CTA

---

### P11 — DiagnosisDetailScreen

**Rôle :** Détail complet d'un diagnostic.

**Layout :**
```
┌─────────────────────────┐
│ ← Détail diagnostic     │
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │                     │ │
│ │    [Image full]     │ │  ← 280px, Hero animation
│ │                     │ │
│ └─────────────────────┘ │
│                         │
│  ┌──────────┐           │
│  │  MALADE  │  15/03/24 │  ← Badge + date
│  └──────────┘           │
│                         │
│  Oeil de paon détecté   │  ← H2 #1A1A1A
│                         │
│  Score de confiance     │
│  ████████░░ 92%         │  ← Animated progress bar
│  Fiabilité : Élevée     │
│                         │
│  📋 Description         │
│  Maladie fongique...    │
│                         │
│  💊 Conseils            │
│  ┌─────────────────────┐│
│  │Appliquez un fongi...││  ← Box #FFF3F3 border #E63946
│  └─────────────────────┘│
│                         │
│  [📤 Partager]          │
└─────────────────────────┘
```

---

### P12 — DashboardScreen

**Rôle :** Statistiques personnelles de l'agriculteur.

**Layout :**
```
┌─────────────────────────┐
│ 🫒 OliveCare   🔔  👤  │
├─────────────────────────┤
│  Mon tableau de bord    │
│                         │
│ ┌──────────┬───────────┐│
│ │    24    │   87.5%   ││  ← KPI cards 2x2
│ │ Analyses │  Santé    ││
│ ├──────────┼───────────┤│
│ │    3     │ 15 mars   ││
│ │ Malades  │ Dernière  ││
│ └──────────┴───────────┘│
│                         │
│  Répartition            │
│  ┌─────────────────────┐│
│  │   [Pie Chart]       ││  ← fl_chart PieChart
│  │  🟢 Sain  75%       ││
│  │  🔴 Oeil  20%       ││
│  │  🟠 Coch.  5%       ││
│  └─────────────────────┘│
│                         │
│  Évolution mensuelle    │
│  ┌─────────────────────┐│
│  │   [Line Chart]      ││  ← fl_chart LineChart
│  │   Jan Fév Mar ...   ││
│  └─────────────────────┘│
└─────────────────────────┘
```

**Spécifications KPI Cards :**
- Surface `#FFFFFF`, radius 12px, shadow légère
- Chiffre : 28px Bold `#1A1A1A`
- Label : 12px `#6B7280`
- Icône colorée selon type

**Spécifications Charts :**
- PieChart : `#52B788` sain, `#E63946` malade, `#F4A261` cochenille
- LineChart : courbe `#1B4332`, points `#52B788`, fill gradient vert

---

### P13 — WeatherScreen

**Rôle :** Météo actuelle + niveau de risque climatique.

**Layout :**
```
┌─────────────────────────┐
│ 🫒 OliveCare   🔔  👤  │
├─────────────────────────┤
│  📍 Sfax, Tunisie    🔄 │
│  Vendredi 15 mars 2024  │
│                         │
│         ☁️ 22°C         │  ← Temp grande, icône météo
│    Partiellement nuageux│
│                         │
│  💧 Humidité : 78%      │
│  🌧️ Précipitations : 2mm│
│                         │
├─────────────────────────┤
│  NIVEAU DE RISQUE       │
│ ┌─────────────────────┐ │
│ │  ⚠️ RISQUE MODÉRÉ   │ │  ← Card #F4A261 bg — Warning
│ │                     │ │
│ │  Humidité élevée    │ │
│ │  Risque Oeil de     │ │
│ │  paon. Surveillez   │ │
│ │  vos oliviers.      │ │
│ └─────────────────────┘ │
│                         │
│  Autres alertes         │
│  • Humidité > 75% ⚠️   │
└─────────────────────────┘
```

**Spécifications Risk Card :**
- Risque faible : `#52B788` bg — "Conditions favorables"
- Risque modéré : `#F4A261` bg — alertes Warning
- Risque élevé : `#E63946` bg — alertes Danger

---

### P14 — NotificationsScreen

**Rôle :** Historique des notifications reçues.

**Layout :**
```
┌─────────────────────────┐
│ ← Notifications         │
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │ 🌤️ Alerte météo     │ │  ← Non lue : bg #F1F5F0
│ │ Humidité 82%. Risque│ │
│ │ élevé Oeil de paon  │ │
│ │ Il y a 2 heures     │ │  ← Caption #6B7280
│ └─────────────────────┘ │
│ ┌─────────────────────┐ │
│ │ 🌤️ Alerte météo     │ │  ← Lue : bg #FFFFFF opacity 0.7
│ │ Risque de gel détec-│ │
│ │ té. Protégez vos    │ │
│ │ Il y a 1 jour       │ │
│ └─────────────────────┘ │
│                         │
│  [Empty state si vide]  │
└─────────────────────────┘
```

---

### P15 — ProfileScreen

**Rôle :** Profil utilisateur, préférences et paramètres.

**Layout :**
```
┌─────────────────────────┐
│ ← Mon profil            │
├─────────────────────────┤
│         [Avatar]        │  ← 80px cercle, tappable
│       Modifier 📷       │
│                         │
│    Ahmed Ben Ali        │
│    ahmed@email.com      │
│                         │
├─────────────────────────┤
│  INFORMATIONS           │
│  Nom         Ahmed B.   │
│  Téléphone  +216 xx xx  │
│  Région     Sfax        │
│                  [✏️]  │
├─────────────────────────┤
│  SÉCURITÉ               │
│  Changer mot de passe → │
├─────────────────────────┤
│  PRÉFÉRENCES            │
│  Langue        [FR][EN] │
│  Notifications    [ON]  │
│  Alertes météo    [ON]  │
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │  🚪 Se déconnecter  │ │  ← Danger #E63946 outline
│ └─────────────────────┘ │
└─────────────────────────┘
```

---

### P16 — ChangePasswordScreen

**Rôle :** Modification du mot de passe.

**Layout :**
```
┌─────────────────────────┐
│ ← Changer mot de passe  │
├─────────────────────────┤
│                         │
│ ┌─────────────────────┐ │
│ │ 🔒 Mot de passe     │ │
│ │    actuel        👁 │ │
│ └─────────────────────┘ │
│ ┌─────────────────────┐ │
│ │ 🔒 Nouveau mdp   👁 │ │
│ └─────────────────────┘ │
│                         │
│  [Indicateur de force]  │
│                         │
│ ┌─────────────────────┐ │
│ │ 🔒 Confirmer     👁 │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │  Modifier           │ │  ← Primary #1B4332
│ └─────────────────────┘ │
└─────────────────────────┘
```

---

## 5. ADMIN WEB PANEL (Flutter Web)

---

### A01 — AdminLoginScreen

**Rôle :** Connexion des utilisateurs internes (admin, BI analyst).

**Layout (centré, web) :**
```
┌─────────────────────────────────────────────────┐
│                                                 │
│                                                 │
│           ┌─────────────────────┐               │
│           │   🫒 OliveCare      │               │
│           │     Admin Panel     │               │
│           │                     │               │
│           │  📧 Email           │               │
│           │  🔒 Mot de passe 👁 │               │
│           │                     │               │
│           │  [  Se connecter  ] │               │
│           └─────────────────────┘               │
│                                                 │
└─────────────────────────────────────────────────┘
```

**Spécifications :**
- Background : `#F1F5F0`
- Card centrale : `#FFFFFF`, max-width 400px, radius 16px, shadow
- Logo : 48px, `#1B4332`
- Bouton : full width, `#1B4332`

---

### A02 — AdminShell (Layout principal)

**Rôle :** Conteneur avec sidebar fixe pour toutes les pages admin.

**Layout :**
```
┌──────────────┬──────────────────────────────────┐
│  🫒 Admin   │  [TopBar: titre page + user info] │
│  OliveCare  ├──────────────────────────────────┤
│             │                                  │
│  📊 Dashboard│                                  │
│  👥 Agricult.│        [Contenu page]            │
│  🔐 Utilisat.│                                  │
│  🏷️ Rôles   │                                  │
│  📈 BI Dash  │                                  │
│             │                                  │
│             │                                  │
│  ──────────  │                                  │
│  👤 Admin    │                                  │
│  🚪 Logout   │                                  │
└──────────────┴──────────────────────────────────┘
```

**Spécifications Sidebar :**
- Width : 240px fixe
- Background : `#1B4332`
- Logo + titre : `#FFFFFF`, padding 24px
- NavItem normal : `#FFFFFF` opacity 0.7, padding 12px 16px
- NavItem actif : background `#2D6A4F`, `#FFFFFF` opacity 1, border-left 3px `#52B788`
- Hover : background `#2D6A4F`
- Séparateur : `#2D6A4F`
- User section bas : nom `#FFFFFF`, rôle chip `#52B788`

---

### A03 — AdminDashboardScreen

**Rôle :** Vue d'ensemble analytique de la plateforme.

**Layout :**
```
┌──────────────┬──────────────────────────────────┐
│   SIDEBAR    │  Dashboard                  📅   │
│              ├──────────────────────────────────┤
│              │ ┌──────┐┌──────┐┌──────┐┌──────┐│
│              │ │  248 ││  32  ││  12  ││ 1204 ││
│              │ │Agric.││Ce mois││Attente││Diagn.││
│              │ └──────┘└──────┘└──────┘└──────┘│
│              │                                  │
│              │ ┌─────────────────┐┌────────────┐│
│              │ │  [Pie Chart]    ││[Line Chart]││
│              │ │  Maladies       ││Inscriptions││
│              │ └─────────────────┘└────────────┘│
│              │                                  │
│              │  Approbations en attente          │
│              │ ┌────────────────────────────────┐│
│              │ │ Nom  │Email│Date│[✅][❌]      ││
│              │ │ Nom  │Email│Date│[✅][❌]      ││
│              │ └────────────────────────────────┘│
└──────────────┴──────────────────────────────────┘
```

**Spécifications KPI Cards :**
- Surface `#FFFFFF`, radius 12px, border `#CDD4C6`
- Icône colorée : Agriculteurs `#1B4332`, Attente `#F4A261`, Diagnostic `#457B9D`
- Card "En attente" : border-left 4px `#F4A261`

---

### A04 — FarmersScreen

**Rôle :** Liste et gestion des comptes agriculteurs.

**Layout :**
```
┌──────────────┬──────────────────────────────────┐
│   SIDEBAR    │  Agriculteurs                    │
│              ├──────────────────────────────────┤
│              │ 🔍 Rechercher...  [Statut ▼]     │
│              ├──────────────────────────────────┤
│              │ Nom│Email│Région│Statut│Actions  │
│              ├────┼─────┼──────┼──────┼─────────┤
│              │ A. │a@.. │Sfax  │🟡Att.│[✅][❌] │
│              │ B. │b@.. │Tunis │🟢App.│[👁][🗑] │
│              │ C. │c@.. │Sousse│🔴Ref.│[✅][🗑] │
│              ├────┴─────┴──────┴──────┴─────────┤
│              │ ← 1 2 3 4 5 →          10/page  │
└──────────────┴──────────────────────────────────┘
```

**Spécifications :**
- Status chips :
  - Approved : `#52B788` bg, `#FFFFFF` text
  - Pending : `#F4A261` bg, `#FFFFFF` text
  - Disapproved : `#E63946` bg, `#FFFFFF` text
- Bouton Approuver : icône ✅ `#52B788`
- Bouton Refuser : icône ❌ `#E63946`
- Bouton Voir : icône 👁 `#457B9D`
- Hover ligne : `#F1F5F0`
- Confirmation dialog avant action critique

---

### A05 — FarmerDetailScreen

**Rôle :** Profil complet d'un agriculteur + ses statistiques.

**Layout :**
```
┌──────────────┬──────────────────────────────────┐
│   SIDEBAR    │ ← Détail agriculteur              │
│              ├──────────────────────────────────┤
│              │ ┌─────────────┐┌────────────────┐│
│              │ │  👤 Avatar  ││  [✅ Approuver] ││
│              │ │  Ahmed B.   ││  [❌ Refuser]   ││
│              │ │  ahmed@...  ││                 ││
│              │ │  Sfax       ││  🟡 Pending     ││
│              │ │  Inscrit:   ││                 ││
│              │ │  01/03/2024 ││                 ││
│              │ └─────────────┘└────────────────┘│
│              │                                  │
│              │  ┌──────┐┌──────┐┌──────┐        │
│              │  │  12  ││  87% ││Saine ││        │
│              │  │Diagn.││Santé ││Domin.││        │
│              │  └──────┘└──────┘└──────┘        │
│              │                                  │
│              │  Derniers diagnostics             │
│              │ ┌────────────────────────────────┐│
│              │ │[img] Oeil paon  92%  15/03  ⚠️││
│              │ │[img] Saine      97%  14/03  ✅││
│              │ └────────────────────────────────┘│
└──────────────┴──────────────────────────────────┘
```

---

### A06 — InternalUsersScreen

**Rôle :** Gestion des comptes admin et analyste BI.

**Layout :**
```
┌──────────────┬──────────────────────────────────┐
│   SIDEBAR    │  Utilisateurs internes [+ Créer] │
│              ├──────────────────────────────────┤
│              │ Nom│Email│Rôle│Statut│Actions    │
│              ├────┼─────┼────┼──────┼───────────┤
│              │ A. │a@.. │ADM │🟢 Act│[✏️][🔴]  │
│              │ B. │b@.. │BI  │🟢 Act│[✏️][🔴]  │
│              │ C. │c@.. │ADM │🔴 Ina│[✏️][🟢]  │
│              └────┴─────┴────┴──────┴───────────┘
│              │                                  │
│              │  [Modal Créer utilisateur]       │
│              │  Nom | Email | Password | Rôle ▼ │
└──────────────┴──────────────────────────────────┘
```

**Spécifications :**
- Rôle badge : Administrateur `#1B4332`, Analyste BI `#457B9D`
- Modal : Surface `#FFFFFF`, overlay dark 50%, radius 16px

---

### A07 — RolesScreen

**Rôle :** Gestion des rôles et permissions.

**Layout :**
```
┌──────────────┬──────────────────────────────────┐
│   SIDEBAR    │  Rôles & Permissions  [+ Créer]  │
│              ├──────────────────────────────────┤
│              │ ┌────────────────────────────────┐│
│              │ │ 👑 Administrateur              ││
│              │ │ Accès complet à la plateforme  ││
│              │ │ [read][write][delete][manage]  ││
│              │ │                    [✏️] [🗑]   ││
│              │ └────────────────────────────────┘│
│              │ ┌────────────────────────────────┐│
│              │ │ 📊 Analyste BI                 ││
│              │ │ Accès dashboard BI uniquement  ││
│              │ │ [read][bi_access]              ││
│              │ │                    [✏️] [🗑]   ││
│              │ └────────────────────────────────┘│
└──────────────┴──────────────────────────────────┘
```

---

### A08 — BIDashboardScreen

**Rôle :** Section BI réservée à l'Analyste BI.

**Layout :**
```
┌──────────────┬──────────────────────────────────┐
│   SIDEBAR    │  BI Dashboard         [⚙️ Config]│
│              ├──────────────────────────────────┤
│              │                                  │
│              │  📊 Tableau de bord BI           │
│              │                                  │
│              │ ┌────────────────────────────────┐│
│              │ │                                ││
│              │ │  [Zone d'affichage du          ││
│              │ │   dashboard BI importé]        ││
│              │ │                                ││
│              │ │  Données de propagation        ││
│              │ │  des maladies par région,      ││
│              │ │  corrélation météo/maladies,   ││
│              │ │  tendances temporelles         ││
│              │ │                                ││
│              │ └────────────────────────────────┘│
│              │                                  │
│              │  [Réservé Analyste BI + Admin]   │
└──────────────┴──────────────────────────────────┘
```

---

## 6. COMPOSANTS RÉUTILISABLES

```
OliveButton
  → Primary: bg #1B4332, text #FFFFFF
  → Secondary: bg transparent, border #1B4332, text #1B4332
  → Danger: bg #E63946, text #FFFFFF
  → Height 48px, radius 8px, full width option

OliveTextField
  → bg #FFFFFF, border #CDD4C6
  → Focus border #1B4332
  → Error border #E63946
  → Height 52px, radius 8px

StatusBadge
  → SAIN: bg #52B788, text #FFFFFF
  → MALADE: bg #E63946, text #FFFFFF
  → PENDING: bg #F4A261, text #FFFFFF
  → Padding 6px 12px, radius 20px

ScoreBar
  → Track: #CDD4C6, height 8px, radius 4px
  → Fill: #52B788 si sain, #E63946 si malade
  → Animated on appear

KPICard
  → Surface #FFFFFF, radius 12px
  → Border #CDD4C6
  → Shadow: 0 2px 8px rgba(0,0,0,0.06)

DiagnosisCard
  → Surface #FFFFFF, radius 12px
  → Border-left 4px colored selon statut
```

---

## 7. PROMPT PRÊT POUR IA DE DESIGN

Copier-coller ce prompt dans Midjourney, DALL-E, Figma AI, ou tout outil de design IA :

---

```
Design a complete mobile app UI kit for "OliveCare",
an AI-powered olive tree health diagnostic app for farmers
in North Africa (Tunisia).

DESIGN STYLE:
- Clean, minimal, professional agricultural app
- Nature-inspired but modern and technical
- Suitable for non-technical farmers (large touch targets, clear labels)
- Material Design 3 influence with custom olive green palette

COLOR PALETTE (use exactly):
- Primary: #1B4332 (dark olive green) — AppBar, primary buttons, sidebar
- Secondary: #2D6A4F (medium olive) — hover states, active states
- Accent: #52B788 (light green) — success states, healthy indicators, charts
- Background: #F1F5F0 (off-white with green tint) — page backgrounds
- Surface: #FFFFFF — cards, modals, inputs
- Danger: #E63946 (red) — delete, sick/diseased, critical alerts
- Warning: #F4A261 (orange) — pending, moderate risk
- Info: #457B9D (blue) — informational, links
- TextPrimary: #1A1A1A — titles, body text
- TextSecondary: #6B7280 — subtitles, placeholders
- Border: #CDD4C6 — thin borders, dividers

TYPOGRAPHY:
- Font: Roboto
- Titles: 24px Bold #1A1A1A
- Body: 14px Regular #1A1A1A
- Captions: 12px #6B7280
- Buttons: 14px SemiBold #FFFFFF

SCREENS TO DESIGN (mobile, 390x844px):

1. SPLASH SCREEN
   Full background #1B4332, centered olive branch logo in white,
   "OliveCare" text 28px bold white, tagline in #52B788,
   subtle loading indicator at bottom

2. MARKETING/LANDING PAGE (scrollable)
   Hero section: gradient #1B4332 to #2D6A4F, 60vh height,
   olive illustration, white headline "Protégez vos oliviers
   avec l'IA", two CTA buttons (white filled + white outline),
   below: 3 feature cards on white background with olive icons,
   how-it-works section with 3 numbered steps,
   final CTA section with #52B788 background

3. LOGIN SCREEN
   #F1F5F0 background, centered layout,
   olive branch logo 80px at top,
   "Bon retour" heading, 2 input fields (white surface,
   #CDD4C6 border, focus #1B4332),
   primary button full-width #1B4332,
   forgot password link in #457B9D,
   register link at bottom

4. REGISTER SCREEN
   #1B4332 AppBar, scrollable form,
   5 input fields (nom, email, phone, region dropdown, password),
   real-time password strength indicator with 4 checkmarks
   (#52B788 valid, #E63946 invalid),
   confirm password field,
   disabled-state primary button until form valid

5. DIAGNOSIS SCREEN (main screen — 3 states)
   STATE A - Calendar view: table_calendar showing current month,
   green dots (#52B788) on healthy-diagnosed days,
   red dots (#E63946) on sick-diagnosed days,
   below: two large square buttons "Caméra" and "Galerie"
   with camera and gallery icons, both in #1B4332

   STATE B - Loading: same calendar, below: centered lottie-style
   leaf animation, "Analyse en cours..." text in #6B7280

   STATE C - Result HEALTHY: calendar with new green dot,
   below: result card with green #52B788 "SAIN" badge,
   score progress bar in green, confidence level chip,
   description text, highlighted conseils box in #F1F5F0

   STATE D - Result SICK: same but red #E63946 "MALADE" badge,
   red progress bar, conseils box with #FFF3F3 background
   and #E63946 left border

6. HISTORY SCREEN
   AppBar "Mes diagnostics" in #1B4332,
   3 filter chips (Tous/Sains/Malades) with active state #1B4332,
   scrollable list of diagnosis tiles:
   each tile has 70x70 rounded image, disease name bold,
   date in #6B7280, status badge right-aligned

7. DASHBOARD SCREEN
   2x2 grid of KPI cards on white surface with colored icons,
   pie chart below with olive color scheme,
   line chart for monthly evolution,
   all on #F1F5F0 background

8. WEATHER SCREEN
   City name and date header,
   large temperature display with weather icon,
   humidity and precipitation row,
   risk level card: green card for low risk (#52B788 bg),
   orange card for moderate (#F4A261 bg),
   red card for high (#E63946 bg),
   with warning message inside

ADMIN WEB PANEL (1440x900px desktop):

9. ADMIN DASHBOARD
   Fixed left sidebar 240px #1B4332 with white nav items,
   active item has #2D6A4F bg and #52B788 left border,
   main area: 4 KPI cards row,
   two charts side by side (pie + line),
   pending approvals table below

10. FARMERS LIST
    DataTable with search bar and status filter dropdown,
    status chips (green approved, orange pending, red disapproved),
    action buttons per row (approve/disapprove/view/delete),
    clean pagination at bottom

DESIGN RULES:
- Border radius: 12px cards, 8px inputs/buttons, 20px chips
- Card elevation: subtle shadow rgba(0,0,0,0.06) 0 2px 8px
- Minimum touch target: 48px height for all interactive elements
- Status badges: always pill-shaped (border-radius 20px)
- Icons: Material Design Icons or Lucide
- No gradients inside cards — only in hero sections
- Spacing system: 8px base unit (8, 16, 24, 32)
- All empty states should have an illustration + descriptive text + CTA button

OUTPUT FORMAT:
High-fidelity mockups, pixel-perfect, production-ready.
Show all screens in a clean presentation layout.
Include both light mode only (no dark mode needed).
Label each screen clearly.
```

---

## 8. RÉSUMÉ — NOMBRE DE PAGES

| Catégorie | Pages | Total |
|---|---|---|
| Public | Splash, Marketing, Login, Register, EmailVerify, ForgotPwd, ResetPwd | 7 |
| Farmer | Home, Diagnosis (4 états), History, DiagnosisDetail, Dashboard, Weather, Notifications, Profile, ChangePwd | 10 |
| Admin Web | AdminLogin, Shell, Dashboard, Farmers, FarmerDetail, InternalUsers, Roles, BIDashboard | 8 |
| **Total** | | **25 pages** |
