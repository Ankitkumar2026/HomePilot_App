# 🏠 HomePilot IoT System

A complete **ESP32 + Flutter IoT Home Automation System** with remote access, authentication, and modern UI.

---

## 🚀 Features

* 📱 Flutter Mobile App (Android)
* 🌐 Control from anywhere (via ngrok)
* 🔐 Token-based authentication
* 💡 Device control (LED, Fan, Motor)
* 🎨 Modern UI Dashboard
* ⚡ Real-time API communication

---

## 🧰 Tech Stack

### Embedded

* ESP32 (ESP-IDF)
* C Programming
* HTTP Server

### Mobile App

* Flutter
* Dart
* REST API

---

## 📁 Project Structure

```
HomePilot-IoT/
├── esp32_firmware/
├── flutter_app/
```

---

## 🔌 ESP32 Setup

### 1. Configure WiFi

Edit:

```
main/main.c
```

```c
#define WIFI_SSID "YOUR_WIFI"
#define WIFI_PASS "YOUR_PASSWORD"
```

---

### 2. Build & Flash

```bash
idf.py build
idf.py flash
idf.py monitor
```

---

## 🌍 Enable Remote Access

Install ngrok:

```bash
ngrok http 80
```

Copy URL like:

```
https://abc123.ngrok-free.dev
```

---

## 📱 Flutter App Setup

### 1. Install dependencies

```bash
flutter pub get
```

---

### 2. Update API URL

Edit:

```
lib/services/api_service.dart
```

```dart
static const String base = "https://your-ngrok-url";
```

---

### 3. Run App

```bash
flutter run
```

---

## 📦 Build APK

```bash
flutter build apk --release
```

Output:

```
build/app/outputs/flutter-apk/app-release.apk
```

---

## 🔐 API Endpoints

| Endpoint             | Description       |
| -------------------- | ----------------- |
| `/toggle`            | Toggle LED        |
| `/brightness?val=50` | Set brightness    |
| `/status`            | Get device status |

---

## 🎯 Future Improvements

* 🏠 Room-wise control (Living Room, Bedroom)
* ❄️ AC Control
* 💡 Multiple lights
* 📊 Dashboard analytics
* 🔐 Login system (JWT)
* ☁️ Cloud backend (Firebase / AWS)
* 🔄 OTA updates for ESP32

---

## 👨‍💻 Author

Ankit Kumar
IoT | Embedded C | Flutter | MERN Stack

---

## ⭐ If you like this project

Give it a ⭐ on GitHub!
