import 'package:flutter/cupertino.dart';

class MeasureSize extends StatefulWidget {
  final Widget child;
  final ValueChanged<Size> onChange;

  const MeasureSize({required this.child, required this.onChange, Key? key}) : super(key: key);

  @override
  _MeasureSizeState createState() => _MeasureSizeState();
}

class _MeasureSizeState extends State<MeasureSize> {
  Size? oldSize;

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final newSize = context.size;
      if (newSize != null && oldSize != newSize) {
        oldSize = newSize;
        widget.onChange(newSize);  // Force update
        setState(() {}); // Ensure rebuild
      }
    });

    return widget.child;
  }
}
