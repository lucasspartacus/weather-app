import '../widgets/success_toast.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/gradient_button.dart';
import '../widgets/password_requirements.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final AuthService _authService = AuthService();
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureText = true;
  bool _obscureTextConfirm = true;

  bool hasUppercase = false;
  bool hasNumber = false;
  bool hasSpecial = false;
  bool hasMinLength = false;

  void _register() {
    if (_formKey.currentState!.validate()) {
      final username = _emailController.text;
      final password = _passwordController.text;

      final success = _authService.register(username, password);

      if (success) {
        SuccessToast.show(context, "User registered successfully");

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("User already exists")),
        );
      }
    }
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return "Enter email";
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) return "Enter a valid email";
    return null;
  }

  String? _validatePasswordMatch(String? value) {
    if (value == null || value.isEmpty) return "Confirm your password";
    if (value != _passwordController.text) return "Passwords do not match";
    return null;
  }

  void _checkPassword(String value) {
    setState(() {
      hasUppercase = value.contains(RegExp(r'[A-Z]'));
      hasNumber = value.contains(RegExp(r'[0-9]'));
      hasSpecial = value.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'));
      hasMinLength = value.length >= 8;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 151, 9, 216), Color(0xFF1E3C72)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(36)),
                elevation: 12,
                shadowColor: Colors.black45,
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Create Account",
                          style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E3C72)),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Register to get started",
                          style: TextStyle(fontSize: 16, color: Colors.black54),
                        ),
                        const SizedBox(height: 30),

                        // Name
                        CustomTextField(
                          label: "Name",
                          controller: _nameController,
                          prefixIcon: Icons.person,
                          validator: (value) =>
                              value!.isEmpty ? "Enter your name" : null,
                        ),
                        const SizedBox(height: 20),

                        // Email
                        CustomTextField(
                          label: "Email",
                          controller: _emailController,
                          prefixIcon: Icons.email,
                          validator: _validateEmail,
                        ),
                        const SizedBox(height: 20),

                        // Password
                        CustomTextField(
                          label: "Password",
                          controller: _passwordController,
                          obscureText: _obscureText,
                          prefixIcon: Icons.lock,
                          suffixIcon: IconButton(
                            icon: Icon(_obscureText
                                ? Icons.visibility_off
                                : Icons.visibility),
                            onPressed: () => setState(() => _obscureText = !_obscureText),
                          ),
                          validator: (value) {
                            if (!hasUppercase ||
                                !hasNumber ||
                                !hasSpecial ||
                                !hasMinLength) {
                              return "Password does not meet requirements";
                            }
                            return null;
                          },
                          onChanged: _checkPassword,
                        ),
                        const SizedBox(height: 10),

                        PasswordRequirements(
                          hasMinLength: hasMinLength,
                          hasUppercase: hasUppercase,
                          hasNumber: hasNumber,
                          hasSpecial: hasSpecial,
                        ),
                        const SizedBox(height: 20),

                        // Confirm Password
                        CustomTextField(
                          label: "Confirm Password",
                          controller: _confirmPasswordController,
                          obscureText: _obscureTextConfirm,
                          prefixIcon: Icons.lock,
                          suffixIcon: IconButton(
                            icon: Icon(_obscureTextConfirm
                                ? Icons.visibility_off
                                : Icons.visibility),
                            onPressed: () => setState(() =>
                                _obscureTextConfirm = !_obscureTextConfirm),
                          ),
                          validator: _validatePasswordMatch,
                        ),
                        const SizedBox(height: 30),

                        // Register Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: GradientButton(
                            label: "Register",
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                _register();
                              }
                            },
                          ),
                        ),
                        const SizedBox(height: 15),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Already have an account? "),
                            TextButton(
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const LoginScreen()),
                                );
                              },
                              child: const Text(
                                "Login",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E3C72)),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
