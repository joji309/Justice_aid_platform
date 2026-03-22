# Justice Aid Platform - Complete Architecture Guide

## Project Summary

**Justice Aid** is a comprehensive Flutter application addressing **SDG 16: Peace, Justice and Strong Institutions** for India. It provides a citizen-centric platform for accessing justice, reporting grievances, and connecting with legal resources.

---

## 📐 Application Architecture

### Layered Architecture Pattern

```
┌─────────────────────────────────────┐
│      Presentation Layer (UI)        │
│  (Screens & Reusable Widgets)       │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│     State Management Layer          │
│    (Provider - JusticeProvider)     │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│     Business Logic Layer            │
│    (Services - JusticeService)      │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│      Data Layer (Models)            │
│ (Complaint, Lawyer, LegalResource)  │
└─────────────────────────────────────┘
```

### File Organization

```
justice_platform/
├── lib/
│   ├── main.dart                     # App root & theme
│   ├── models/                       # Data structures
│   │   ├── complaint.dart            # Grievance data model
│   │   ├── lawyer.dart               # Legal professional data
│   │   └── legal_resource.dart       # Aid centers & rights info
│   ├── services/                     # Business logic
│   │   └── justice_service.dart      # Core functionality
│   ├── providers/                    # State management
│   │   └── justice_provider.dart     # Reactive state with ChangeNotifier
│   └── screens/                      # UI Screens
│       ├── home_screen.dart          # Dashboard & navigation
│       ├── report_grievance_screen.dart
│       ├── find_lawyer_screen.dart
│       ├── legal_resources_screen.dart
│       ├── my_complaints_screen.dart
│       └── about_sdg_screen.dart
├── pubspec.yaml                      # Dependencies
└── CODE_DOCUMENTATION.md             # Detailed code guide
```

---

## 🏗️ Component Breakdown

### 1. Model Layer (Data Structures)

#### Complaint Model
**File:** `lib/models/complaint.dart`
**Purpose:** Represents a grievance filed by a citizen

**Key Attributes:**
- `id`: Auto-generated identifier
- `title`: Brief summary of complaint
- `description`: Detailed account of incident
- `category`: Type of complaint (Corruption, Police Abuse, etc.)
- `dateOfIncident`: When the incident occurred
- `location`: Where the incident happened
- `status`: Current state (Submitted → Under Review → Resolved)
- `dateSubmitted`: Timestamp of filing
- `referenceNumber`: Unique tracking number (e.g., JUS202600ABCDEF)

**Key Methods:**
```dart
factory Complaint.fromJson(Map<String, dynamic> json)
  → Parses JSON to object

Map<String, dynamic> toJson()
  → Converts object to JSON

Complaint copyWith({...})
  → Creates modified copy (immutable updates)
```

#### Lawyer Model
**File:** `lib/models/lawyer.dart`
**Purpose:** Represents legal professionals

**Key Attributes:**
- `specialization`: Area of law (Constitutional, Labor, Criminal, etc.)
- `rating`: Professional rating (0-5 stars)
- `experience`: Years of practice
- `languages`: Communication languages
- `consultationFee`: Cost per consultation
- `offersFreeConsultation`: Boolean for accessibility

#### LegalRight & LegalResource Models
**File:** `lib/models/legal_resource.dart`

**LegalRight:** Information about constitutional rights and laws
- `title`: Name of right
- `category`: Type (Constitutional, Labor, Consumer, etc.)
- `applicableAct`: Relevant Indian law
- `steps`: How to exercise the right

**LegalResource:** Aid centers and helplines
- `type`: Category (Government, Helpline, Legal Aid Center)
- `description`: Service details
- `phone`/`email`/`website`: Contact info
- `timings`: Operating hours
- `isGovernment`: Flag for government institutions

---

### 2. Service Layer (Business Logic)

**File:** `lib/services/justice_service.dart`

**Purpose:** Core functionality - separates business logic from UI

#### Key Methods:

1. **addComplaint()** - File new grievance
```dart
Complaint addComplaint({
  required String title,
  required String description,
  required String category,
  required DateTime dateOfIncident,
  required String location,
})
```
**Logic Flow:**
- Creates unique complaint ID (timestamp-based)
- Generates reference number: JUS{YEAR}{6-CHAR-RANDOM}
- Sets initial status to 'Submitted'
- Records current timestamp
- Stores in _complaints list
- Returns complaint object

2. **getLawyers()** - Query lawyer directory
```dart
List<Lawyer> getLawyers({String? specialization})
```
- Returns all lawyers if specialization is null
- Filters by specialization for targeted search
- Used for both main directory and search

