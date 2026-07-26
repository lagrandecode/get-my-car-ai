# Flutter app — Get My Car AI

Vehicle Intelligence Platform mobile client (iOS / Android).

## Run

```bash
cd app
flutter pub get
flutter run
```

## Structure

```text
lib/
  main.dart
  app.dart
  theme/           Brand theme (teal / asphalt)
  models/          Vehicle, Trip, Alert
  data/            DemoStore (swap for Firebase later)
  screens/         Vehicle · Trips · Alerts · Settings shell
  widgets/         Map placeholder, chips, headers
```

## Tabs

| Tab | Purpose |
|-----|---------|
| Vehicle | Last location, parking, tracker battery, Find my car |
| Trips | Trip history (demo) |
| Alerts | Parking / battery / AI alerts (demo) |
| Settings | Auth, tracker, subscription stubs |

## Next

1. Firebase Auth + Firestore live location  
2. `google_maps_flutter` with API key  
3. QR pairing for Waveshare tracker  
