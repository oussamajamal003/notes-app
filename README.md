# Secure Notes Application

# 📌 Description
A cross-platform, secure note-taking application built with Flutter. Designed with an offline-first architecture, it provides users with instantaneous Create, Read, Update, and Delete (CRUD) operations. The application features a custom local authentication system ensuring data privacy, and it seamlessly scales across mobile, desktop, and web environments using the high-performance Isar local database (v4). 

# 🧱 Tech Stack
- **Frontend Framework:** Flutter & Dart
- **State Management:** Provider
- **Local Database:** Isar Database v4 (leveraging SQLite on mobile/desktop and IndexedDB/WASM on the Web)
- **Cryptography:** 'crypto' package (SHA-256 for secure password hashing)
- **Storage:** 'shared_preferences' (for session persistence)
- **UI & Typography:** Google Fonts, Cupertino Icons

# 🗂️ Project Structure
The lib/ directory is modularized to separate concerns efficiently:

`	ext
lib/
├── components/          # Reusable UI widgets (e.g., Drawer, standard tiles)
├── models/              # Database schemas (User, Note) and Isar initialization logic
├── pages/               # Application screens (Login, Notes List, Settings, Auth Wrapper)
├── services/            # Business logic and external integrations (AuthService)
├── theme/               # Application-wide theming (Light mode, Dark mode, ThemeProvider)
├── widgets/             # Specialized widgets (e.g., AvatarDropdown)
└── main.dart            # App entry point, MultiProvider setup
`

# ⚙️ Installation & Setup
### Prerequisites
- **Flutter SDK:** version ^3.7.0 minimum.
- **Dart SDK:** compatible with the Flutter version.
- **Android Studio / Xcode:** For mobile emulation.
- **Google Chrome:** For web execution.

### Steps to Run Locally
1. **Clone the repository:**
   `ash
   git clone <repository_url>
   cd notes_application
   `
2. **Install dependencies:**
   `ash
   flutter pub get
   `
3. **Generate Isar Code (if missing):**
   `ash
   dart run build_runner build --delete-conflicting-outputs
   `
4. **Run the application:**
   - **For Web:**
     `ash
     flutter run -d chrome
     `
   - **For Mobile/Desktop:**
     `ash
     flutter run
     `

# ▶️ Usage
### User Flow:
1. **Onboarding:** Upon opening the app, you arrive at the Authentication screen.
2. **Sign Up:** Navigate to the "Sign Up" tab to create a new user profile by providing a username, email, and password. 
3. **Login:** Return to the "Login" tab to access your secure workspace.
4. **Dashboard:** Once authenticated, you will see the Notes Dashboard. 
5. **Manage Notes:** Use the Floating Action Button to create a note. Tap existing notes to edit or delete them.
6. **Settings:** Open the side drawer to toggle Light/Dark Mode.
7. **Logout:** Click your avatar in the app bar to access the dropdown and log out of your session securely.

# 🔑 Features
- **Local Authentication:** Custom registration and login flow utilizing local Isar storage and SHA-256 password hashing.
- **Session Persistence:** Remembers logged-in users across app restarts using Shared Preferences.
- **Instantaneous CRUD:** Powered by Isar Database v4, notes save and fetch in milliseconds.
- **Dynamic Theming:** Seamless global toggle between Light and Dark mode using the Provider pattern.
- **Cross-Platform Compatibility:** Runs flawlessly on Mobile, Desktop natively, and Web (compiled to WASM/IndexedDB).
- **Responsive Navigation:** Interactive Custom UI Drawer and Avatar Dropdown menus.

# 🧪 Testing
The project includes standard Flutter testing configurations. Ensure the app compiles and models generate successfully.
To run the automated test suites:
`ash
flutter test
`

# 📡 API Documentation
*This system operates fully offline.* No external REST APIs or GraphQL endpoints are used out of the box. All database operations are handled locally by the Isar SQLite implementation.

# 🗄️ Database Design
The local database utilizes **Isar v4 Core**.

### User Collection
| Field | Type | Description |
|-------|------|-------------|
| id | int | Primary Key (Auto-incremented) |
| email | String | Indexed (Unique), user contact |
| username | String | User display name |
| passwordHash | String | SHA-256 hashed string for validation |
| vatarPath | String? | Optional profile image path |

### Note Collection
| Field | Type | Description |
|-------|------|-------------|
| id | int | Primary Key (Auto-incremented) |
| 	ext | String | Content payload of the note |

*Note: User to Note relationships are loosely coupled. In the current iteration, notes are stored globally on the local device context.*

# 🚀 Deployment
### Web Deployment
1. Build the web payload using WASM:
   `ash
   flutter build web --wasm
   `
2. Deploy the uild/web folder to Firebase Hosting, Vercel, or GitHub Pages.

### Android / iOS Deployment
1. Update versioning in pubspec.yaml.
2. Generate app bundles:
   `ash
   flutter build appbundle
   flutter build ipa
   `
3. Upload to Google Play Console and Apple App Store.

# ⚠️ Known Issues / Limitations
- **Local Storage Scope:** Because it is an offline-first app, deleting browser cache (on Web) or clearing app data (on Mobile) will result in wiping the user definitions and notes. 
- **Database Threading:** Multi-Isolate sync logic is not heavily optimized for massive datasets exceeding 1,000,000+ notes.
- **Image Persistence:** Avatar uploads are restricted to structural paths.

# 🔮 Future Improvements
- **Cloud Synchronization:** Implement Firebase Auth and Firestore to sync local SQLite data to the cloud.
- **Rich Text Editor:** Add markdown parsing or a rich-text widget for bolding/listing notes.
- **Note Categorization:** Add Folders and Tags relationships directly into the Isar schemas.
- **User Segregation:** Link the Note collection strongly to the User collection so multiple users on one device see only their specific notes.

# 🤝 Contributing
Contributions are what make the open-source community such an amazing place to learn, inspire, and create.
1. Fork the Project.
2. Create your Feature Branch (git checkout -b feature/AmazingFeature).
3. Commit your Changes (git commit -m 'Add some AmazingFeature').
4. Push to the Branch (git push origin feature/AmazingFeature).
5. Open a Pull Request.

# 📄 License
Distributed under the MIT License. See LICENSE for more information.