3. **getResourcesByLocation()** - Find aid centers
```dart
List<LegalResource> getResourcesByLocation(String location)
```
- Case-insensitive location matching
- Useful for finding nearest resources

4. **getComplaintStats()** - Analytics
```dart
Map<String, int> getComplaintStats()
```
- Aggregates complaints by status
- Returns map: {'Submitted': 5, 'Under Review': 3, 'Resolved': 12}

#### Default Data:
The service includes static lists of:
- 4 sample lawyers across different specializations
- 5 legal aid resources including NALSA, anti-corruption bureau

---

### 3. State Management Layer

**File:** `lib/providers/justice_provider.dart`

**Pattern:** ChangeNotifier (Provider package)

**Purpose:** Centralized reactive state management

**Core Concept:**
1. Provider holds application state (_complaints, _lawyers, etc.)
2. UI listens to provider changes via `Consumer<JusticeProvider>`
3. User actions call provider methods
4. Provider processes via service layer
5. Provider calls `notifyListeners()` to trigger UI rebuild

**Key Methods:**

```dart
void submitComplaint({...}) {
  // Calls service → adds to _complaints → notifies UI
  final complaint = _service.addComplaint(...);
  _complaints.add(complaint);
  notifyListeners(); // Triggers rebuild
}

void updateComplaintStatus(String id, String status) {
  // Updates existing complaint → finds in list → notifies
  final complaint = _service.getComplaintById(id);
  final updated = complaint.copyWith(status: status);
  _complaints[index] = updated;
  notifyListeners();
}

int getTotalComplaints() => _complaints.length;

int getPendingComplaints() => _complaints.where(
  (c) => c.status == 'Under Review' || c.status == 'Submitted'
).length;
```

**Initialization:**
```dart
JusticeProvider() {
  _initializeData(); // Loads initial data on creation
}
```

---

### 4. Presentation Layer (UI)

#### HomeScreen
**File:** `lib/screens/home_screen.dart`
**Purpose:** Main navigation hub with dashboard

**Structure:**
- Navigation Bar: 5 tabs for different features
- Dashboard View: Statistics + Quick actions + Education

**Key Widgets:**
- `_DashboardView`: Main entertainment screen
- `_StatCard`: Displays complaint counts with gradients
- `_QuickActionButton`: Navigation to features
- `_InfoCard`: Educational content about rights

**Consumer Pattern Usage:**
```dart
Consumer<JusticeProvider>(
  builder: (context, provider, _) {
    final totalComplaints = provider.getTotalComplaints();
    // Build UI based on provider data
  }
)
```

#### ReportGrievanceScreen
**File:** `lib/screens/report_grievance_screen.dart`
**Purpose:** Multi-field form for filing complaints

**Form Implementation:**
- Category dropdown with 7 options
- Title input with validation
- Description textarea (min 20 chars)
- Date picker for incident date
- Location field

**Validation:**
```dart
validator: (value) {
  if (value == null || value.isEmpty) {
    return 'Please enter a title';
  }
  return null; // Valid
}
```

**Submission:**
```dart
void _submitForm() {
  if (_formKey.currentState!.validate()) {
    context.read<JusticeProvider>().submitComplaint(...);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Grievance submitted!'))
    );
    Navigator.pop(context);
  }
}
```

#### FindLawyerScreen
**File:** `lib/screens/find_lawyer_screen.dart`
**Purpose:** Search and filter lawyer directory

**Search Features:**
- Segmented button to select filter type (All/Specialization/Location)
- Real-time search based on selected filter
- Results update as user types

**_LawyerCard Widget:**
- Displays: Name, Specialization, Rating, Experience
- Shows: Location, Contact, Languages
- Consultation info: Free/Paid status
- Contact button for user action

#### MyComplaintsScreen
**File:** `lib/screens/my_complaints_screen.dart`
**Purpose:** Track filed complaints

**Features:**
- Status filter (All/Submitted/Under Review/Resolved)
- List of user's complaints
- Detail modal for full complaint info
- Visual status indicators with colors

**Detail Sheet:**
Shows complete complaint data in bottom sheet modal

#### LegalResourcesScreen
**File:** `lib/screens/legal_resources_screen.dart`
**Purpose:** Directory of aid centers and helplines

**Type Filter:**
- Government institutions
- Helplines
- Legal Aid Centers

#### AboutSDGScreen
**File:** `lib/screens/about_sdg_screen.dart`
**Purpose:** Educational content on SDG 16

**Sections:**
- Vision statement
- Key issues addressed
- How app helps
- SDG 16 targets
- Call to action

---

## 🔄 Data Flow Patterns

