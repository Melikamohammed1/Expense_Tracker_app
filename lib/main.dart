import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; 
import 'providers/expense_provider.dart'; 
import 'screens/homescreen.dart'; 

void main() {
  runApp(
    
    ChangeNotifierProvider(
      create: (context) => ExpenseProvider(),
      child: const ExpenseApp(),
    ),
  );
}

class ExpenseApp extends StatelessWidget {
  const ExpenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense Tracker',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}