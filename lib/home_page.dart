import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lab3_075tracker/Transaction.dart';
import 'transaction_provider.dart';
import 'add_transaction_page.dart';

class HomePage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactions = ref.watch(transactionProvider);
    final total = ref.read(transactionProvider.notifier).total;

    return Scaffold(
      appBar: AppBar(title: Text('บันทึกรายรับ-รายจ่าย')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text("ยอดสุทธิ: ${total.toStringAsFixed(2)} บาท",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (_, index) {
                final tx = transactions[index];
                return ListTile(
                  title: Text(tx.title),
                  subtitle: Text("${tx.amount} บาท"),
                  trailing: Text(tx.type == TransactionType.income ? "รายรับ" : "รายจ่าย"),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AddTransactionPage()),
        ),
      ),
    );
  }
}
