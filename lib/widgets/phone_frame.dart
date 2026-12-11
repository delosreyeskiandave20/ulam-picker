import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// On wide web screens, shows the app inside an Android phone frame
/// (Pixel-sized screen, status bar, camera hole, gesture bar) so it looks
/// like it does on a phone. On real phones and narrow windows the app is
/// shown full-screen as normal.
class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.child});

  final Widget child;

  /// Logical screen size of a Pixel phone.
  static const Size _screen = Size(412, 892);
  static const double _bezel = 12;
  static const double _statusBarHeight = 32;
  static const double _gestureBarHeight = 20;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    if (!kIsWeb || media.size.width < 600) return child;

    final scheme = Theme.of(context).colorScheme;
    final screenHeight = math.min(
      _screen.height,
      media.size.height - 2 * _bezel - 32,
    );
    final appHeight = screenHeight - _statusBarHeight - _gestureBarHeight;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [scheme.surfaceContainerHighest, scheme.primaryContainer],
        ),
      ),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(_bezel),
          decoration: BoxDecoration(
            color: const Color(0xFF1B1B1F),
            borderRadius: BorderRadius.circular(52),
            boxShadow: const [
              BoxShadow(
                color: Color(0x55000000),
                blurRadius: 40,
                offset: Offset(0, 20),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: SizedBox(
              width: _screen.width,
              height: screenHeight,
              child: Material(
                color: scheme.surface,
                child: Column(
                  children: [
                    const _StatusBar(height: _statusBarHeight),
                    SizedBox(
                      height: appHeight,
                      // Tell the app it is running on a phone-sized screen.
                      child: MediaQuery(
                        data: media.copyWith(
                          size: Size(_screen.width, appHeight),
                          padding: EdgeInsets.zero,
                          viewPadding: EdgeInsets.zero,
                        ),
                        child: child,
                      ),
                    ),
                    const _GestureBar(height: _gestureBarHeight),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Android-style status bar: clock, camera hole, signal/wifi/battery.
class _StatusBar extends StatefulWidget {
  const _StatusBar({required this.height});

  final double height;

  @override
  State<_StatusBar> createState() => _StatusBarState();
}

class _StatusBarState extends State<_StatusBar> {
  late final Timer _timer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(
      const Duration(seconds: 15),
      (_) => setState(() => _now = DateTime.now()),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurface;
    final hour = _now.hour % 12 == 0 ? 12 : _now.hour % 12;
    final time = '$hour:${_now.minute.toString().padLeft(2, '0')}';

    return SizedBox(
      height: widget.height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Text(
                  time,
                  style: TextStyle(
                    color: color,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Icon(Icons.signal_cellular_alt, size: 15, color: color),
                const SizedBox(width: 4),
                Icon(Icons.wifi, size: 15, color: color),
                const SizedBox(width: 4),
                Icon(Icons.battery_full, size: 15, color: color),
              ],
            ),
          ),
          // Punch-hole front camera.
          Container(
            width: 12,
            height: 12,
            decoration: const BoxDecoration(
              color: Color(0xFF1B1B1F),
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}

/// Android gesture navigation handle at the bottom of the screen.
class _GestureBar extends StatelessWidget {
  const _GestureBar({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      height: height,
      color: scheme.surfaceContainer,
      alignment: Alignment.center,
      child: Container(
        width: 108,
        height: 4,
        decoration: BoxDecoration(
          color: scheme.onSurface.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}
