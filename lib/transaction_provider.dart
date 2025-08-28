import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'transaction.dart';

class TransactionNotifier extends StateNotifier<List<Transaction>> {
  TransactionNotifier() : super([]);

  void addTransaction(Transaction tx) {
    state = [...state, tx];
  }

  double get total {
    double income = 0, expense = 0;
    for (var tx in state) {
      if (tx.type == TransactionType.income) income += tx.amount;
      else expense += tx.amount;
    }
    return income - expense;
  }
}

final transactionProvider = StateNotifierProvider<TransactionNotifier, List<Transaction>>(
  (ref) => TransactionNotifier(),
);
