import 'package:flutter/material.dart';

class CommonOverlay {
  static OverlayEntry showOverlay({
    required BuildContext context,
    required double top,
    required double left,
    required double width,
    required double minHeight,
    required double maxHeight,
    required Widget content,
    BoxDecoration? decoration,
    VoidCallback? onClose,
    bool? crossVisible = true
  }) {
    late OverlayEntry overlayEntry;
    overlayEntry = OverlayEntry(
      builder: (overlayContext) {
        return Positioned(
          top: top,
          left: left + 16,
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: width,
              decoration: decoration ?? BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: Colors.black.withOpacity(0.5),
              ),
              child: Column(
                children: [
                  SizedBox(width: 8.0),
                  // Close button
                  crossVisible! == true?
                  Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: const EdgeInsets.only(left:8.0,right: 8.0,top:8.0),
                      child: GestureDetector(
                        onTap: () {
                          if (onClose != null) onClose();
                        },
                        child: Icon(Icons.close, color: Colors.white, size: 16),
                      ),
                    ),
                  ):Container(),
                  // Dynamic Content
                  Container(
                    constraints: BoxConstraints(
                      minHeight: minHeight,
                      maxHeight: maxHeight,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: content,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    Overlay.of(context).insert(overlayEntry);
    return overlayEntry;
  }
}
