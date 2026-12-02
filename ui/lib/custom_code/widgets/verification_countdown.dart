// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';
import 'dart:math' as math;

class VerificationCountdown extends StatefulWidget {
  const VerificationCountdown({
    super.key,
    this.width,
    this.height,
    this.startTimer,
    this.onComplete,
  });

  final double? width;
  final double? height;
  final bool? startTimer;
  final Future Function()? onComplete;

  @override
  State<VerificationCountdown> createState() => _VerificationCountdownState();
}

class _VerificationCountdownState extends State<VerificationCountdown> {
  static const int _durationSeconds = 60;

  Timer? _timer;

  int _remainingSeconds = _durationSeconds;

  bool _completed = false;
  bool _isRunning = false;

  @override
  void initState() {
    super.initState();

    if (widget.startTimer == true) {
      _startCountdown();
    }
  }

  @override
  void didUpdateWidget(
    covariant VerificationCountdown oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    final wasStarted = oldWidget.startTimer == true;
    final shouldStart = widget.startTimer == true;

    // Start only when the boolean changes to true.
    if (!wasStarted && shouldStart) {
      _startCountdown();
    }

    // Stop and reset when the boolean changes to false.
    if (wasStarted && !shouldStart) {
      _stopAndReset();
    }
  }

  void _startCountdown() {
    _timer?.cancel();

    setState(() {
      _remainingSeconds = _durationSeconds;
      _completed = false;
      _isRunning = true;
    });

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        setState(() {
          _remainingSeconds = math.max(
            0,
            _remainingSeconds - 1,
          );
        });

        if (_remainingSeconds <= 0) {
          timer.cancel();
          _isRunning = false;
          _completeCountdown();
        }
      },
    );
  }

  void _stopAndReset() {
    _timer?.cancel();

    setState(() {
      _remainingSeconds = _durationSeconds;
      _completed = false;
      _isRunning = false;
    });
  }

  Future<void> _completeCountdown() async {
    if (_completed) return;

    _completed = true;

    if (widget.onComplete != null) {
      await widget.onComplete!();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final time = _remainingSeconds.toString().padLeft(2, '0');

    final progress = _remainingSeconds / _durationSeconds;

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final timerColor =
        isDarkMode ? const Color(0xFFFFFFFF) : const Color(0xFF090808);

    return SizedBox(
      width: widget.width ?? 200,
      height: widget.height ?? 200,
      child: Center(
        child: AspectRatio(
          aspectRatio: 1,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size.infinite,
                painter: _CountdownRingPainter(
                  progress: progress,
                ),
              ),
              Center(
                child: Text(
                  time,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Digital 7',
                    fontSize: 28,
                    height: 1.0,
                    fontWeight: FontWeight.normal,
                    color: timerColor,
                    letterSpacing: 2.0,
                  ),
                  strutStyle: const StrutStyle(
                    fontSize: 28,
                    height: 1.0,
                    forceStrutHeight: true,
                  ),
                  textHeightBehavior: const TextHeightBehavior(
                    applyHeightToFirstAscent: false,
                    applyHeightToLastDescent: false,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CountdownRingPainter extends CustomPainter {
  final double progress;

  _CountdownRingPainter({
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final radius = math.min(
          size.width,
          size.height,
        ) *
        0.42;

    const strokeWidth = 3.0;

    final rect = Rect.fromCircle(
      center: center,
      radius: radius,
    );

    // Background circular track.
    final backgroundPaint = Paint()
      ..color = const Color(0xFFDBE2E7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(
      center,
      radius,
      backgroundPaint,
    );

    // Green countdown progress ring.
    final progressPaint = Paint()
      ..color = const Color(0xFF09AC71)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final sweepAngle = 2 * math.pi * progress.clamp(0.0, 1.0);

    if (progress > 0) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        sweepAngle,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(
    covariant _CountdownRingPainter oldDelegate,
  ) {
    return oldDelegate.progress != progress;
  }
}

// Set your widget name, define your parameter, and then add the
// boilerplate code using the `</>` button on the right!
