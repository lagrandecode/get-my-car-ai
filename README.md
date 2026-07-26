# Get My Car AI

**The smartest way to protect, locate and understand your vehicle.**

Get My Car AI is a **Vehicle Intelligence Platform** — not just a GPS tracker. It combines hardware, cloud infrastructure, AI-powered insights, and a polished mobile experience into a subscription-based ecosystem for consumers, families, and fleets.

---

## Vision

Rather than selling "a GPS tracker," we sell an ecosystem:

- Beautiful Flutter app (iOS / Android)
- Smart GPS tracker hardware
- Reliable cloud platform
- AI-powered vehicle insights
- Subscription service
- Firmware updates over the air (OTA)

---

## Overall Architecture

```text
                        ┌──────────────────────┐
                        │     Flutter App      │
                        │  iOS / Android       │
                        └──────────┬───────────┘
                                   │
                        HTTPS / WebSocket
                                   │
                 ┌─────────────────▼─────────────────┐
                 │           API Gateway             │
                 └─────────────────┬─────────────────┘
                                   │
        ┌──────────────────────────┼──────────────────────────┐
        │                          │                          │
        ▼                          ▼                          ▼
 Authentication              Vehicle Service            Subscription Service
 Firebase Auth               Vehicle Registry           RevenueCat / Stripe
        │                          │
        └──────────────┬───────────┘
                       ▼
                 Firebase Firestore
                       │
        ┌──────────────┼────────────────┐
        ▼              ▼                ▼
 Live Location     Trips History     Alerts
        │
        ▼
 Cloud Functions
        │
        ▼
 Push Notifications
```

---

## Hardware

```text
┌─────────────────────────────────────────────┐
│          GET MY CAR TRACKER                 │
├─────────────────────────────────────────────┤
│ ESP32                                       │
│ LTE Module (SIM7670G / SIM7600 / A7670)     │
│ GPS                                         │
│ Nano SIM / eSIM                             │
│ Accelerometer                               │
│ Gyroscope                                   │
│ Bluetooth                                   │
│ Battery                                     │
│ Battery Management                          │
│ USB-C Charging                              │
│ Waterproof Enclosure                        │
└─────────────────────────────────────────────┘
```

---

## Device Software

```text
Power On
    ↓
Read GPS
    ↓
Read Motion Sensor
    ↓
If Moving → Send GPS every 5 seconds
    ↓
If Not Moving → Sleep
    ↓
Wake every 30 minutes → Send Heartbeat
```

---

## Backend

```text
Tracker
    ↓
HTTPS / MQTT
    ↓
API
    ↓
Validate Device Token
    ↓
Save Location
    ↓
Update Vehicle Status
    ↓
Trigger Alerts
    ↓
Firebase
```

---

## Firestore Data Model

```
users/
    {userId}

vehicles/
    {vehicleId}

trackers/
    {trackerId}

locations/
    {trackerId}/
        {timestamp}/
            latitude
            longitude
            speed

trips/
    {tripId}

alerts/
    {alertId}

subscriptions/
    {subscriptionId}
```

---

## Pairing Flow

```text
Buy Tracker
    ↓
Scan QR Code
    ↓
Tracker ID Found
    ↓
Assign to User
    ↓
Activate SIM
    ↓
Ready
```

---

## Real-time Tracking

```text
Tracker → GPS → 4G → Firebase → Flutter App → Google Maps
```

---

## AI Engine

```text
Movement Detection
    ↓
Trip Analysis
    ↓
Parking Detection
    ↓
Theft Detection
    ↓
Driving Behaviour
    ↓
Predictions
    ↓
Push Notification
```

### AI Features

| Feature | Example Notification |
|---------|---------------------|
| **Parking** | "You parked at Yorkdale Mall on Level P2." |
| **Theft** | "Vehicle moved unexpectedly at 2:18 AM." |
| **Tow Detection** | "Vehicle appears to be transported." |
| **Battery** | "Tracker battery is below 20%." |
| **Driving** | "Average speed today: 72 km/h." |
| **History** | "You drove 680 km this week." |

---

## App Dashboard

```text
Vehicle
    ↓
Current Location
    ↓
Trips
    ↓
Driving
    ↓
Alerts
    ↓
Settings
```

---

## Subscription Tiers

### Starter
- Live GPS
- Parking detection
- History

### Pro
- Tow alerts
- Theft alerts
- Geofence
- AI Assistant

### Fleet
- Multiple vehicles
- Driver reports
- Export

---

## OTA Updates

```text
Flutter App → Upload Firmware → Cloud → Tracker → Firmware Update
```

---

## Security

```text
JWT → TLS → Device Certificate → Encrypted Location → Firebase Rules
```

---

## Manufacturing Roadmap

```text
Prototype → LILYGO → Custom PCB → Injection Mold → Mass Production
```

---

## Long-Term Vision (v2)

Once the core tracker is proven, expand hardware and platform capabilities:

- Dash camera integration
- Bluetooth precision finding in parking garages
- OBD-II version for vehicle diagnostics
- Apple Watch and Wear OS support
- Family sharing
- Fleet dashboard for businesses
- SOS / emergency button
- Optional remote buzzer and LED for nearby vehicle location

---

## Repository Structure

```
.
├── README.md          # System design (this file)
├── app/               # Flutter mobile app (iOS / Android)
├── hardware/          # Waveshare ESP32-S3 SIM7670G firmware
├── backend/           # Cloud Functions & API (future)
└── docs/              # Additional documentation (future)
```

---

## Getting Started

### 1. Hardware (Waveshare ESP32-S3 SIM7670G)

USB power is enough for bring-up (no 18650 yet).

```text
hardware/01_at_bridge      → type AT commands to the modem
hardware/02_bringup_check  → auto network + GPS check
```

Full steps: [`hardware/README.md`](hardware/README.md)

### 2. Flutter App

```bash
cd app
flutter pub get
flutter run
```

---

## License

Proprietary — All rights reserved.
