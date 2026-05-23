 import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_new_app/providers/postprovider.dart';
import 'package:my_new_app/other/Locals.dart';

Widget buildTransactionTile(BuildContext context, String title, IconData icon) {
  final provider = context.read<PostProvider>();
  final locals = Locals.of(context);

  final _amountController = TextEditingController(
    text: provider.getAmount(title)?.toString() ?? '',
  );

  final _formKey = GlobalKey<FormState>();
  DateTime? selectedDate;

  return ListTile(
    leading: Icon(icon),
    title: Text(
      title,
      style: GoogleFonts. lato(fontSize: 16),
    ),
    trailing: Consumer<PostProvider>(
      builder: (context, provider, child) {
        final amount = provider.getAmount(title) ?? 0.0;
        final date = provider.getDate(title);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '\$${amount.toStringAsFixed(2)}',
              style: GoogleFonts. lato(color: Colors.red, fontWeight: FontWeight.bold),
            ),
            Text(
              date != null
                  ? "${date.day}/${date.month}/${date.year}"
                  : locals?.noDataTransleted ?? "No date",
              style: GoogleFonts. lato(fontSize: 12, color: Colors.grey),
            ),
          ],
        );
      },
    ),
    onTap: () {
      showDialog(
        context: context,
        builder: (context) => StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              title: Text(
                "${locals?.addTransleted ?? 'Add'} $title ${locals?.detailsTransleted ?? 'Details'}",
                style: GoogleFonts. lato(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 189, 44, 34),
                ),
              ),
              content: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      style: GoogleFonts.lato(fontSize: 16),
                      decoration: InputDecoration(
                        labelText: locals?.enterAmountTransleted ?? 'Enter Amount',
                        prefixIcon: const Icon(Icons.attach_money),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Theme.of(context).colorScheme.primary,
                            width: 2,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return locals?.enterAmountTransleted ?? "Enter a valid amount";
                        }
                        if (double.tryParse(value) == null) {
                          return "Must be a number";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            selectedDate == null
                                ? locals?.noDateSelectedTransleted ?? "No date selected"
                                : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                            style: GoogleFonts.lato(fontSize: 14),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.date_range),
                          onPressed: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100),
                            );

                            if (pickedDate != null) {
                              setState(() {
                                selectedDate = pickedDate;
                              });
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    locals?.cancelTransleted ?? 'Cancel',
                    style: GoogleFonts.lato(
                      color: const Color.fromARGB(255, 211, 64, 53),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() ?? false) {
                      final amount = double.tryParse(_amountController.text) ?? 0.0;
                      context.read<PostProvider>().updateAmount(
                            title,
                            amount,
                            date: selectedDate,
                          );
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 221, 66, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    locals?.saveTransleted ?? "Save",
                    style: GoogleFonts.lato(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            );
          },
        ),
      );
    },
  );
}
