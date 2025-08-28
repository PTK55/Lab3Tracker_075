import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'transaction.dart';
import 'transaction_provider.dart';

class AddTransactionPage extends ConsumerStatefulWidget {
  @override
  ConsumerState<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends ConsumerState<AddTransactionPage> {
  final _formKey = GlobalKey<FormState>();
  String _title = '';
  double _amount = 0.0;
  TransactionType _type = TransactionType.income;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('เพิ่มรายการ')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'ชื่อรายการ'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'กรุณากรอกชื่อรายการ' : null,
                onSaved: (value) => _title = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'จำนวนเงิน'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'กรุณากรอกจำนวนเงิน';
                  final amount = double.tryParse(value);
                  if (amount == null || amount <= 0) return 'จำนวนเงินไม่ถูกต้อง';
                  return null;
                },
                onSaved: (value) => _amount = double.parse(value!),
              ),
              ListTile(
                title: const Text('รายรับ'),
                leading: Radio<TransactionType>(
                  value: TransactionType.income,
                  groupValue: _type,
                  onChanged: (value) => setState(() => _type = value!),
                ),
              ),
              ListTile(
                title: const Text('รายจ่าย'),
                leading: Radio<TransactionType>(
                  value: TransactionType.expense,
                  groupValue: _type,
                  onChanged: (value) => setState(() => _type = value!),
                ),
              ),
              ElevatedButton(
                child: Text('เพิ่มรายการ'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();

                    ref.read(transactionProvider.notifier).addTransaction(
                      Transaction(title: _title, amount: _amount, type: _type),
                    );

                    Navigator.pop(context);
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
