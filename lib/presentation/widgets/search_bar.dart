import 'package:flutter/material.dart';

class NewsSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSearchPressed;
  final VoidCallback onClearPressed;

  const NewsSearchBar({
    super.key,
    required this.controller,
    required this.onSearchPressed,
    required this.onClearPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              hintText: 'Search',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          icon: const Icon(Icons.close),
          onPressed: onClearPressed,
        ),
        IconButton(
          icon: const Icon(Icons.tune),
          onPressed: () => FocusScope.of(context).unfocus(),
        ),
      ],
    );
  }
}
