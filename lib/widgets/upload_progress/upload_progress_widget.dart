import 'package:flutter/material.dart';

// Model class for upload progress
class UploadProgressItem {
  final String id;
  final String fileName;
  final double progress;
  final int remainingSeconds;

  UploadProgressItem({
    required this.id,
    required this.fileName,
    required this.progress,
    required this.remainingSeconds,
  });

  UploadProgressItem copyWith({
    String? id,
    String? fileName,
    double? progress,
    int? remainingSeconds,
  }) {
    return UploadProgressItem(
      id: id ?? this.id,
      fileName: fileName ?? this.fileName,
      progress: progress ?? this.progress,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
    );
  }
}

// Upload Progress Manager - Singleton to manage state globally
class UploadProgressManager extends ChangeNotifier {
  static final UploadProgressManager _instance = UploadProgressManager._internal();
  factory UploadProgressManager() => _instance;
  UploadProgressManager._internal();

  final List<UploadProgressItem> _uploadItems = [];
  OverlayEntry? _overlayEntry;

  List<UploadProgressItem> get uploadItems => List.unmodifiable(_uploadItems);
  bool get hasUploads => _uploadItems.isNotEmpty;

  // Add or update upload progress
  void updateUpload({
    required String id,
    required String fileName,
    required double progress,
    required int remainingSeconds,
  }) {
    final existingIndex = _uploadItems.indexWhere((item) => item.id == id);
    
    if (existingIndex != -1) {
      _uploadItems[existingIndex] = _uploadItems[existingIndex].copyWith(
        progress: progress,
        remainingSeconds: remainingSeconds,
      );
    } else {
      _uploadItems.add(UploadProgressItem(
        id: id,
        fileName: fileName,
        progress: progress,
        remainingSeconds: remainingSeconds,
      ));
    }

    if (!hasUploads) {
      _showOverlay();
    }
    
    notifyListeners();

    // Auto remove completed uploads after 2 seconds
    if (progress >= 1.0) {
      Future.delayed(const Duration(seconds: 2), () {
        removeUpload(id);
      });
    }
  }

  // Remove specific upload
  void removeUpload(String id) {
    _uploadItems.removeWhere((item) => item.id == id);
    notifyListeners();

    if (!hasUploads) {
      _hideOverlay();
    }
  }

  // Clear all uploads
  void clearAll() {
    _uploadItems.clear();
    _hideOverlay();
    notifyListeners();
  }

  // Show overlay
  void _showOverlay() {
    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => _UploadProgressOverlay(manager: this),
    );

    Overlay.of(NavigationService.navigatorKey.currentContext!)?.insert(_overlayEntry!);
  }

  // Hide overlay
  void _hideOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}

// Navigation Service to get current context
class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
}

// The overlay widget that shows the upload progress
class _UploadProgressOverlay extends StatefulWidget {
  final UploadProgressManager manager;

  const _UploadProgressOverlay({required this.manager});

  @override
  State<_UploadProgressOverlay> createState() => _UploadProgressOverlayState();
}

class _UploadProgressOverlayState extends State<_UploadProgressOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _animationController.forward();
    widget.manager.addListener(_onManagerChanged);
  }

  void _onManagerChanged() {
    if (!widget.manager.hasUploads) {
      _animationController.reverse().then((_) {
        if (mounted) {
          widget.manager._overlayEntry?.remove();
          widget.manager._overlayEntry = null;
        }
      });
    }
  }

  @override
  void dispose() {
    widget.manager.removeListener(_onManagerChanged);
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 20,
      right: 20,
      child: SlideTransition(
        position: _slideAnimation,
        child: AnimatedBuilder(
          animation: widget.manager,
          builder: (context, child) {
            if (!widget.manager.hasUploads) {
              return const SizedBox.shrink();
            }

            return Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(12),
              color: Colors.transparent,
              child: Container(
                width: 320,
                constraints: const BoxConstraints(maxHeight: 300),
                decoration: BoxDecoration(
                  color: const Color(0xFF2D2D2D),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Header
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.cloud_upload,
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Uploading ${widget.manager.uploadItems.length} file${widget.manager.uploadItems.length > 1 ? 's' : ''}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () => widget.manager.clearAll(),
                            child: const Icon(
                              Icons.close,
                              color: Colors.grey,
                              size: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Upload items
                    Flexible(
                      child: ListView.builder(
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 16),
                        itemCount: widget.manager.uploadItems.length,
                        itemBuilder: (context, index) {
                          final item = widget.manager.uploadItems[index];
                          return _UploadProgressItem(item: item);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// Individual upload progress item widget
class _UploadProgressItem extends StatelessWidget {
  final UploadProgressItem item;

  const _UploadProgressItem({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.fileName,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${(item.progress * 100).toInt()}% • ${item.remainingSeconds} seconds left',
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: item.progress,
            backgroundColor: Colors.grey[800],
            valueColor: AlwaysStoppedAnimation<Color>(
              item.progress >= 1.0 ? Colors.green : Colors.blue,
            ),
            minHeight: 4,
          ),
        ],
      ),
    );
  }
}
