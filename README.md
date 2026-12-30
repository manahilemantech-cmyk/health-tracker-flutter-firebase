# Health Tracker
### An Intelligent Mobile Platform for Health, Nutrition, Fitness & Wellness Management

**Health Tracker** is a comprehensive mobile health and wellness management application developed using Flutter and Firebase. The platform brings personal health monitoring, AI-assisted nutrition tracking, fitness management, hydration monitoring, and wellbeing analytics together within a unified mobile experience.

Designed to simplify everyday health management, the application enables users to record health measurements, manage nutritional information, monitor physical activities, track personal wellness goals, and review their progress through dedicated dashboards and analytical interfaces.

The project was developed collaboratively by three Software Engineering students as part of the **Mobile Application Development** course.

---

## Table of Contents

- [Project Overview](#project-overview)
- [Project Objectives](#project-objectives)
- [Core Features](#core-features)
- [Technology Stack](#technology-stack)
- [System Architecture](#system-architecture)
- [Backend Infrastructure](#backend-infrastructure)
- [Installation and Setup](#installation-and-setup)
- [Project Structure](#project-structure)
- [Team and Technical Contributions](#team-and-technical-contributions)
- [Development Workflow](#development-workflow)
- [Security and Privacy](#security-and-privacy)
- [Future Enhancements](#future-enhancements)
- [Disclaimer](#disclaimer)

---

## Project Overview

Managing personal health involves multiple interconnected aspects, including vital measurements, nutrition, physical activity, hydration, and sleep. Using separate applications for each activity can make health monitoring fragmented and inconvenient.

Health Tracker addresses this challenge by providing a centralized platform for managing different dimensions of personal health and wellness.

The application is organized into specialized functional modules, supported by shared data models, repositories, application services, and cloud-based backend infrastructure.

### What the Application Provides

- Centralized personal health monitoring.
- Health measurement recording and progress analysis.
- AI-assisted food image recognition and nutrition logging.
- Calorie and nutritional information management.
- Workout, walking, and step tracking.
- Daily hydration monitoring.
- Sleep, mood, and symptom tracking.
- Personalized health goals and progress monitoring.
- User authentication and cloud-based data management.

---

## Project Objectives

The primary objectives of the project are:

1. Develop an integrated mobile application for personal health and wellness management.
2. Simplify the recording and monitoring of vital health measurements.
3. Provide organized health analytics and progress reporting.
4. Integrate AI-assisted food recognition into nutrition tracking.
5. Encourage physical activity through workout and step-tracking features.
6. Support hydration, sleep, and healthy lifestyle management.
7. Implement secure user authentication and backend data services.
8. Maintain a modular, scalable, and maintainable application structure.

---

## Core Features

### 01. Authentication & User Management

A dedicated authentication and onboarding module provides personalized access to the application.

**Features include:**

- Splash and Welcome Screens
- User Registration and Login
- OTP Verification
- Health Onboarding
- Fitness and Nutrition Onboarding
- Personal Health Setup
- Profile Management
- Settings and Preferences
- Biometric Authentication Support
- Account Deletion and Logout

### 02. Core Application

The core application module provides centralized access to the main features and user interface.

**Features include:**

- Main Navigation
- Home Dashboard
- Notifications
- Quick Add
- Connected Devices
- Emergency Health Card

### 03. Health Monitoring & Vitals

A dedicated health monitoring module for recording and reviewing important health measurements.

**Features include:**

- Blood Pressure Tracking
- Blood Glucose Monitoring
- Blood Oxygen Monitoring
- Heart Rate Tracking
- Body Temperature Monitoring
- BMI Calculation
- Weight Tracking
- Vitals Dashboard

### 04. Health Analytics & Wellbeing

Provides dedicated interfaces for reviewing health records, tracking wellness patterns, and monitoring personal progress.

**Features include:**

- Health Analytics Dashboard
- Glucose Analytics
- Oxygen Analytics
- Temperature Analytics
- Weekly Health Reports
- Health Calendar
- Sleep Dashboard and Analytics
- Sleep Recording
- Mood Tracking
- Symptom Tracking
- Medicine Management
- Streaks and Achievements
- Monthly Progress

### 05. AI-Assisted Nutrition Management

The nutrition module incorporates food image recognition and nutritional record management to support daily food tracking.

**Features include:**

- Food Photo Scanner
- AI-Assisted Food Image Recognition
- Food Analysis Results
- Manual Food Entry
- Food Diary
- Calorie Dashboard
- Calorie Analytics
- Nutrition Analytics
- Nutrition Goals

### 06. Fitness & Physical Activity

Provides workout management and activity-tracking functionality to support everyday fitness monitoring.

**Features include:**

- Workout Dashboard
- Workout Library
- Active Workout Tracking
- Workout History
- Full Body Strength Workouts
- Morning Mobility Workouts
- Outdoor Walking
- Step Tracking
- Walking Analytics

### 07. Hydration & Personal Goals

Supports daily water intake recording and personal wellness goal management.

**Features include:**

- Hydration Tracker
- Hydration History
- Water Intake Monitoring
- Personal Goals
- Track Hub

---

## Technology Stack

The application uses the following technologies and development tools:

| Technology | Role in the Application |
|:--|:--|
| Flutter | Mobile application framework |
| Dart | Primary programming language |
| Firebase Authentication | User authentication |
| Cloud Firestore | Cloud-based data management |
| Firebase Storage | File and media storage |
| Firebase Cloud Functions | Backend functionality |
| Gemini AI | AI-assisted food recognition |
| Shared Preferences | Local preference management |
| Flutter Local Notifications | Notification functionality |
| Health Connect | Health data integration |
| Pedometer | Step tracking |
| Geolocator | Location-based functionality |
| Git | Source code version control |
| GitHub | Collaborative development and repository hosting |

---

## System Architecture

Health Tracker follows a modular application architecture that separates user interface components, data management, business logic, and backend services.

### Presentation Layer

Responsible for application screens, navigation, user interactions, and displaying health information.

### Model and Data Layer

Defines structured data models for user profiles, health records, medicine, hydration, fitness, and other application information.

### Repository Layer

Organizes data access and provides a structured interface between application services and data sources.

### Service Layer

Contains application-specific functionality, including authentication, notifications, nutrition recognition, fitness tracking, vitals, and wellbeing services.

### Backend Infrastructure

Uses Firebase services to support authentication, cloud data storage, security rules, and server-side functionality.

### Architectural Overview

```text
                 HEALTH TRACKER
                       |
          +------------+------------+
          |                         |
     Presentation                Application
        Layer                     Services
          |                         |
     +----+-----+             +-----+------+
     |          |             |            |
   Screens   Widgets       Business      Services
                            Logic
          |                         |
          +------------+------------+
                       |
                 Data Layer
                       |
             +---------+---------+
             |                   |
           Models            Repositories
             |                   |
             +---------+---------+
                       |
               Firebase Backend
                       |
          +------------+------------+
          |            |            |
      Firebase      Firestore    Cloud
         Auth                    Functions
```

---

## Backend Infrastructure

Firebase provides the cloud infrastructure for authentication and application data management.

### Firebase Authentication

Supports user authentication and account management.

### Cloud Firestore

Provides cloud-based data storage for application records and user information.

### Repository Management

The project includes dedicated repositories for:

- User Profile Management
- Health Records Management
- Application Preferences

### Firebase Security

Backend configuration includes:

- Firestore Security Rules
- Firebase Storage Security Rules
- Firebase Project Configuration
- Cloud Functions Source Code
- Account Management Services

The backend is organized to separate authentication, data access, and application-specific services.

---

## Installation and Setup

Follow the instructions below to configure and run the project in a local development environment.

### Prerequisites

Ensure that the following tools are installed:

- Flutter SDK
- Dart SDK
- Android Studio
- Android SDK
- Git
- Access to the required Firebase project

### 1. Clone the Repository

```bash
git clone https://github.com/Huzaira-Rehman/health-tracker-flutter-app.git
```

### 2. Navigate to the Project Directory

```bash
cd health-tracker-flutter-app
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Configure Firebase

Set up the appropriate Firebase configuration files:

- `lib/firebase_options.dart`
- `android/app/google-services.json`

Ensure that the required Firebase services and authentication methods are configured for the application.

### 5. Configure AI Services

Configure the required Gemini API credentials using an appropriate secure configuration method.

Private API keys and service account credentials must not be committed to the repository.

### 6. Run the Application

Connect an Android device or launch an emulator.

```bash
flutter run
```

---

## Project Structure

The repository is organized into dedicated directories for application screens, models, repositories, services, and backend functionality.

```text
health-tracker-flutter-app/
│
├── android/
├── ios/
├── linux/
├── macos/
├── web/
├── windows/
│
├── functions/
│   ├── index.js
│   ├── otp.js
│   ├── package.json
│   └── test/
│
├── lib/
│   ├── models/
│   ├── repositories/
│   ├── screens/
│   ├── services/
│   ├── utils/
│   ├── widgets/
│   └── main.dart
│
├── test/
│
├── firebase.json
├── firestore.rules
├── firestore.indexes.json
├── storage.rules
├── pubspec.yaml
├── pubspec.lock
│
└── README.md
```

---

## Team and Technical Contributions

The application was developed collaboratively by three team members. Each developer was assigned dedicated functional modules and shared technical responsibilities.

### Huzaira Rehman

**Authentication, User Management & Firebase Backend Engineering**

**Authentication and User Management**
- Splash and Welcome Screens
- User Registration and Login
- OTP Verification
- Health, Fitness, and Nutrition Onboarding
- Personal Health Setup
- Profile Management
- Settings and Preferences

**Core Application Development**
- Main Navigation
- Home Dashboard
- Notifications
- Quick Add
- Connected Devices
- Emergency Health Card Data Management

**Backend Engineering**
- Firebase Authentication Integration
- Firebase Project Configuration
- Cloud Firestore Integration
- User Profile Data Models
- Health Records Data Models
- User Profile Repository
- Health Records Repository
- Firestore Security Rules
- Firebase Storage Security Rules
- Cloud Functions Implementation
- Authentication and User Services
- Account Deletion and Logout Functionality
- Data Management and Synchronization

**Integration and Coordination**
- Shared application component integration
- Backend and frontend integration
- Coordination of application modules
- Final project integration

### Maryam Zahid

**Health Monitoring, Vitals Analytics & Wellbeing Engineering**

**Vitals Development**
- Vitals Dashboard
- Blood Pressure Monitoring
- Blood Glucose Tracking
- Blood Oxygen Monitoring
- Heart Rate Tracking
- Body Temperature Monitoring
- BMI Calculation and Tracking
- Weight Tracking

**Health Analytics**
- Health Analytics Dashboard
- Glucose Analytics
- Oxygen Analytics
- Temperature Analytics
- Weekly Health Reports
- Health Calendar
- Monthly Progress Monitoring

**Wellbeing Development**
- Sleep Dashboard
- Sleep Analytics
- Sleep Recording
- Mood Tracking
- Symptom Tracking
- Medicine Management
- Streaks and Achievements

**Shared Technical Responsibilities**
- Vitals data models and validation
- Health measurement calculations
- Vitals service implementation
- Sleep and wellbeing logic
- Emergency Health Card interface collaboration

### Manahil Eman

**AI Nutrition, Fitness & Activity Tracking Engineering**

**AI Nutrition Development**
- Food Photo Scanner
- AI-Assisted Food Image Recognition
- Food Analysis Results
- Manual Food Entry
- Food Diary
- Calorie Dashboard
- Calorie Analytics
- Nutrition Analytics
- Nutrition Goals

**Fitness and Activity Development**
- Workout Dashboard
- Workout Library
- Active Workout Tracking
- Workout History
- Full Body Strength Workouts
- Morning Mobility Workouts
- Outdoor Walking
- Step Tracking
- Walking Analytics

**Hydration and Goal Management**
- Hydration Tracker
- Hydration History
- Goals Screen
- Track Hub

**Shared Technical Responsibilities**
- Gemini food image recognition integration
- Nutrition calculations
- Food history management
- Step tracking implementation
- Workout tracking logic
- Fitness and hydration service integration

---

## Development Workflow

The project follows a collaborative Git-based development workflow.

- Each team member develops assigned modules.
- Dedicated feature branches organize individual contributions.
- Changes are committed and pushed to GitHub.
- Pull Requests support collaborative code integration.
- The `main` branch serves as the integrated project branch.

### Development Branches

| Team Member | Feature Branch |
|:--|:--|
| Huzaira Rehman | `feature/huzaira-core-backend` |
| Maryam Zahid | `feature/maryam-vitals-wellbeing` |
| Manahil Eman | `feature/manahil-nutrition-fitness` |

---

## Security and Privacy

The application incorporates Firebase-based security mechanisms for user authentication and application data management.

Security considerations include:

- Firebase Authentication for user identity management.
- Firestore Security Rules for database access control.
- Firebase Storage Security Rules for file access.
- Secure handling of third-party API credentials.
- Responsible management of personal health information.

Private credentials and sensitive configuration values should never be exposed in public source code.

---

## Future Enhancements

Potential areas for further development include:

- Expanded wearable device integration.
- Advanced personalized health analytics.
- Improved AI-assisted nutrition recommendations.
- Enhanced fitness planning and activity insights.
- Additional health report formats.
- Improved accessibility and localization.
- Expanded automated testing.
- Additional data visualization capabilities.

---

## Project Information

| Attribute | Description |
|:--|:--|
| Project Name | Health Tracker |
| Application Category | Health and Wellness |
| Development Framework | Flutter |
| Programming Language | Dart |
| Backend Infrastructure | Firebase |
| AI Integration | Gemini AI |
| Primary Development Platform | Android |
| Version Control | Git |
| Repository Hosting | GitHub |
| Default Branch | `main` |
| Project Type | Academic Team Project |
| Academic Course | Mobile Application Development |

---

## Disclaimer

Health Tracker is an academic software development project intended to support personal health awareness, nutrition logging, fitness monitoring, and wellness management.

The application is not intended to diagnose, treat, cure, or prevent medical conditions. It does not replace professional medical consultation or healthcare services.

Health measurements and AI-assisted nutritional estimates should be interpreted responsibly.

---

## Project Contributors

**Huzaira Rehman**  
Authentication, User Management & Firebase Backend Engineering

**Maryam Zahid**  
Health Monitoring, Vitals Analytics & Wellbeing Engineering

**Manahil Eman**  
AI Nutrition, Fitness & Activity Tracking Engineering

---

<div align="center">

### HEALTH TRACKER

**An Integrated Approach to Personal Health, Fitness & Wellness Management**

</div>
