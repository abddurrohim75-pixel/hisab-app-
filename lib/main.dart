import 'package:flutter/material.dart';

void main() => runApp(const HisabApp());

class HisabApp extends StatelessWidget {
  const HisabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'হিসাব খাতা',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const HisabHomePage(),
    );
  }
}

class EntryItem {
  final String title;
  final double amount;
  final bool isIncome;

  EntryItem(this.title, this.amount, this.isIncome);
}

class HisabHomePage extends StatefulWidget {
  const HisabHomePage({super.key});

  @override
  State<HisabHomePage> createState() => _HisabHomePageState();
}

class _HisabHomePageState extends State<HisabHomePage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final List<EntryItem> _items = [];

  double get totalIncome => _items
      .where((e) => e.isIncome)
      .fold(0.0, (sum, e) => sum + e.amount);

  double get totalExpense => _items
      .where((e) => !e.isIncome)
      .fold(0.0, (sum, e) => sum + e.amount);

  double get balance => totalIncome - totalExpense;

  void _addEntry(bool isIncome) {
    final title = _titleController.text.trim();
    final amount = double.tryParse(_amountController.text.trim());

    if (title.isEmpty || amount == null || amount <= 0) return;

    setState(() {
      _items.insert(0, EntryItem(title, amount, isIncome));
      _titleController.clear();
      _amountController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('হিসাব রাখার অ্যাপ')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text('বর্তমান ব্যালেন্স'),
                    Text(
                      '৳ ${balance.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text('মোট আয়: ৳${totalIncome.toStringAsFixed(0)}'),
                        Text('মোট খরচ: ৳${totalExpense.toStringAsFixed(0)}'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'বিবরণ (যেমন: বাজার, বেতন)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'টাকার পরিমাণ',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () => _addEntry(true),
                    child: const Text('আয় যোগ করুন (+)'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _addEntry(false),
                    child: const Text('খরচ লিখুন (-)'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return ListTile(
                    title: Text(item.title),
                    trailing: Text(
                      '${item.isIncome ? '+' : '-'} ৳${item.amount.toStringAsFixed(0)}',
                      style: TextStyle(
                        color: item.isIncome ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
