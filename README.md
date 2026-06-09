# 🤟 SignEasy

> An offline Nigerian Sign Language (NSL) translator built with Flutter and Dart.

---

## Overview

SignEasy is a mobile application designed to bridge the communication gap between the Deaf community and hearing individuals in Nigeria. It provides a simple, accessible reference for Nigerian Sign Language phrases and the full A–Z fingerspelling alphabet — all available offline, with no account or internet connection required.

---

## Screenshots

> _Add screenshots to this section after building the APK._

---

## The Problem

An estimated 4 million Nigerians live with hearing impairment, yet most hearing Nigerians have no knowledge of Sign Language. This communication barrier limits the ability of Deaf individuals to access healthcare, education, markets, and emergency services on equal terms. SignEasy was built to lower that barrier — one sign at a time.

---

## Features

- 🗂️ **Categorised Phrases** — 40 everyday phrases across 5 categories: Greetings, Emergency, Market, School, and Health
- 🔤 **Full A–Z Alphabet** — Complete fingerspelling guide with step-by-step hand shape descriptions for all 26 letters
- 🔍 **Instant Search** — Search any word or phrase across all categories in real time
- ⭐ **Bookmarks** — Save frequently used signs for quick access
- 🎨 **Colour-Coded Categories** — Each category has a distinct colour for fast visual scanning
- 📴 **100% Offline** — All data is bundled with the app; no internet required
- ♿ **Accessibility-First Design** — High contrast dark UI, large tap targets, and clear readable text

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter 3.x |
| Language | Dart |
| Local Storage | shared_preferences |
| ID Generation | uuid |

---

## Project Structure

```
lib/
├── main.dart                        # App entry point
├── models/
│   └── sign.dart                    # Sign data model
├── data/
│   └── signs_data.dart              # All 50 signs and categories bundled offline
├── services/
│   └── bookmark_service.dart        # Bookmark persistence via SharedPreferences
└── screens/
    ├── home_screen.dart              # Grid view, search bar, category filter chips
    ├── sign_detail_screen.dart       # Full gesture description and practice tip
    ├── bookmarks_screen.dart         # Saved signs list
    └── about_screen.dart             # App mission and credits
```

---

## Signs Included

| Category | Signs |
|---|---|
| Greetings | 8 |
| Emergency | 8 |
| Market | 8 |
| School | 8 |
| Health | 8 |
| Alphabet (A–Z) | 26 |
| **Total** | **50** |

---

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Android Studio (for Android SDK)
- VS Code with Flutter extension

### Installation

```bash
# 1. Create a new Flutter project
flutter create signeasy_app

# 2. Replace the lib/ folder and pubspec.yaml with the files from this repository

# 3. Install dependencies
cd signeasy_app
flutter pub get

# 4. Run on emulator or connected device
flutter run
```

### Build APK

```bash
flutter build apk --release
```

APK location:
```
build/app/outputs/flutter-apk/app-release.apk
```

---

## Architecture

- **Model** — defines the `Sign` data structure with word, category, gesture emoji, step-by-step description, and usage example
- **Data** — all 50 signs are stored as compile-time constants, bundled directly with the app for full offline access
- **Service** — handles bookmark persistence using SharedPreferences, abstracting storage from the UI
- **Screens** — stateful widgets managing navigation, search, filtering and bookmarking

---

## Social Impact

SignEasy was built specifically for the Nigerian context, using everyday language scenarios familiar to Nigerian users — market bargaining, NEPA emergencies, school interactions, and community health situations. It is designed to be useful both for Deaf individuals communicating with hearing people, and for hearing individuals learning to communicate with the Deaf community.

---

## Developer

**Israel Olukayode**
Built with Flutter & Dart — for the Deaf and Hard of Hearing community in Nigeria.
© 2025 Israel Olukayode. All rights reserved.
