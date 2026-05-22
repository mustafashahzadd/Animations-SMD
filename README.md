# CW5 - Flutter Animations: Implicit & Explicit

## Group Information
> **Group Number:** _(fill in your group number)_
> **Members:**
> - Member 1 - _(name / student ID)_
> - Member 2 - _(name / student ID)_
> - Member 3 - _(name / student ID)_

---

## Assignment Description

Build a Flutter app that showcases **both implicit and explicit animations** on a single page.

| Type | Widget Used | What it does |
|------|-------------|--------------|
| **Explicit** | AnimationController + FadeTransition | Manually driven fade-in/out of the Flutter logo |
| **Implicit** | AnimatedContainer + AnimatedDefaultTextStyle | Auto-tweened size, color, border-radius on tap |

---

## Project Structure

```
lib/
main.dart                       # App entry point & single-page scaffold
explicit_animation_widget.dart  # Explicit animation (AnimationController)
implicit_animation_widget.dart  # Implicit animation (AnimatedContainer)
```

---

## Widget 1 - Explicit Animation (ExplicitAnimationWidget)

**Key concepts:**
- AnimationController - manually drives the animation forward, backward, or looping.
- CurvedAnimation - wraps the controller to apply an easeIn curve.
- FadeTransition - listens to the Animation<double> and rebuilds only the opacity layer.
- AnimatedBuilder - rebuilds a small sub-tree (progress bar) whenever the controller ticks.

**Controls:**
- Fade In  -> controller.forward(from: 0)
- Fade Out -> controller.reverse(from: 1)
- Loop     -> controller.repeat(reverse: true)
- Stop     -> controller.stop()

Reference: https://docs.flutter.dev/ui/animations/tutorial

---

## Widget 2 - Implicit Animation (ImplicitAnimationWidget)

**Key concepts:**
- AnimatedContainer - when properties change inside setState, Flutter automatically tweens from old to new values.
- AnimatedSwitcher - cross-fades between two icons when state toggles.
- AnimatedDefaultTextStyle - smoothly interpolates font size and weight.
- No AnimationController needed - Flutter owns the controller internally.

**Interaction:** Tap "Animate!" to toggle; the container expands, changes colour, rounds corners, and swaps its icon - all animated.

Reference: https://docs.flutter.dev/codelabs/implicit-animations

---

## How to Run

```
flutter pub get
flutter run
```

Tested on Flutter 3.41.1 / Dart 3.11.0.