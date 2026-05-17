# School Management System

This is a Flutter school management app prototype with login, signup, and dashboard screens.

## Current Project Structure

The current app code is intentionally small:

```text
lib/
  main.dart
  screens/
    login_screen.dart
    signup_screen.dart
    dashboard_screen.dart
```

- `main.dart` starts the app and opens `LoginScreen`.
- `login_screen.dart` contains the login form and routes to the dashboard or signup screen.
- `signup_screen.dart` contains the signup form and routes to the dashboard after account creation.
- `dashboard_screen.dart` shows a welcome message and stacked image cards.

## Goal: Fancy Login and Signup Buttons With Animated Backgrounds

This guide explains how to make the existing login and signup screens more catchy by adding:

- an animated floating-shape background
- modern glass-style form panels
- animated gradient buttons
- light press/tap motion on the buttons
- reusable UI widgets so both login and signup screens stay consistent

No dependency changes are required. Everything below uses Flutter's built-in animation and Material widgets.

## Before You Start

There is one existing issue in `lib/main.dart` that should be fixed before running the app:

```dart
colorScheme: .fromSeed(seedColor: Colors.deepPurple),
```

Change it to:

```dart
colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
```

This guide focuses on the login/signup visual upgrade, but the app must compile before testing those changes.

## Step 1: Create a Shared Animated Background Widget

Create a new folder:

```text
lib/widgets/
```

Then create this file:

```text
lib/widgets/animated_auth_background.dart
```

Full file:

```dart
import 'dart:math' as math;

import 'package:flutter/material.dart';

class AnimatedAuthBackground extends StatefulWidget {
  final Widget child;

  const AnimatedAuthBackground({
    super.key,
    required this.child,
  });

  @override
  State<AnimatedAuthBackground> createState() => _AnimatedAuthBackgroundState();
}

class _AnimatedAuthBackgroundState extends State<AnimatedAuthBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF101827),
                Color(0xFF123A63),
                Color(0xFF1E88E5),
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _AuthBackgroundPainter(_controller.value),
                ),
              ),
              Positioned.fill(child: widget.child),
            ],
          ),
        );
      },
    );
  }
}

class _AuthBackgroundPainter extends CustomPainter {
  final double progress;

  _AuthBackgroundPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    _drawCircle(
      canvas,
      size,
      baseX: 0.15,
      baseY: 0.18,
      radius: 90,
      color: Colors.white.withValues(alpha: 0.10),
      phase: 0,
    );
    _drawCircle(
      canvas,
      size,
      baseX: 0.86,
      baseY: 0.26,
      radius: 130,
      color: Colors.lightBlueAccent.withValues(alpha: 0.16),
      phase: 0.33,
    );
    _drawCircle(
      canvas,
      size,
      baseX: 0.22,
      baseY: 0.82,
      radius: 120,
      color: Colors.indigoAccent.withValues(alpha: 0.18),
      phase: 0.66,
    );
    _drawCircle(
      canvas,
      size,
      baseX: 0.92,
      baseY: 0.88,
      radius: 80,
      color: Colors.cyanAccent.withValues(alpha: 0.12),
      phase: 0.9,
    );

    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    for (var i = 0; i < 8; i++) {
      final y = size.height * (0.15 + i * 0.11);
      final wave = math.sin((progress * math.pi * 2) + i) * 18;
      final path = Path()
        ..moveTo(-20, y + wave)
        ..quadraticBezierTo(
          size.width * 0.5,
          y - 36 - wave,
          size.width + 20,
          y + wave,
        );
      canvas.drawPath(path, linePaint);
    }
  }

  void _drawCircle(
    Canvas canvas,
    Size size, {
    required double baseX,
    required double baseY,
    required double radius,
    required Color color,
    required double phase,
  }) {
    final angle = (progress + phase) * math.pi * 2;
    final offset = Offset(
      size.width * baseX + math.cos(angle) * 22,
      size.height * baseY + math.sin(angle) * 28,
    );

    final paint = Paint()
      ..color = color
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20);

    canvas.drawCircle(offset, radius, paint);
  }

  @override
  bool shouldRepaint(covariant _AuthBackgroundPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
```

What this does:

- Uses an `AnimationController` that loops forever.
- Paints softly moving circles and wave lines behind the form.
- Keeps the animation reusable for both login and signup.

## Step 2: Create a Reusable Fancy Button

Create this file:

```text
lib/widgets/fancy_auth_button.dart
```

Full file:

```dart
import 'package:flutter/material.dart';

class FancyAuthButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const FancyAuthButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  State<FancyAuthButton> createState() => _FancyAuthButtonState();
}

class _FancyAuthButtonState extends State<FancyAuthButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _shineAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1, end: 1.025).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _shineAnimation = Tween<double>(begin: -1.2, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: widget.onPressed,
          child: Ink(
            height: 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF00C6FF),
                  Color(0xFF0072FF),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0072FF).withValues(alpha: 0.35),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedBuilder(
                    animation: _shineAnimation,
                    builder: (context, child) {
                      return FractionalTranslation(
                        translation: Offset(_shineAnimation.value, 0),
                        child: Container(
                          width: 90,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withValues(alpha: 0),
                                Colors.white.withValues(alpha: 0.28),
                                Colors.white.withValues(alpha: 0),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(widget.icon, color: Colors.white),
                      const SizedBox(width: 10),
                      Text(
                        widget.label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

What this does:

- Adds a gradient background.
- Adds a soft glow.
- Adds a subtle breathing scale animation.
- Adds a moving shine effect across the button.
- Uses `InkWell` so taps still feel native.

## Step 3: Update the Login Screen

Replace the contents of:

```text
lib/screens/login_screen.dart
```

with this:

```dart
import 'package:flutter/material.dart';

