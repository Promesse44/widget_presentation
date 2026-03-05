import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Overlay Demo',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const OverlayDemoPage(),
    );
  }
}

class OverlayDemoPage extends StatefulWidget {
  const OverlayDemoPage({super.key});

  @override
  State<OverlayDemoPage> createState() => _OverlayDemoPageState();
}

class _OverlayDemoPageState extends State<OverlayDemoPage> {
  OverlayEntry? _overlayEntry;

  // PROPERTY 1: builder - what gets displayed on top
  OverlayEntry _buildNotification() {
    return OverlayEntry(
      builder: (context) => Positioned(
        top: 60,
        left: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1E3A5F),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.person_add, color: Colors.white, size: 24),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'alex_dev started following you',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
                GestureDetector(
                  onTap: _dismiss,
                  child: const Icon(
                    Icons.close,
                    color: Colors.white70,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // the overlay with confirm/cancel buttons
  OverlayEntry _buildConfirmPopup() {
    return OverlayEntry(
      builder: (context) => Material(
        color: const Color(0x99000000),
        child: Center(
          child: Container(
            width: 280,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Delete this item?',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                const Text(
                  'This action cannot be undone.',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: _dismiss,
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _dismiss,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8B2942),
                      ),
                      child: const Text(
                        'Delete',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // loading popup that covers the whole screen
  OverlayEntry _buildLoadingScreen() {
    return OverlayEntry(
      builder: (context) => Material(
        color: const Color(0xDD1A1A2E),
        child: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(color: Color(0xFF4ECCA3)),
              SizedBox(height: 14),
              Text('Please wait...', style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
      ),
    );
  }

  // PROPERTY 2: Overlay.of(context).insert() - puts it on screen
  void _showNotification() {
    _dismiss();
    final entry = _buildNotification();
    _overlayEntry = entry;
    Overlay.of(context).insert(entry);

    // PROPERTY 3: remove() - takes it off after 3 sec
    Future.delayed(const Duration(seconds: 3), () {
      if (_overlayEntry == entry) {
        entry.remove();
        _overlayEntry = null;
      }
    });
  }

  void _showConfirm() {
    _dismiss();
    _overlayEntry = _buildConfirmPopup();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _showLoading() {
    _dismiss();
    final entry = _buildLoadingScreen();
    _overlayEntry = entry;
    Overlay.of(context).insert(entry);

    Future.delayed(const Duration(seconds: 2), () {
      if (_overlayEntry == entry) {
        entry.remove();
        _overlayEntry = null;
      }
    });
  }

  void _dismiss() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _dismiss();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      appBar: AppBar(
        title: const Text('Overlay Widget'),
        backgroundColor: const Color(0xFF1E3A5F),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 45),

            _btn(
              'Show Notification',
              const Color(0xFF1E3A5F),
              _showNotification,
            ),
            const SizedBox(height: 14),
            _btn('Show Confirm Dialog', const Color(0xFF8B2942), _showConfirm),
            const SizedBox(height: 14),
            _btn('Show Loading', const Color(0xFF2D6A4F), _showLoading),
          ],
        ),
      ),
    );
  }

  Widget _btn(String text, Color bgColor, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(text, style: const TextStyle(fontSize: 15)),
    );
  }
}