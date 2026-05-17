# 💳 Flutter PayPal Payment Gateway Integration

A clean, modern, and high-performance Flutter integration of the **PayPal REST API** using a secure WebView checkout flow. This project provides a robust foundation for handling in-app digital payments, subscription setups, or checkout transactions within mobile applications.

---

## ✨ Features

- ⚡ **Seamless WebView Checkout:** Utilizes the high-performance `webview_flutter` package for secure, frictionless sandbox payment approvals.
- 📦 **Pure REST Integration:** Bypasses bloated native SDK dependencies by communicating directly with the official PayPal REST APIs (v1).
- 🔗 **Smart Callbacks:** Robust callback handling for transaction completion (`onFinish`), cancellations, and payment execution phases.
- 🛠️ **Fully Configured Sandbox Environment:** Out-of-the-box pre-configured sandbox routing for stress-free developer testing.
- ⚙️ **Cross-Drive Optimization:** Tailored configuration for developers working on Windows environments with separate drive workspaces (D: to C: drive setups).

---

## 🛠️ Technology Stack

- **Framework:** Flutter (v3.x+) & Dart
- **State Management / Widgets:** Stateful/Stateless Material 3 components
- **HTTP Clients:** `http` & `http_auth` (for secure OAuth 2.0 Basic Authentication)
- **WebView:** `webview_flutter` (v4.x+)

---

## 📂 Project Structure

```bash
lib/
├── main.dart             # Application entry point & simple Home Screen trigger
├── payment_screen.dart   # Interactive WebView controller that handles callbacks & URLs
└── paypal_service.dart   # API Service layer managing OAuth token, createPayment & executePayment
```

---

## 🚀 Getting Started & Configuration

Follow these step-by-step instructions to set up the project locally and link your PayPal developer credentials.

### 1. Prerequisites

Ensure you have the Flutter SDK and an Android/iOS emulator configured on your machine.

### 2. Add PayPal Developer Credentials

To authorize sandbox transactions, you need your own PayPal Developer keys.

1. Go to the [PayPal Developer Dashboard](https://developer.paypal.com/) and sign in.
2. Under **Apps & Credentials**, toggle to **Sandbox** mode and click **Create App**.
3. Copy your **Client ID** and **Secret**.
4. Open the [lib/paypal_service.dart](lib/paypal_service.dart) file and update lines 8-9 with your credentials:

```dart
// lib/paypal_service.dart
class PaypalServices {
  String domain = "https://api.sandbox.paypal.com";

  String clientId = "YOUR_CLIENT_ID_HERE";
  String secret = "YOUR_CLIENT_SECRET_HERE";
  
  // ... rest of code
}
```

### 3. Build Optimization (For Multi-Drive Windows Environments)

If your project is saved on a secondary drive (e.g., `D:`) while the Flutter SDK/Pub cache is on your primary OS drive (e.g., `C:`), Gradle's incremental Kotlin compilation may throw path mismatch errors. 

This project comes pre-configured with a fix in [android/gradle.properties](android/gradle.properties):

```properties
# android/gradle.properties
kotlin.incremental=false
```
*Disabling incremental Kotlin compilation bypasses the drive relative-path checking, ensuring smooth, error-free builds.*

---

## 📲 Run & Test on Emulator

To compile and launch the application directly on your connected emulator:

```bash
# Clean previous build artifacts
flutter clean

# Fetch project dependencies
flutter pub get

# Launch the app on your active emulator
flutter run
```

### 💳 Testing the Sandbox Flow

1. Once the app launches, tap **"Pay with PayPal"**.
2. The secure sandbox checkout WebView page will load.
3. Log in using a **PayPal Sandbox Buyer Account** (you can create one under the *Accounts* tab in the PayPal Developer Dashboard).
4. Approve the payment and wait for the auto-redirection to complete.
5. The transaction ID will be printed to your debug console, confirming a successful checkout!

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the issues page or submit pull requests.
