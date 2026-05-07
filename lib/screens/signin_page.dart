import 'dart:async';
import 'package:flutter/material.dart';
import 'package:travelor/screens/login_page.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // Forest & Fields palette
  static const Color forestDark = Color(0xFF1B4332);
  static const Color forestMid = Color(0xFF2D6A4F);
  static const Color forestLight = Color(0xFF74C69D);
  static const Color sunGold = Color(0xFFF9C74F);
  static const Color coral = Color(0xFFFF6B6B);
  static const Color background = Color(0xFFFAFDF7);
  static const Color inputFill = Color(0xFFEFF7F2);
  static const Color hintColor = Color(0xFF7A9E8E);

  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;
  bool _agreedToTerms = false;
  int _selectedRole = 0; // 0 = Traveler, 1 = Hotel Owner

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSignUp() async {
    if (!_agreedToTerms) {
      _showSnack("Please agree to the Terms & Conditions to continue.");
      return;
    }
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      // TODO: wire up your registration logic here
      await Future.delayed(const Duration(seconds: 2));
      setState(() => _isLoading = false);
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: forestMid,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),

              // ── Back button + Header ─────────────────────────────────────
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: inputFill,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: forestLight.withOpacity(0.4),
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: forestDark,
                        size: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Create Account",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: forestDark,
                          letterSpacing: 0.4,
                        ),
                      ),
                      Text(
                        "Join Travelor today",
                        style: TextStyle(fontSize: 13, color: hintColor),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // ── Role Selector ────────────────────────────────────────────
              _buildSectionLabel("I am a"),
              const SizedBox(height: 10),
              _RoleSelector(
                selected: _selectedRole,
                onChanged: (v) => setState(() => _selectedRole = v),
                forestDark: forestDark,
                forestMid: forestMid,
                forestLight: forestLight,
              ),

              const SizedBox(height: 28),

              // ── Form ─────────────────────────────────────────────────────
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Full name
                    _buildSectionLabel("Full Name"),
                    const SizedBox(height: 8),
                    _buildField(
                      controller: _fullNameController,
                      hint: "John Appleseed",
                      icon: Icons.person_outline_rounded,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return "Full name is required";
                        }
                        if (v.trim().length < 3) {
                          return "Name must be at least 3 characters";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    // Email
                    _buildSectionLabel("Email Address"),
                    const SizedBox(height: 8),
                    _buildField(
                      controller: _emailController,
                      hint: "you@example.com",
                      icon: Icons.mail_outline_rounded,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) {
                        if (v == null || v.isEmpty) return "Email is required";
                        final emailRegex = RegExp(r'^[\w.-]+@[\w.-]+\.\w{2,}$');
                        if (!emailRegex.hasMatch(v)) {
                          return "Enter a valid email address";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    // Phone
                    _buildSectionLabel("Phone Number"),
                    const SizedBox(height: 8),
                    _buildField(
                      controller: _phoneController,
                      hint: "+1 234 567 8900",
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return "Phone number is required";
                        }
                        if (v.replaceAll(RegExp(r'[\s+\-()]'), '').length < 8) {
                          return "Enter a valid phone number";
                        }
                        return null;
                      },
                    ),

                    // Hotel Owner extra field
                    if (_selectedRole == 1) ...[
                      const SizedBox(height: 18),
                      _buildSectionLabel("Hotel / Business Name"),
                      const SizedBox(height: 8),
                      _buildField(
                        hint: "Grand Palace Hotel",
                        icon: Icons.hotel_outlined,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return "Business name is required";
                          }
                          return null;
                        },
                      ),
                    ],

                    const SizedBox(height: 18),

                    // Password
                    _buildSectionLabel("Password"),
                    const SizedBox(height: 8),
                    _buildField(
                      controller: _passwordController,
                      hint: "Min. 8 characters",
                      icon: Icons.lock_outline_rounded,
                      obscure: _obscurePassword,
                      suffix: _visibilityToggle(
                        obscure: _obscurePassword,
                        onTap: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return "Password is required";
                        }
                        if (v.length < 8) {
                          return "Minimum 8 characters";
                        }
                        if (!v.contains(RegExp(r'[A-Z]'))) {
                          return "Include at least one uppercase letter";
                        }
                        if (!v.contains(RegExp(r'[0-9]'))) {
                          return "Include at least one number";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    // Confirm Password
                    _buildSectionLabel("Confirm Password"),
                    const SizedBox(height: 8),
                    _buildField(
                      controller: _confirmPasswordController,
                      hint: "Re-enter your password",
                      icon: Icons.lock_outline_rounded,
                      obscure: _obscureConfirm,
                      suffix: _visibilityToggle(
                        obscure: _obscureConfirm,
                        onTap: () =>
                            setState(() => _obscureConfirm = !_obscureConfirm),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return "Please confirm your password";
                        }
                        if (v != _passwordController.text) {
                          return "Passwords do not match";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 24),

                    // ── Password strength indicator ────────────────────
                    _PasswordStrengthBar(
                      password: _passwordController.text,
                      forestDark: forestDark,
                      forestLight: forestLight,
                      sunGold: sunGold,
                      coral: coral,
                      hintColor: hintColor,
                      onChanged: () => setState(() {}),
                      controller: _passwordController,
                    ),

                    const SizedBox(height: 24),

                    // ── Terms & Conditions ──────────────────────────────
                    GestureDetector(
                      onTap: () =>
                          setState(() => _agreedToTerms = !_agreedToTerms),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: _agreedToTerms
                                  ? forestDark
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: _agreedToTerms
                                    ? forestDark
                                    : forestLight,
                                width: 1.5,
                              ),
                            ),
                            child: _agreedToTerms
                                ? const Icon(
                                    Icons.check_rounded,
                                    size: 14,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                text: "I agree to Travelor's ",
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: hintColor,
                                  height: 1.5,
                                ),
                                children: [
                                  TextSpan(
                                    text: "Terms of Service",
                                    style: const TextStyle(
                                      color: forestMid,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const TextSpan(text: " and "),
                                  TextSpan(
                                    text: "Privacy Policy",
                                    style: const TextStyle(
                                      color: forestMid,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // ── Sign Up button ──────────────────────────────────
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _handleSignUp,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: forestDark,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: forestLight.withOpacity(0.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                "Create Account",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.6,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Divider
                    Row(
                      children: [
                        Expanded(
                          child: Divider(color: forestLight.withOpacity(0.4)),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            "or sign up with",
                            style: const TextStyle(
                              fontSize: 12,
                              color: hintColor,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(color: forestLight.withOpacity(0.4)),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Social buttons
                    Row(
                      children: [
                        Expanded(
                          child: _SocialButton(
                            label: "Google",
                            icon: Icons.g_mobiledata_rounded,
                            iconColor: coral,
                            forestDark: forestDark,
                            forestLight: forestLight,
                            onTap: () {},
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _SocialButton(
                            label: "Facebook",
                            icon: Icons.facebook_rounded,
                            iconColor: const Color(0xFF1877F2),
                            forestDark: forestDark,
                            forestLight: forestLight,
                            onTap: () {},
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // Already have account
                    Center(
                      child: GestureDetector(
                        onTap: () => Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (_) => const LoginScreen(),
                          ),
                        ),
                        child: RichText(
                          text: const TextSpan(
                            text: "Already have an account?  ",
                            style: TextStyle(fontSize: 14, color: hintColor),
                            children: [
                              TextSpan(
                                text: "Log In",
                                style: TextStyle(
                                  color: forestMid,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 36),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Helpers ──────────────────────────────────────────────────────────────

  Widget _buildSectionLabel(String text) => Text(
    text,
    style: const TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: forestDark,
      letterSpacing: 0.3,
    ),
  );

  Widget _buildField({
    TextEditingController? controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool obscure = false,
    Widget? suffix,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      style: const TextStyle(color: forestDark, fontSize: 15),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: hintColor, fontSize: 14),
        prefixIcon: Icon(icon, color: hintColor, size: 20),
        suffixIcon: suffix,
        filled: true,
        fillColor: inputFill,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: forestLight.withOpacity(0.3), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: forestMid, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: coral, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: coral, width: 1.5),
        ),
      ),
      validator: validator,
    );
  }

  Widget _visibilityToggle({
    required bool obscure,
    required VoidCallback onTap,
  }) {
    return IconButton(
      icon: Icon(
        obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        color: hintColor,
        size: 20,
      ),
      onPressed: onTap,
    );
  }
}

// ── Role Selector ───────────────────────────────────────────────────────────

class _RoleSelector extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onChanged;
  final Color forestDark, forestMid, forestLight;

  const _RoleSelector({
    required this.selected,
    required this.onChanged,
    required this.forestDark,
    required this.forestMid,
    required this.forestLight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: forestLight.withOpacity(0.15),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          _tab(0, Icons.luggage_rounded, "Traveler"),
          _tab(1, Icons.hotel_rounded, "Hotel Owner"),
        ],
      ),
    );
  }

  Widget _tab(int index, IconData icon, String label) {
    final bool active = selected == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: active ? forestDark : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 17, color: active ? Colors.white : forestMid),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: active ? Colors.white : forestMid,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Password Strength Bar ───────────────────────────────────────────────────

class _PasswordStrengthBar extends StatelessWidget {
  final TextEditingController controller;
  final Color forestDark, forestLight, sunGold, coral, hintColor;
  final VoidCallback onChanged;

  const _PasswordStrengthBar({
    required this.controller,
    required this.forestDark,
    required this.forestLight,
    required this.sunGold,
    required this.coral,
    required this.hintColor,
    required this.onChanged,
    required String password,
  });

  int _strength(String p) {
    if (p.isEmpty) return 0;
    int score = 0;
    if (p.length >= 8) score++;
    if (p.contains(RegExp(r'[A-Z]'))) score++;
    if (p.contains(RegExp(r'[0-9]'))) score++;
    if (p.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'))) score++;
    return score;
  }

  Color _barColor(int strength) {
    switch (strength) {
      case 1:
        return coral;
      case 2:
        return sunGold;
      case 3:
        return forestLight;
      case 4:
        return forestDark;
      default:
        return Colors.transparent;
    }
  }

  String _label(int strength) {
    switch (strength) {
      case 1:
        return "Weak";
      case 2:
        return "Fair";
      case 3:
        return "Good";
      case 4:
        return "Strong";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final strength = _strength(controller.text);
        if (controller.text.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: List.generate(4, (i) {
                return Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: EdgeInsets.only(right: i < 3 ? 6 : 0),
                    height: 4,
                    decoration: BoxDecoration(
                      color: i < strength
                          ? _barColor(strength)
                          : forestLight.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 6),
            Text(
              "Password strength: ${_label(strength)}",
              style: TextStyle(
                fontSize: 12,
                color: _barColor(strength),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        );
      },
    );
  }
}

// ── Social Button ───────────────────────────────────────────────────────────

class _SocialButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color iconColor, forestDark, forestLight;
  final VoidCallback onTap;

  const _SocialButton({
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.forestDark,
    required this.forestLight,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: forestLight.withOpacity(0.5), width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: iconColor, size: 22),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: forestDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
