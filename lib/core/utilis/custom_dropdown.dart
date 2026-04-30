import 'package:flutter/material.dart';

class CustomDropdownField extends StatelessWidget {
  final String label;
  final String hint;
  final List<String> items;

  const CustomDropdownField({
    super.key,
    required this.label,
    required this.hint,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelMedium),
          DropdownButtonFormField<String>(
            hint: Text(hint, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
            isExpanded: true,
            icon: const Icon(Icons.arrow_drop_down),
            items: items.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (_) {},
            decoration: const InputDecoration(),
          ),
          // Divider sengaja dihilangkan karena DropdownButtonFormField sudah punya underline sendiri
        ],
      ),
    );
  }
}