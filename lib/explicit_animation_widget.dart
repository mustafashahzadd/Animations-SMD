import "package:flutter/material.dart";

// EXPLICIT ANIMATION
// Uses AnimationController + CurvedAnimation + FadeTransition
// to fade the Flutter logo in and out on demand.
// Mirrors the "fade-in logo" tutorial:
// https://docs.flutter.dev/ui/animations/tutorial
class ExplicitAnimationWidget extends StatefulWidget {
  const ExplicitAnimationWidget({super.key});

  @override
  State<ExplicitAnimationWidget> createState() =>
      _ExplicitAnimationWidgetState();
}

class _ExplicitAnimationWidgetState extends State<ExplicitAnimationWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _opacityAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _playForward() => _controller.forward(from: 0.0);
  void _playReverse() => _controller.reverse(from: 1.0);
  void _playRepeat() => _controller.repeat(reverse: true);
  void _stop() => _controller.stop();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              "AnimationController + FadeTransition",
              style: TextStyle(fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FadeTransition(
              opacity: _opacityAnimation,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.deepPurple.shade50,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withValues(alpha: 0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Center(child: FlutterLogo(size: 80)),
              ),
            ),
            const SizedBox(height: 24),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: _playForward,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text("Fade In"),
                ),
                FilledButton.icon(
                  onPressed: _playReverse,
                  icon: const Icon(Icons.fast_rewind),
                  label: const Text("Fade Out"),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.deepPurple.shade300,
                  ),
                ),
                FilledButton.icon(
                  onPressed: _playRepeat,
                  icon: const Icon(Icons.repeat),
                  label: const Text("Loop"),
                  style: FilledButton.styleFrom(backgroundColor: Colors.indigo),
                ),
                OutlinedButton.icon(
                  onPressed: _stop,
                  icon: const Icon(Icons.stop),
                  label: const Text("Stop"),
                ),
              ],
            ),
            const SizedBox(height: 16),
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                return Column(
                  children: [
                    LinearProgressIndicator(
                      value: _controller.value,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Opacity: ${(_controller.value * 100).toStringAsFixed(0)}%",
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
