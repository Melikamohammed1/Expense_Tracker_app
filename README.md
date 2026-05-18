# Expense Tracker App (Flutter CRUD API Consumption)

A modern, highly optimized Flutter application that performs complete **CRUD (Create, Read, Update, Delete)** operations by consuming a public REST API using the `http` package and implementing advanced state management with `Provider`.

Developed as an academic project to demonstrate clean architecture, robust async error handling, and production-ready UX design principles.

---

## 🚀 Key Features & Architectural Highlights

### 1. Advanced State Management with Provider
The application adheres strictly to the **ChangeNotifier** architecture using the `Provider` package to separate business logic from UI rendering:
* **Decoupled Business Logic:** All network states (`_isLoading`), runtime parameters (`_errorMessage`), and repository records (`_expenses`) live safely inside `ExpenseProvider`.
* **Reactive Rebuilds:** The UI relies entirely on `Consumer<ExpenseProvider>` widgets to automatically redraw state elements only when `notifyListeners()` is systematically fired.

### 2. High-Performance Mathematical Index Inversion
Instead of relying on the inefficient `.reversed.toList()[index]` syntax inside the lazy-loading list rendering engine, this codebase implements a highly optimized **mathematical calculation layer** directly within `ListView.builder`:

```dart
final reversedIndex = provider.expenses.length - 1 - index;
final expense = provider.expenses[reversedIndex];