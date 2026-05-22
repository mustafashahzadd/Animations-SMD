import "package:flutter/material.dart";

// IMPLICIT ANIMATION
// Uses AnimatedContainer to smoothly interpolate between two visual states
// whenever the state changes - Flutter handles the tweening automatically.
// Mirrors the implicit-animations codelab:
// https://docs.flutter.dev/codelabs/implicit-animations
class ImplicitAnimationWidget extends StatefulWidget {
  const ImplicitAnimationWidget({super.key});

  @override
  State<ImplicitAnimationWidget> createState() =>
      _ImplicitAnimationWidgetState();
}

class _ImplicitAnimationWidgetState extends State<ImplicitAnimationWidget> {
  bool _expanded = false;
  bool _rounded = false;
  Color _color = Colors.deepPurple;

  static const _colors = [
    Colors.deepPurple,
    Colors.teal,
    Colors.orange,
    Colors.pink,
    Colors.indigo,
  ];
  int _colorIndex = 0;

  void _toggle() {
    setState(() {
      _expanded = !_expanded;
      _rounded = !_rounded;
      _colorIndex = (_colorIndex + 1) % _colors.length;
      _color = _colors[_colorIndex];
    });
  }

  @override
  Widget build(BuildContext context) {
    final double size = _expanded ? 200.0 : 100.0;
    final double radius = _rounded ? 80.0 : 8.0;

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              "AnimatedContainer",
              style: TextStyle(fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              "Tap the button - Flutter automatically tweens size, color, and border-radius.",
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                width: size,
                height: size,
                decoration: BoxDecoration(
                  color: _color,
                  borderRadius: BorderRadius.circular(radius),
                  boxShadow: [
                    BoxShadow(
                      color: _color.withValues(alpha: 0.4),
                      blurRadius: _expanded ? 20 : 6,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  child: Icon(
                    _expanded ? Icons.star : Icons.favorite,
                    key: ValueKey<bool>(_expanded),
                    color: Colors.white,
                    size: size * 0.45,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 600),
              style: TextStyle(
                fontSize: _expanded ? 18 : 13,
                fontWeight: _expanded ? FontWeight.bold : FontWeight.normal,
                color: _color,
              ),
              child: const Text("State has changed!"),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _toggle,
              icon: const Icon(Icons.auto_awesome),
              label: const Text("Animate!"),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _InfoChip(
                  label: "Size",
                  value: "${size.toInt()}x${size.toInt()}",
                ),
                const SizedBox(width: 8),
                _InfoChip(label: "Radius", value: "${radius.toInt()}"),
                const SizedBox(width: 8),
                _InfoChip(
                  label: "Color",
                  value:
                      "#${_color.toARGB32().toRadixString(16).substring(2).toUpperCase()}",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        "$label: $value",
        style: const TextStyle(fontSize: 11, color: Colors.black87),
      ),
    );
  }
}
