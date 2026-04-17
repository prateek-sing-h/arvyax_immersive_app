# 🌿 ArvyaX Immersive Session App

A minimal, calm, and premium Flutter application that recreates the ArvyaX immersive experience — from ambience exploration to mindful reflection.

---

## 📱 Features

### 🏡 Ambience Library

* Displays a curated list of ambiences from local JSON
* Search functionality (client-side)
* Tag-based filtering (Focus, Calm, Sleep, Reset)
* Clean empty state handling

### 🌄 Ambience Details

* Hero image, title, duration, and description
* Sensory chips (e.g., Breeze, Warm Light, Mist)
* Start Session button

### 🎧 Session Player

* Play / Pause audio
* Looping audio playback using `just_audio`
* Session timer independent of audio loop
* Seek bar with elapsed and total time
* Calm background visuals
* End session with confirmation dialog

### 📌 Mini Player

* Persistent mini-player when session is active
* Displays title, play/pause, and progress
* Accessible from Home and Details screens

### 📝 Reflection Journal

* Prompt-based journaling:

  > “What is gently present with you right now?”
* Mood selection:

    * Calm
    * Grounded
    * Energized
    * Sleepy
* Save reflections locally

### 📚 Journal History

* List of saved entries with:

    * Date & time
    * Ambience title
    * Mood
    * Text preview
* Empty state handling
* Detail view for full entry

---

## 💾 Persistence

Local storage implemented using **Hive**.

Stored data:

* Journal entries
* Active session state (for restoring mini-player)

---

## 🧠 Architecture

The project follows **clean architecture principles** with clear separation of concerns.

### 📁 Folder Structure

```plaintext
lib/
  data/
    models/
    repositories/
  features/
    ambience/
    player/
    journal/
  shared/
    widgets/
    theme/
  main.dart
```

---

## 🔄 Data Flow

```plaintext
UI → Riverpod Controller → Repository → Hive (local storage)
```

* UI triggers actions
* Controllers manage state (Riverpod)
* Repositories handle data logic
* Hive persists data locally

---

## ⚙️ State Management

**Riverpod** is used for:

* Global session state
* Player state
* Journal state

### Why Riverpod?

* Scalable and testable
* Clear separation from UI
* Better dependency management

---

## 📦 Packages Used

| Package          | Purpose                      |
| ---------------- | ---------------------------- |
| flutter_riverpod | State management             |
| just_audio       | Audio playback               |
| hive             | Local database               |
| hive_flutter     | Flutter integration for Hive |
| path_provider    | File system access           |

---

## 🎨 UI & UX

* Minimal and calming design
* Soft color palette and spacing
* Rounded corners and smooth layouts
* Responsive across different screen sizes
* Focus on usability over visual complexity

---

## ✨ Bonus Implemented

✅ Haptic feedback

* Triggered on:

    * Play / Pause
    * Save journal

---

## 🚀 How to Run

```bash
git clone <your-repo-link>
cd arvyax_immersive_app
flutter pub get
flutter run
```

---

## 📂 Assets

* Ambiences loaded from `assets/ambiences.json`
* Audio files stored in `assets/audio/`
* Images stored in `assets/images/`

---

## ⚖️ Tradeoffs & Improvements

Given more time, I would:

* Improve animations (breathing gradient / subtle motion)
* Add lifecycle handling (pause/resume session in background)
* Enhance UI polish and transitions
* Add unit and widget tests
* Optimize audio handling for edge cases
* Improve accessibility (dynamic text scaling)

---

## 🎯 Key Focus Areas

* Clean and scalable architecture
* Stable audio playback
* Reliable persistence
* Thoughtful and minimal UX

---

## 👤 Author

Prateek Singh
