# hospital_app

A Flutter hospital/clinic management application backed by Firebase.

## Getting Started

### Prerequisites

- Flutter SDK
- Firebase project (Firestore, Auth, Cloud Messaging, Cloud Functions)

### Configuration

Sensitive configuration is not committed to this repository. Before running the app:

1. Generate the Firebase configuration files (ignored by git):

   ```bash
   flutterfire configure
   ```

   This creates `lib/firebase_options.dart` and `android/app/google-services.json`.

2. Android release signing: create `android/key.properties` and place your keystore (e.g. `android/app/upload-keystore.jks`). See `android/.gitignore` for the expected paths.

3. Deploy the push gateway function:

   ```bash
   cd functions/push-gateway && npm install
   firebase deploy --only functions
   ```

### API keys (dart-define)

The SMS and WhatsApp API credentials are read at build/run time via `--dart-define`:

| Variable | Description |
| --- | --- |
| `SMS_API_KEY` | Airtel SMS API key |
| `ULTRAMSG_TOKEN` | UltraMsg instance token |
| `WHATSAPP_CLOUD_API_TOKEN` | WhatsApp Cloud API bearer token |
| `WHATSAPP_PHONE_NUMBER_ID` | WhatsApp Cloud API phone number ID (optional, defaults to the project number) |

Example:

```bash
flutter run \
  --dart-define=SMS_API_KEY=your_sms_key \
  --dart-define=ULTRAMSG_TOKEN=your_ultramsg_token \
  --dart-define=WHATSAPP_CLOUD_API_TOKEN=your_cloud_api_token
```

### Build & Run

```bash
flutter pub get
flutter run
```

## Resources

- [Flutter documentation](https://docs.flutter.dev/)
- [Firebase Flutter setup](https://firebase.google.com/docs/flutter/setup)
