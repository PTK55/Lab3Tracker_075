enum TransactionType { income, expense }

class Transaction {
  final String title;
  final double amount;
  final TransactionType type;

  Transaction({
    required this.title,
    required this.amount,
    required this.type,
  });
}
