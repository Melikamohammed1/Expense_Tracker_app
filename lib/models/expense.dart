class Expense {
  final String id;
  final String title;
  final double amount;

  Expense({required this.id, required this.title, required this.amount});

  factory Expense.fromJson(Map<String, dynamic> json) {
  return Expense(
    id: json['id']?.toString() ?? '0', 
    title: json['title'] ?? 'No Title', 
    
    amount: (json['amount'] != null) 
        ? (json['amount'] as num).toDouble() 
        : 0.0,
  );
}
}