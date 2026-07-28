<div align="center">

# 🩺 DoctorHub

### Modern Healthcare & Doctor Appointment Flutter Application

<p align="center">
A modern healthcare application built with <b>Flutter</b> using <b>Clean Architecture</b>, <b>BLoC/Cubit</b>, and reusable components to deliver a scalable and maintainable codebase.
</p>

<p align="center">

<img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter"/>
<img src="https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart"/>
<img src="https://img.shields.io/badge/Architecture-Clean-success?style=for-the-badge"/>
<img src="https://img.shields.io/badge/State%20Management-BLoC%20%7C%20Cubit-40C4FF?style=for-the-badge"/>
<img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-blue?style=for-the-badge"/>

</p>

<p align="center">

A professional doctor appointment booking application that allows users to discover doctors, schedule appointments, search specialists, chat with doctors, manage profiles, and access healthcare services through a clean and intuitive interface.

</p>

</div>

---

# 📑 Table of Contents

- Overview
- Features
- Screenshots
- Architecture
- Folder Structure
- Tech Stack
- Packages
- Getting Started
- Roadmap
- Contributing
- Developer
- License

---

# 📖 Overview

DoctorHub is a feature-rich Flutter healthcare application that provides users with an easy way to connect with doctors.

The project demonstrates professional Flutter development practices including:

- Clean Architecture
- Feature-first Structure
- Cubit/BLoC State Management
- Responsive UI
- Reusable Components
- SOLID Principles
- Scalable Codebase

---

# ✨ Features

## 🔐 Authentication

- Login
- Register
- Form Validation
- Forgot Password
- Remember Me
- Social Login UI

---

## 🏠 Home

- Modern Dashboard
- Medical Banner
- Doctor Categories
- Recommendation Doctors
- Bottom Navigation
- Quick Navigation

---

## 🔍 Search

- Search Doctors
- Search Specialities
- Search Results
- Real-time UI

---

## 👨‍⚕️ Doctors

- Doctor List
- Doctor Details
- Recommendation Doctors
- Ratings
- Categories
- Experience
- Available Schedule

---

## 💬 Chat

- Chat List
- Conversation Screen
- Modern Messaging UI

---

## 📅 Appointments

- Upcoming
- Completed
- Cancelled
- Cancel Appointment
- Reschedule Appointment

---

## 👤 Profile

- Personal Information
- Medical Records
- Diagnostic Tests
- Payment
- Settings

---

## 🔔 Notifications

- Notification List
- Recent Activities

---

## 🎨 UI Features

- Responsive Layout
- Material Design 3
- Reusable Widgets
- Custom Components
- Smooth Navigation
- Beautiful Animations

---

# 📸 Screenshots

## 🚀 Authentication

| Login | Register |
|-------|----------|
| <img src="https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/login.png" width="250"/> | <img src="https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/register.png" width="250"/> |

---

## 🏠 Home

| Home | Search |
|------|--------|
| <img src="https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/home.png" width="250"/> | <img src="https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/search.png" width="250"/> |

---

## 👨‍⚕️ Doctors

| Doctor Specialities | Recommendation Doctors |
|--------------------|-------------------------|
| <img src="https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/doctor_speciality.png" width="250"/> | <img src="https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/recommendation_doctors.png" width="250"/> |

| Doctor Details |
|----------------|
| <img src="https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/doctor_details.png" width="250"/> |

---

## 💬 Chat

| Chat List | Chat Conversation |
|----------|-------------------|
| <img src="https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/chat.png" width="250"/> | <img src="https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/chat_details.png" width="250"/> |

---

## 📅 Appointments

| My Appointments |
|-----------------|
| <img src="https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/appointments.png" width="250"/> |

---

## 👤 Profile

| Profile |
|----------|
| <img src="https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/profile.png" width="250"/> | 

---

## 🔔 Notifications

| Notifications |
|---------------|
| <img src="https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/notifications.png" width="250"/> |

---

## ⚙️ Settings

| Settings |
|----------|
| <img src="https://raw.githubusercontent.com/Ahm3dmohamed/doctorhub_app/development/assets/images/settings.png" width="250"/> |

---

# 🏗 Architecture

The application follows **Clean Architecture** to separate business logic from presentation and data layers.

```
Presentation
      │
      ▼
Domain
      │
      ▼
Data
```

---

# 📂 Folder Structure

```
lib
│
├── core
│   ├── constants
│   ├── routes
│   ├── services
│   ├── themes
│   ├── utils
│   └── widgets
│
├── features
│   ├── auth
│   ├── home
│   ├── search
│   ├── doctor_speciality
│   ├── recommendation_doctor
│   ├── appointment
│   ├── profile
│   ├── notification
│   ├── chat
│   └── settings
│
└── main.dart
```

Each feature follows:

```
feature
│
├── data
│
├── domain
│
└── presentation
    ├── cubit
    ├── pages
    └── widgets
```

---

# 🚀 Tech Stack

- Flutter
- Dart
- Clean Architecture
- Cubit / flutter_bloc
- Dependency Injection
- REST API
- Responsive Design
- Material Design 3

---

# 📦 Packages

```yaml
flutter_bloc
equatable
dio
get_it
intl
flutter_svg
cached_network_image
google_fonts
```

---

# 🎯 Design Principles

- Clean Architecture
- SOLID Principles
- Feature-first Architecture
- Separation of Concerns
- DRY Principle
- Reusable Widgets
- Maintainable Code
- Scalable Codebase

---

# 🚀 Getting Started

## Clone Repository

```bash
git clone https://github.com/Ahm3dmohamed/doctorhub_app.git
```

---

## Navigate

```bash
cd doctorhub_app
```

---

## Install Packages

```bash
flutter pub get
```

---

## Run

```bash
flutter run
```

---

# 📁 Assets Structure

```
assets/images
│
├── splash_screen.png
├── login.png
├── register.png
├── home.png
├── search.png
├── doctor_speciality.png
├── recommendation_doctors.png
├── doctor_details.png
├── appointments.png
├── chat.png
├── chat_details.png
├── profile.png
├── notifications.png
└── settings.png
```

---

# 🛣 Roadmap

### ✅ Completed

- Authentication
- Home
- Search
- Doctor Categories
- Recommendation Doctors
- Profile
- Appointments
- Notifications
- Chat UI
- Clean Architecture
- Cubit State Management

### 🚧 Coming Soon

- Firebase Authentication
- Real Backend Integration
- Push Notifications
- Video Consultation
- Voice Call
- Online Payments
- Doctor Reviews
- Medical Reports
- Dark Mode
- Localization
- AI Medical Assistant

---

# 🤝 Contributing

Contributions are welcome!

1. Fork the repository

2. Create your feature branch

```bash
git checkout -b feature/new-feature
```

3. Commit your changes

```bash
git commit -m "feat: add new feature"
```

4. Push

```bash
git push origin feature/new-feature
```

5. Open a Pull Request

---

# 👨‍💻 Developer

<div align="center">

## Ahmed Mohamed

### Flutter Mobile Engineer

💙 Passionate about building scalable, maintainable, and beautiful Flutter applications using modern software architecture.

### Skills

Flutter • Dart • Clean Architecture • Cubit • BLoC • Firebase • REST APIs • Responsive UI • Git • GitHub

</div>

---

# ⭐ Support

If you found this project useful, please consider giving it a ⭐ on GitHub.

It helps support the project and motivates future development.

---

# 📄 License

This project is licensed under the **MIT License**.

---

<div align="center">

## Built with ❤️ using Flutter

### ⭐ Don't forget to Star the Repository ⭐

</div>