# Expense Tracker App (Flutter CRUD API Consumption)

A modern, highly optimized Flutter application that performs complete CRUD (Create, Read, Update, Delete) operations by consuming a public REST API using the http package and implementing advanced state management with Provider.

Developed as an academic project to demonstrate clean architecture, robust async error handling, and production-ready UX design principles.

---

## Key Features & Architectural Highlights

### 1. Advanced State Management with Provider
The application adheres strictly to the ChangeNotifier architecture using the Provider package to separate business logic from UI rendering:
* Decoupled Business Logic: All network states (_isLoading), runtime parameters (_errorMessage), and repository records (_expenses) live safely inside ExpenseProvider.
* Reactive Rebuilds: The UI relies entirely on Consumer<ExpenseProvider> widgets to automatically redraw state elements only when notifyListeners() is systematically fired.

### 2. High-Performance Mathematical Index Inversion
Instead of relying on the inefficient list inversion syntax inside the lazy-loading list rendering engine, this codebase implements a highly optimized mathematical calculation layer directly within ListView.builder:

final reversedIndex = provider.expenses.length - 1 - index;
final expense = provider.expenses[reversedIndex];

* Why this was implemented: Traditional list inversion methods generate a brand-new, duplicated array in memory on every frame change or text interaction. By computing indices mathematically backwards from array endpoints, the layout engine accesses historical records using an O(1) performance approach with zero memory overhead. 
* The UX Benefit: Newly added local expenses immediately append to the top of the user feed view, while ensuring older simulated data gracefully settles lower down the list.

### 3. "Optimistic UI Updates" & Robust Error Isolation
Mock REST servers (like JSONPlaceholder) cannot persistently track dynamically generated IDs (e.g., local timestamp hashes). To ensure the UI remains operational when testing modifications on mock IDs, the application relies on an Optimistic UI Pattern:
* Instant Action Execution: Modifications and deletions are painted instantly on the user's screen beforehand.
* Background Sync Operations: Network operations are handled asynchronously in a separate runtime thread. If an upstream failure occurs on a native structural entity, the UI rolls back cleanly; if it fails on a mock local ID, the error is safely isolated and logged via debug channels rather than locking out the core user workspace with error banners.

---

## Visual Design Overhaul
To stand completely apart from stock, templated layout designs, this application scraps the classic, generic ListTile pattern in favor of custom-engineered Budgeting Grid Cards:
* Custom Flex Layouts: Every metric relies on explicit Row configurations coupled with cross-axis text hierarchies.
* The Amount Badge Component: Financial values are extracted cleanly into independent Container widgets complete with geometric border radii and light color fills (Colors.blue[50]) mimicking production banking portals.

---

## Project Directory Structure
The workspace structure enforces a clear separation of concerns (SoC):

lib/
│
├── models/
│   └── expense.dart          # Data model and JSON factory serializers
│
├── providers/
│   └── expense_provider.dart # Business logic state machine using ChangeNotifier
│
├── screens/
│   └── homescreen.dart       # Responsive UI layer with custom card builders
│
├── services/
│   └── api_service.dart      # Low-level network client utilizing http requests
│
└── main.dart                 # Application bootstrapper and Provider root injector

---

## CRUD Operations Mapping

| Operation | Trigger Location | State Mechanism | Network Method |
| :--- | :--- | :--- | :--- |
| Create (C) | Floating Action Button + | provider.addExpense() | POST request |
| Read (R) | App Initialization Lifecycle | provider.fetchExpenses() | GET request |
| Update (U) | Amber Pencil Card Icon | provider.updateExpense() | PUT request |
| Delete (D) | Red Trash Card Icon | provider.deleteExpense() | DELETE request |

---

## Application Screenshots

| 1. Initial REST API Fetch (Read) | 2. Dynamic Creation Context (Create) |
| :---: | :---: |
| ![Initial API Fetch](Read.png) | ![Add Expense Form](Create1.png) |
| Shows live data rendering cleanly via the initial GET request lifecycle hooks. | Captures form input fields parsing text data properties before saving. |

| 3. High-Performance Index Inversion | 4. Contextual Inline Modification (Update) |
| :---: | :---: |
| ![Optimistic Index Inversion](Create2.png) | ![Edit Form Dialog](Update1.png) |
| Proves that the O(1) math layer instantly positions new local items on top. | Validates state pre-population when triggering target entity parameters. |

| 5. Mutated State Syncing Verification | 6. Isolated Entity Purging (Delete) |
| :---: | :---: |
| ![Updated State Manifest](Update2.png) | ![State Target Deletion](Delete.png) |
| Demonstrates the safe background completion of inline record updates. | Confirms clean target filtering execution followed by user success snackbars. |

---

## Setup and Installation Instructions

1. Clone this repository down to your operating workspace environment:
   git clone https://github.com/Melikamohammed1/Expense_Tracker_app.git

2. Navigate into the parent directory root:
   cd expense_tracker_app

3. Fetch all production dependencies specified inside the manifest file:
   flutter pub get

4. Boot up the compiler engine targets on your connected test device or native platform environments:
   flutter run