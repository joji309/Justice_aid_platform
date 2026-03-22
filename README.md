# Justice Aid Platform - SDG 16 Mobile App

<div align="center">

**Empowering Citizens • Building Just Institutions • Promoting Peace**

A Flutter mobile application addressing **UN Sustainable Development Goal 16: Peace, Justice and Strong Institutions** for India

[![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-blue?logo=dart)](https://dart.dev)
[![ISA-2 Project](https://img.shields.io/badge/Assessment-ISA--2-purple)]()

</div>

---

## 🎯 Project Vision

Justice Aid is an innovative mobile application that empowers ordinary citizens to access justice, protect their rights, and hold institutions accountable. By bridging the gap between citizens and the legal system, we contribute to SDG 16's goal of building peaceful and inclusive societies.

---

## ✨ Key Features

### 1. 📋 Report Grievances
- File detailed complaints about corruption, police abuse, land disputes, labor violations, and discrimination
- Automatic reference number generation for complaint tracking
- Clear categorization for institutional accountability
- Timestamped records for legal authenticity

### 2. 👨‍⚖️ Find Legal Professionals
- Directory of qualified lawyers across India
- Search by specialization (Constitutional, Criminal, Labor, etc.) or location
- View ratings, experience, consultation fees
- Free consultation options for economically disadvantaged

### 3. 🏛️ Legal Resources Directory
- Government legal aid centers and helplines
- 24/7 emergency support numbers
- Legal resource guides and contact information
- Direct links to official institutions

### 4. 📚 Legal Rights & Education
- Know your constitutional rights
- Information about applicable Indian laws
- Step-by-step guides for legal remedies
- Educational content on SDG 16 and justice advocacy

### 5. 📊 Complaint Tracking
- Monitor status of filed complaints
- Filter by status (Submitted, Under Review, Resolved)
- Access complete complaint history
- Reference-based tracking system

---

## 🚀 Getting Started

### Installation

```bash
# Navigate to project directory
cd justice_platform

# Install dependencies
flutter pub get

# Run the app
flutter run

# Run in release mode (optimized)
flutter run --release
```

---

## 🏗️ Technical Architecture

### Stack
- **Framework:** Flutter 3.x
- **Language:** Dart 3.x  
- **State Management:** Provider
- **UI:** Material Design 3
- **Architecture:** MVC + Provider Pattern

### Project Structure
```
lib/
├── main.dart                      # App configuration
├── models/                        # Data structures
│   ├── complaint.dart            # Grievance model
│   ├── lawyer.dart               # Professional profiles
│   └── legal_resource.dart       # Rights & aid centers
├── services/                     # Business logic
│   └── justice_service.dart     # Core functionality
├── providers/                    # State management
│   └── justice_provider.dart    # ReactiveState
└── screens/                     # UI Layer
    ├── home_screen.dart
    ├── report_grievance_screen.dart
    ├── find_lawyer_screen.dart
    ├── legal_resources_screen.dart
    ├── my_complaints_screen.dart
    └── about_sdg_screen.dart
```

---

## 📖 Documentation

See detailed documentation in:
- **[CODE_DOCUMENTATION.md](CODE_DOCUMENTATION.md)** - Complete code explanation
- **[ARCHITECTURE.md](ARCHITECTURE.md)** - Technical architecture guide

---

## 💡 How It Addresses SDG 16

This app directly contributes to SDG 16 goals:
- ✅ Provides access to justice for all citizens
- ✅ Reduces corruption through transparent complaint tracking
- ✅ Empowers marginalized populations with legal information
- ✅ Promotes rule of law and institutional accountability
- ✅ Creates documented evidence for legal remedies

---

## 🎓 Assessment Details

**Project:** ISA-2 Assessment
**Topic:** SDG 16 - Peace, Justice & Strong Institutions
**Submission:** Monday, 2nd March 2026
**Viva-Voce:** Tuesday, 3rd March 2026

### Rubrics Covered

| Rubric | Marks | Status |
|--------|-------|--------|
| Q1: Code Quality & Generation | 4 | ✅ Complete |
| Q2: Code Explanation | 3 | ✅ Documented |
| Q3: Functionality & SDG Alignment | 3 | ✅ Addressed |

---

## 🚀 Features Implemented

- ✅ Multi-screen navigation with bottom navigation bar
- ✅ Complaint filing with auto-generated reference numbers
- ✅ Lawyer directory with advanced search
- ✅ Legal resources and helpline listings
- ✅ Complaint tracking and status filtering
- ✅ Educational content on SDG 16
- ✅ Form validation and error handling
- ✅ Reactive state management
- ✅ Material Design 3 UI
- ✅ Comprehensive documentation

---

## 📱 Screens

1. **Home Dashboard** - Welcome, statistics, quick actions
2. **Report Grievance** - Complaint filing form
3. **Find Lawyer** - Lawyer search and directory
4. **Legal Resources** - Aid centers and helplines
5. **My Complaints** - Track filed grievances
6. **About SDG** - Educational content

---

## 🔑 Core Components Explained

### Data Layer (Models)
- `Complaint`: Grievance representing with JSON serialization
- `Lawyer`: Legal professional with ratings and specializations
- `LegalResource` & `LegalRight`: Aid centers and constitutional information

### Business Logic (Service)
- `JusticeService`: Core functionality for complaints, lawyer search, resource management
- Methods: `addComplaint()`, `getLawyers()`, `getResources()`, `getComplaintStats()`

### State Management (Provider)
- `JusticeProvider`: Reactive state using `ChangeNotifier`
- Handles user actions and UI updates
- Centralizes data access

### Presentation (UI)
- Home, Report, Find Lawyer, Resources, Complaints, About screens
- Responsive design with Material 3
- Input validation and error handling

---

## 🎓 Code Quality

✅ Clean Architecture
✅ Design Patterns (MVC, Provider, Factory)
✅ Type Safety & Null-safety
✅ Encapsulation & DRY Principle
✅ Comprehensive Comments
✅ Form Validation
✅ Error Handling

---

## 👥 Team Size

Maximum 5 people, 1 SDG per person

---

<div align="center">

### "Justice delayed is justice denied. Justice Aid brings justice closer."

**Contributing to UN Sustainable Development Goal 16** 🕊️⚖️🏛️

</div>

