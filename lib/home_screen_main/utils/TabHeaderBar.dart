import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';

class TableHeaderBar extends StatelessWidget {
  final List<String> headers;

  const TableHeaderBar({super.key, required this.headers});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppThemes.color8, // dark background
        border: Border.all(color: Colors.grey.shade800),
        borderRadius: BorderRadius.circular(6),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(
        children: List.generate(headers.length, (index) {
          return Expanded(
            flex: index == 0 ? 1 : 2, // give '#' less space
            child: Text(
              headers[index],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          );
        }),
      ),
    );
  }
}
