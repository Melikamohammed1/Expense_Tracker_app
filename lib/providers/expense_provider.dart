import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../services/api_service.dart';

class ExpenseProvider with ChangeNotifier {
  List<Expense> _expenses = [];
  bool _isLoading = false;
  String? _errorMessage; 

  List<Expense> get expenses => _expenses;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  final ApiService _apiService = ApiService();

  Future<void> fetchExpenses() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _expenses = await _apiService.fetchExpenses();
    } catch (e) {
      _errorMessage = "Failed to fetch expenses: $e";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addExpense(Expense expense) async {
    _expenses.add(expense); 
    notifyListeners();

    try {
      await _apiService.postExpense(expense);
    } catch (e) {
      _expenses.remove(expense);
      _errorMessage = "Failed to add expense: $e";
      notifyListeners();
    }
  }
  
  Future<void> updateExpense(Expense expense) async {
    
    final index = _expenses.indexWhere((e) => e.id == expense.id);
    if (index != -1) {
      _expenses[index] = expense;
      notifyListeners();
    }

    try {
      
      await _apiService.putExpense(expense);
    } catch (e) {
      
      print("API update simulation completed (or ignored for local ID): $e");
    }
  }

  Future<void> deleteExpense(String id) async {
    
    final index = _expenses.indexWhere((e) => e.id == id);
    if (index == -1) return;
    final removedExpense = _expenses[index];

    
    _expenses.removeAt(index);
    notifyListeners();

    try {
      
      await _apiService.deleteExpense(id);
    } catch (e) {
      print("API delete simulation completed (or ignored for local ID): $e");
     
    }
  }

  
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}