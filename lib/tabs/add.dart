 import 'package:flutter/material.dart';
import 'package:my_new_app/other/Locals.dart';

class AddPageUI extends StatefulWidget {
  const AddPageUI({super.key});

  @override
  State<AddPageUI> createState() => _AddPageUIState();
}

class _AddPageUIState extends State<AddPageUI> {
  final List<Map<String, String>> _items = [];

  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  String _selectedType = "Expense"; // القيمة المخزنة بالإنجليزية

  void _openAddForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final locals = Locals.of(context);

        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: locals?.amountTransleted ?? "Amount",
                 ),
              ),
              TextField(
                controller: _categoryController,
                decoration: InputDecoration(
                  labelText: locals?.categoryTransleted ?? "Category",
                ),
              ),
              TextField(
                controller: _descController,
                decoration: InputDecoration(
                  labelText: locals?.descriptionTransleted ?? "Description",
                ),
              ),
              TextField(
                controller: _dateController,
                decoration: InputDecoration(
                  labelText: locals?.dataTransleted ?? "Date",
                ),
                readOnly: true,
                onTap: () async {
                  final pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100),
                  );
                  if (pickedDate != null) {
                    _dateController.text =
                        "${pickedDate.year}-${pickedDate.month}-${pickedDate.day}";
                  }
                },
              ),
              const SizedBox(height: 10),
              DropdownButton<String>(
                value: _selectedType,
                items: ["Expense", "Income"]
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(type == "Expense"
                            ? locals?.expenseTransleted ?? "Expense"
                            : locals?.incomeTransleted ?? "Income"),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedType = val!;
                  });
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  //   تحقق من الحقول الفارغة
                  if (_amountController.text.isEmpty ||
                      _categoryController.text.isEmpty ||
                      _descController.text.isEmpty ||
                      _dateController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text('Please fill all fields before adding!'),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  setState(() {
                    _items.add({
                      "amount": _amountController.text,
                      "category": _categoryController.text,
                      "desc": _descController.text,
                      "date": _dateController.text,
                      "type": _selectedType,
                    });
                  });
                  Navigator.pop(context);
                  _amountController.clear();
                  _categoryController.clear();
                  _descController.clear();
                  _dateController.clear();
                },
                child: Text(
                  locals?.addTransleted ?? "Add",
                  style: const TextStyle(
                     fontFamily: 'lato',
                    color: Color.fromARGB(255, 178, 25, 25)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final locals = Locals.of(context);

    return Scaffold(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
      ? Colors.black
      : Colors.white,
  
      appBar: AppBar(title: const Text('')),
      body: _items.isEmpty
          ? Center(
              child: Text(
                locals?.noItemsYetTransleted ?? "No items yet,add something!",
                style: const TextStyle(fontSize: 15, 
                 fontFamily: 'lato',
                color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Icon(
                      item["type"] == "Expense"
                          ? Icons.remove_circle
                          : Icons.add_circle,
                      color:
                          item["type"] == "Expense" ? Colors.red : Colors.green,
                    ),
                    title: Text("${item["category"]} - \$${item["amount"]}"),
                    subtitle: Text(
                        "${item["desc"]}\n${item["date"]} | ${item["type"] == "Expense" ? locals?.expenseTransleted ?? "Expense" : locals?.incomeTransleted ?? "Income"}"),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddForm,
        backgroundColor: const Color.fromARGB(255, 183, 37, 37),
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
