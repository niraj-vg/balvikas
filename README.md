# BalVikas Tracker 🌱

A Flutter app for tracking child development milestones and vaccine schedules,
built for Anganwadi workers and parents in Maharashtra.

---

## Features

- **Child Registration** – Enter child's name and date of birth
- **Development Milestone Checks** – Age-appropriate yes/no questions across 9 age groups (0–30 months)
- **Traffic-light Result System** – 🟢 Normal / 🟡 Consult Anganwadi Sevika / 🔴 Consult Pediatrician
- **Vaccine Schedule** – Full Indian government vaccine schedule with due dates calculated from DOB
- **Push Notifications** – Automatic reminders 2 days before each vaccine due date (survives reboot)
- **Bilingual (English + Marathi)** – Toggle language from any screen
- **Voice Support** – Questions read aloud (TTS) and answers accepted by voice (STT) in both languages
- **Devanagari Font** – NotoSansDevanagari for proper Marathi rendering

---

## Project Structure

```
lib/
├── main.dart                        ← App entry point, theme, localization
├── models/
│   ├── milestone.dart               ← Milestone data (9 age groups, bilingual questions)
│   └── vaccine.dart                 ← Vaccine schedule + date calculation logic
├── screens/
│   ├── registration_screen.dart     ← Child name + DOB input
│   ├── dashboard_screen.dart        ← Home screen with navigation
│   ├── milestone_screen.dart        ← Development check with voice support
│   └── vaccine_screen.dart          ← Full vaccine schedule list
├── services/
│   ├── notification_service.dart    ← Local notification scheduling
│   ├── vaccine_scheduler.dart       ← Schedules all vaccine notifications
│   └── voice_service.dart           ← TTS + STT service
└── utils/
    └── app_strings.dart             ← All English + Marathi UI strings
```

---

## Setup Instructions

### 1. Install dependencies

```bash
flutter pub get
```

### 2. Add font asset

Download **NotoSansDevanagari-Regular.ttf** from Google Fonts and place it at:
```
assets/fonts/NotoSansDevanagari-Regular.ttf
```

Create the assets/fonts folder if it doesn't exist.

### 3. Run the app (debug)

```bash
flutter run
```

### 4. Build release APK

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

---

## Android Permissions Required

Add these to `android/app/src/main/AndroidManifest.xml`:

| Permission | Reason |
|---|---|
| `RECEIVE_BOOT_COMPLETED` | Re-schedule notifications after phone restart |
| `SCHEDULE_EXACT_ALARM` | Exact timing for vaccine reminders |
| `RECORD_AUDIO` | Voice input (speech-to-text) |

---

## Milestone Age Groups

| Group | Age Range |
|---|---|
| 1 | 0–2 months |
| 2 | 3–4 months |
| 3 | 5–6 months |
| 4 | 7–9 months |
| 5 | 10–12 months |
| 6 | 13–15 months |
| 7 | 16–18 months |
| 8 | 19–24 months |
| 9 | 25–30 months |

---

## Vaccine Schedule (Indian Government Schedule)

| Vaccine | Due At |
|---|---|
| BCG | Birth |
| Hepatitis B | Birth |
| Pentavalent-1 | 2 months |
| Pentavalent-2 | 3 months |
| Pentavalent-3 | 4 months |
| OPV | 6 months |
| Measles / MR | 9 months |
| Vitamin A | 9 months |
| DPT Booster | 16 months |
| DPT | 5 years |
| TT | 10 years |

---

## Result Logic

| No Answers | Result |
|---|---|
| 0 | 🟢 Development Normal |
| 1 | 🟡 Consult Anganwadi Sevika |
| 2 or more | 🔴 Consult Pediatrician Immediately |

---

## Dependencies

```yaml
flutter_localizations: sdk: flutter
intl: ^0.18.1
flutter_local_notifications: ^16.1.0
timezone: ^0.9.2
flutter_tts: ^3.8.5
speech_to_text: ^6.5.1
```

---

## Bug Fixes from Original Code

1. ✅ **Month overflow bug** – `dob.month + vaccine.dueMonth` now uses safe arithmetic with year rollover
2. ✅ **Yes/No answer overcount** – Each question now stores a single answer state (replaces free-incrementing counters)
3. ✅ **Notifications not initialized** – `NotificationService.init()` now called in `main()` before app starts
4. ✅ **Milestone data disconnected** – `MilestoneScreen` now uses full `milestoneDatabase` via `getMilestoneForAge()`
5. ✅ **No vaccine screen** – Added `VaccineScreen` showing all vaccines with upcoming/overdue status
6. ✅ **Unanswered questions** – App warns user before submitting if any question is unanswered
7. ✅ **Language not passed between screens** – `lang` is now passed through all screens correctly
