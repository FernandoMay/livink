# Livink

Flutter product search app with Cupertino UI.

**Brand:** Livink — product discovery  
**Primary Color:** Coral (#FF6B6B)

## Stack

- **Flutter** — Cross-platform mobile app (Material 3 with Cupertino widgets)
- **HTTP** — REST API communication
- **Mockito** — Unit testing

## Quick Start

```bash
flutter pub get
flutter run
```

## Testing

```bash
flutter test
```

## CI/CD

GitHub Actions workflow at `.github/workflows/flutter.yml` runs on every push/PR to `main`:

- `flutter pub get`
- `flutter analyze`
- `flutter test`
- `flutter build apk --debug`
