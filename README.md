# Lekho Note

Lekho Note is a Flutter note-taking app for capturing and organizing ideas. It has a purple interface, English and Bangla localization, and light and dark themes.

**GitHub Repository:** [nazifanishat09/likho_note_app](https://github.com/nazifanishat09/likho_note_app)

## Features

- Splash screen with saved-session check
- Email/password sign up and login
- Create and edit notes; the title is optional
- Search notes by title or content
- Move notes to Trash, restore them, or permanently delete them
- Drawer and bottom navigation for Home, Trash, and Settings
- About screen with app information
- Light/dark theme and English/Bangla language options
- Secure storage for the authentication token, preferences, and local Trash
- Responsive layouts using ScreenUtil
- Times New Roman typography
- Purple launcher icons for Android, iOS, and Web

## Screenshots

<table>
  <tr>
    <td align="center"><strong>Home</strong><br><img src="screenshots/home-screen.jpeg" width="220" alt="Lekho Note home screen"></td>
    <td align="center"><strong>Note Editor</strong><br><img src="screenshots/note-editor.jpeg" width="220" alt="Lekho Note editor"></td>
    <td align="center"><strong>Trash</strong><br><img src="screenshots/trash-screen.jpeg" width="220" alt="Lekho Note trash screen"></td>
  </tr>
  <tr>
    <td align="center"><strong>Settings</strong><br><img src="screenshots/settings-screen.jpeg" width="220" alt="Lekho Note settings screen"></td>
    <td align="center"><strong>Navigation Drawer</strong><br><img src="screenshots/navigation-drawer.jpeg" width="220" alt="Lekho Note navigation drawer"></td>
    <td align="center"><strong>About</strong><br><img src="screenshots/about-screen.jpeg" width="220" alt="Lekho Note about screen"></td>
  </tr>
  <tr>
    <td align="center"><strong>Splash</strong><br><img src="screenshots/splash-screen.jpeg" width="220" alt="Lekho Note splash screen"></td>
    <td align="center"><strong>Login</strong><br><img src="screenshots/login-screen.jpeg" width="220" alt="Lekho Note login screen"></td>
    <td align="center"><strong>Sign Up</strong><br><img src="screenshots/signup-screen.jpeg" width="220" alt="Lekho Note sign-up screen"></td>
  </tr>
  <tr>
    <td align="center"><strong>Logout Confirmation</strong><br><img src="screenshots/logout-confirmation.jpeg" width="220" alt="Lekho Note logout confirmation dialog"></td>
  </tr>
</table>

## Tech Stack

- Flutter and Dart
- GetX for state management, navigation, and localization
- Dio for HTTP requests
- `flutter_secure_storage` for secure local storage
- `flutter_screenutil` for responsive sizing

The app follows an MVC-style structure: views render the UI, GetX controllers manage application state and workflows, and model classes represent API data.

## Requirements

- Flutter SDK with a Dart SDK compatible with the constraint in `pubspec.yaml`
- Android Studio/Xcode or another Flutter-supported target environment

## Run Locally

From the project directory:

```bash
flutter pub get
flutter run
```

Run static analysis and widget tests:

```bash
flutter analyze
flutter test
```

Build release outputs:

```bash
flutter build apk --release
flutter build appbundle --release
flutter build ios --release
flutter build web --release
```

## Backend API

The API base URL is configured in `lib/config/app_config.dart`:

```text
https://note-app-backend-nd5s.onrender.com
```

### Authentication Endpoints

| Method | Path | Request Fields |
|---|---|---|
| `POST` | `/api/auth/register` | `name`, `email`, `password` |
| `POST` | `/api/auth/login` | `email`, `password` |

### Notes Endpoints

All notes endpoints require a bearer token.

| Method | Path | Purpose |
|---|---|---|
| `GET` | `/api/notes` | List notes |
| `POST` | `/api/notes` | Create a note (`content` required by the app; `title` optional) |
| `GET` | `/api/notes/{id}` | Fetch a note |
| `PUT` | `/api/notes/{id}` | Update a note |
| `DELETE` | `/api/notes/{id}` | Delete a note |

After login, the token is stored using secure storage and sent as `Authorization: Bearer <token>` on API requests. If the API returns `401`, the app clears the saved session and requests login again. Registration may create an account without returning a token; in that case, log in after signing up.

## Project Layout

```text
lib/
  config/          App constants, colors, and API base URL
  controllers/     GetX auth, note, and app-preference controllers
  core/services/   Dio API client and secure storage wrapper
  localization/    English and Bangla translations
  models/          Note and user models
  routes/          Named GetX routes
  views/           Splash, auth, home, editor, Trash, Settings, About
  widgets/         Reusable fields, buttons, cards, and navigation
Font/              Bundled Times New Roman and Roboto font files
```

## Configuration

- Update API host and app colors in `lib/config/app_config.dart`.
- Update API host and app colors in `lib/config/app_config.dart`.
- Add translation keys for both `en` and `bn` in `lib/localization/app_translations.dart`.
- Add or change named routes in `lib/routes/app_routes.dart`.

## App Preview

![Lekho Note App](https://github.com/nazifanishat09/likho_note_app/blob/cc5e2a7f188b34291fe8854355f6e630a48444d6/Lekho%20Note.png)