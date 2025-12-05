import 'package:flutter/material.dart';

typedef CategoryCallback = void Function(String);

class FilterBottomSheet extends StatefulWidget {
  final String selected;

  final CategoryCallback onApply;

  const FilterBottomSheet({
    super.key,
    required this.selected,
    required this.onApply,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late String _current;

  final _categories = <String>[
    'business',
    'entertainment',
    'general',
    'health',
  ];

  @override
  void initState() {
    super.initState();
    _current = widget.selected;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Select category',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            const SizedBox(height: 16),
            ..._categories.map((c) {
              final selected = _current == c;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor:
                    selected ? const Color(0xFF142850) : Colors.white,
                    foregroundColor:
                    selected ? Colors.white : const Color(0xFF142850),
                    side: const BorderSide(color: Color(0xFF142850)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    setState(() => _current = c);
                  },
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      c[0].toUpperCase() + c.substring(1),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF142850),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: () {
                  widget.onApply(_current);
                  Navigator.of(context).pop();
                },
                child: const Text('Apply'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
