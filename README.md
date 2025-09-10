# Maher Bet Analyzer – Admin Panel (Flutter Web)

This project is a **responsive admin panel** built with **Flutter Web** and **Firebase**.
It allows easy management of licenses for the **Maher Bet Analyzer** app without needing to manually handle Firebase or JSON.

---

## Demo

A live demo can be accessed (if hosted) at:
\[Insert your demo URL here]

---

## Features

* Real-time license management using Firebase Realtime Database
* Modern, responsive dashboard UI
* Easy license addition, deletion, and updates
* Cross-platform support with Flutter Web

---

## Tech Stack

* **Flutter Web**
* **Firebase (Realtime Database & Hosting)**
* **Dart**
* **HTML/CSS**

---

## Setup Instructions

To run this project locally:

1. **Clone the repository**

```bash
git clone https://github.com/your-username/maher-admin-panel.git
cd maher-admin-panel
```

2. **Install dependencies**

```bash
flutter pub get
```

3. **Add Firebase credentials**

   The project requires Firebase configuration. You must provide your own Firebase project credentials in the following files:

   * **lib/main.dart**

```dart
FirebaseOptions(
  apiKey: "<YOUR_API_KEY>",
  authDomain: "<YOUR_AUTH_DOMAIN>",
  databaseURL: "<YOUR_DATABASE_URL>",
  projectId: "<YOUR_PROJECT_ID>",
  storageBucket: "<YOUR_STORAGE_BUCKET>",
  messagingSenderId: "<YOUR_MESSAGING_SENDER_ID>",
  appId: "<YOUR_APP_ID>",
  measurementId: "<YOUR_MEASUREMENT_ID>"
)
```

* **web/index.html**

```html
<script type="module">
  const firebaseConfig = {
    apiKey: "<YOUR_API_KEY>",
    authDomain: "<YOUR_AUTH_DOMAIN>",
    databaseURL: "<YOUR_DATABASE_URL>",
    projectId: "<YOUR_PROJECT_ID>",
    storageBucket: "<YOUR_STORAGE_BUCKET>",
    messagingSenderId: "<YOUR_MESSAGING_SENDER_ID>",
    appId: "<YOUR_APP_ID>",
    measurementId: "<YOUR_MEASUREMENT_ID>"
  };
</script>
```

> ⚠️ Make sure your Firebase project has **Realtime Database** enabled and proper security rules applied.

4. **Run the project**

```bash
flutter run -d chrome
```

---

## Notes

* Remove all credentials before pushing to a public repository.
* This project is intended for educational and demo purposes.
* Users must provide their own Firebase credentials to run it.

---

