import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

Future<void> showColorPickerDialog(BuildContext context, Color currentColor, Function(Color) onColorSelected) async {
  Color tempColor = currentColor;

  await showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text("Pick a color"),
      content: SingleChildScrollView(
        child: ColorPicker(
          pickerColor: currentColor,
          onColorChanged: (color) => tempColor = color,
        ),
      ),
      actions: [
        TextButton(
          child: Text("Cancel"),
          onPressed: () => Navigator.pop(context),
        ),
        ElevatedButton(
          child: Text("Select"),
          onPressed: () {
            onColorSelected(tempColor); // إعادة اللون للصفحة الرئيسية
            Navigator.pop(context);
          },
        ),
      ],
    ),
  );
}