### Pattern 1: Complaint Submission
```
User Input (ReportGrievanceScreen)
    ↓
Validation Check
    ↓
provider.submitComplaint()
    ↓
JusticeService.addComplaint()
    ↓
Create Complaint Object + Reference Number
    ↓
Store in _complaints list
    ↓
JusticeProvider.notifyListeners()
    ↓
Consumer widgets rebuild
    ↓
MyComplaintsScreen shows new complaint
    ↓
Success snackbar + popback
```

### Pattern 2: Lawyer Search
```
User selects filter type + enters query (FindLawyerScreen)
    ↓
_updateSearch() method called
    ↓
provider.searchLawyers(specialization/location)
    ↓
JusticeService filters list
    ↓
setState() updates _filteredLawyers
    ↓
ListView rebuilds with results
```

### Pattern 3: Access Complaint Details
```
User taps complaint (MyComplaintsScreen)
    ↓
_showComplaintDetails() triggered
    ↓
showModalBottomSheet()
    ↓
_ComplaintDetailsSheet displayed
    ↓
Shows all complaint metadata
```

---

## 🎨 UI/UX Design Details

### Color Scheme (Material Design 3)
- **Primary:** #1976D2 (Blue) - Trust, Justice, Institutional confidence
- **Primary Container:** Light blue shade for backgrounds
- **Surface:** White for cards and content
- **Error:** Red for validation failures
- **Success Indicators:** Green for resolved status

### Typography
- **Headline:** Large sizes for main titles
- **Title Medium:** Section headers
- **Body Medium:** Regular content text
- **Label Small:** Supporting information
- **Monospace:** Reference numbers for clarity

### Layout Patterns
- **Card-based:** Content grouped in Material Cards
- **List-based:** Scrollable lists for large datasets
- **Modal sheets:** Details in bottom sheets
- **Grid layouts:** Statistics in 3-column grid

### Navigation
- **Bottom NavigationBar:** 5 main sections
- **Push routes:** Detail views
- **Pop routes:** Back to previous screen
- **Snackbars:** Feedback messages

---

## 🔐 State & Data Safety

### Immutable Updates
```dart
// Safe: Creates new object, doesn't mutate original
complaint.copyWith(status: 'Under Review')
```

### Encapsulation
```dart
// Private list with public getter
List<Complaint> _complaints = [];
List<Complaint> get complaints => List.from(_complaints); // Copy
```

### Null Safety
```dart
final String? about; // Optional fields clearly marked
final List<String>? languages; // Null-checked before use
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter: sdk: flutter
  provider: ^6.0.0        # State management
  intl: ^0.19.0          # Date/time formatting
  google_fonts: ^6.0.0   # Custom fonts (optional)
  cupertino_icons: ^1.0.8 # iOS-style icons
```

---

## 🚀 Running the Application

```bash
# Navigate to project directory
cd justice_platform

# Get dependencies
flutter pub get

# Run on connected device/emulator
flutter run

# Run in release mode (optimized)
flutter run --release
```

---

## 📊 Tech Stack Summary

| Layer | Technology | Purpose |
|-------|-----------|---------|
| Framework | Flutter | Cross-platform mobile development |
| Language | Dart | Type-safe, productive programming |
| State Mgmt | Provider | Reactive state container |
| Data | In-memory Lists | Local data storage (demo) |
| UI | Material Design 3 | Modern, accessible interface |
| Dates | intl package | Localized date formatting |

---

## 🎓 Key Programming Concepts Demonstrated

1. **Object-Oriented Programming**
   - Classes with encapsulation
   - Inheritance and polymorphism
   - Factory constructors

2. **Functional Programming**
   - Higher-order functions (.map, .where, .fold)
   - Pure functions in service layer
   - Immutable data patterns

3. **Design Patterns**
   - Model-View-Controller (MVC)
   - Provider Pattern (State Management)
   - Factory Pattern (fromJson constructors)
   - Singleton (Service instance)

4. **Reactive Programming**
   - ChangeNotifier for reactivity
   - Consumer for UI updates
   - Notification-based data flow

5. **Error Handling**
   - Form validation
   - Null-safety checks
   - Try-catch in service methods

---

## 🌟 Code Quality Features

✅ **Clean Code Principles**
- Single responsibility principle
- DRY (Don't Repeat Yourself)
- Clear naming conventions
- Comprehensive comments

✅ **Type Safety**
- Strict typing throughout
- Null-safety enabled
- Generic consistency

✅ **Encapsulation**
- Private members with public interfaces
- Data protection
- Controlled access

✅ **Testability**
- Service layer separated from UI
- Provider for dependency injection
- Mock-friendly architecture

---

This architecture ensures maintainability, scalability, and alignment with Flutter best practices while effectively addressing SDG 16 goals through a citizen-centric justice platform.
