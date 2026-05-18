import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/expense.dart';

class ApiService {
  final String baseUrl = "https://jsonplaceholder.typicode.com"; 

  
  Future<List<Expense>> fetchExpenses() async {
    final response = await http.get(Uri.parse('$baseUrl/posts'));
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((e) => Expense.fromJson(e)).toList();
    }
    throw Exception("Failed to load");
  }

  
  Future<Expense> postExpense(Expense expense) async {
    final response = await http.post(
      Uri.parse('$baseUrl/posts'),
      body: json.encode({'title': expense.title, 'amount': expense.amount}),
    );
    if (response.statusCode == 201) {
      return Expense.fromJson(json.decode(response.body));
    }
    throw Exception("Failed to create");
  }

  
  Future<void> putExpense(Expense expense) async {
    final response = await http.put(
      Uri.parse('$baseUrl/posts/${expense.id}'),
      body: json.encode({'title': expense.title, 'amount': expense.amount}),
    );
    if (response.statusCode != 200) throw Exception("Failed to update");
  }

  
  Future<void> deleteExpense(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/posts/$id'));
    if (response.statusCode != 200) throw Exception("Failed to delete");
  }
}