import '../widgets/animated_auth_background.dart';
import '../widgets/fancy_auth_button.dart';
import 'dashboard_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  String _selectedRole = 'Student';

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedAuthBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Form(
                key: _formKey,
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 430),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.45),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.18),
                        blurRadius: 30,
                        offset: const Offset(0, 18),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Icon(
                        Icons.school,
                        size: 88,
                        color: Colors.blueAccent,
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Welcome Back!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Login to continue your school journey',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.blueGrey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 32),
                      DropdownButtonFormField<String>(
                        initialValue: _selectedRole,
                        decoration: const InputDecoration(
                          labelText: 'Login as',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                        items: ['Student', 'Teacher'].map((role) {
                          return DropdownMenuItem(
                            value: role,
                            child: Text(role),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedRole = value);
                          }
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _usernameController,
                        decoration: const InputDecoration(
                          labelText: 'Username',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter username';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.lock),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter password';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 30),
                      FancyAuthButton(
                        label: 'Login',
                        icon: Icons.login,
                        onPressed: _handleLogin,
                      ),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignupScreen(),
                            ),
                          );
                        },
                        child: const Text("Don't have an account? Sign Up"),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => DashboardScreen(
            userName: _usernameController.text.trim(),
          ),
        ),
      );
    }
  }
}
```

Important changes:

- Imports `AnimatedAuthBackground` and `FancyAuthButton`.
- Wraps the whole screen in `AnimatedAuthBackground`.
- Replaces the plain `ElevatedButton` with `FancyAuthButton`.
- Adds a modern centered form panel.
- Adds `dispose()` for text controllers.
- Uses `initialValue` instead of deprecated dropdown `value`.

## Step 4: Update the Signup Screen

Replace the contents of:

```text
lib/screens/signup_screen.dart
```

with this:

```dart
import 'package:flutter/material.dart';

import '../widgets/animated_auth_background.dart';
import '../widgets/fancy_auth_button.dart';
import 'dashboard_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  String _selectedRole = 'Student';

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedAuthBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
              child: Form(
                key: _formKey,
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 430),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.45),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.18),
                        blurRadius: 30,
                        offset: const Offset(0, 18),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.arrow_back),
                          ),
                          const Expanded(
                            child: Text(
                              'Create Account',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Colors.blueAccent,
                              ),
                            ),
                          ),
                          const SizedBox(width: 48),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Join your school dashboard in a few steps',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.blueGrey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 28),
                      DropdownButtonFormField<String>(
                        initialValue: _selectedRole,
                        decoration: const InputDecoration(
                          labelText: 'Role',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.badge_outlined),
                        ),
                        items: ['Student', 'Teacher'].map((role) {
                          return DropdownMenuItem(
                            value: role,
                            child: Text(role),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedRole = value);
                          }
                        },
                      ),
                      const SizedBox(height: 18),
                      TextFormField(
                        controller: _usernameController,
                        decoration: const InputDecoration(
                          labelText: 'Username',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter username';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter email';
                          }
                          if (!value.contains('@')) {
                            return 'Enter a valid email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Phone',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.phone_outlined),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter phone number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.lock),
                        ),
                        validator: (value) {
                          if (value == null || value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 28),
                      FancyAuthButton(
                        label: 'Create Account',
                        icon: Icons.person_add_alt_1,
                        onPressed: _handleSignup,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleSignup() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => DashboardScreen(
            userName: _usernameController.text.trim(),
          ),
        ),
        (route) => false,
      );
    }
  }
}
```

Important changes:

- Uses the same animated background as login.
- Uses the same animated button style as login.
- Adds validation for signup fields.
- Adds `dispose()` for all controllers.
- Removes the standard `AppBar` so the animation fills the full screen.
- Adds a custom back button inside the form panel.

## Step 5: Optional Input Field Polish

If you want all input fields to look softer, update the `InputDecoration` values in both screens like this:

```dart
decoration: InputDecoration(
  labelText: 'Username',
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
  ),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide(color: Colors.blueGrey.shade100),
  ),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
  ),
  prefixIcon: const Icon(Icons.person),
  filled: true,
  fillColor: Colors.white,
),
```

Apply the same pattern to role, email, phone, and password fields.

## Step 6: Run and Verify

After applying the code changes, run:

```bash
flutter analyze
```

Then run the app:

```bash
flutter run
```

Expected result:

- Login screen has an animated blue background.
- Signup screen has the same animated background.
- Login button has gradient, glow, scale, and shine motion.
- Signup button uses the same fancy button style.
- Text fields still validate before routing.
- Login and signup still navigate to `DashboardScreen`.

## Notes About the Existing Test

The current `test/widget_test.dart` still appears to be based on Flutter's default counter app template. It references `MyApp`, but this project uses `SchoolApp`.

If you run tests, update the test later to target this app's real login screen instead of the old counter example.

