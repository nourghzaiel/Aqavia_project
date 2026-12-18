import 'package:flutter/material.dart';
import 'package:hawalayk/core/style/app_colors.dart';

class AuthTextField extends StatefulWidget {
  const AuthTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    required this.validator,
    this.isPassword = false,
    this.isEmail = true,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final FormFieldValidator<String> validator;
  final bool isPassword;
  final bool isEmail;
  final TextInputType? keyboardType;

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool _hidden = true;

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: color),
      );

  @override
  Widget build(BuildContext context) {
    final ltr = widget.isEmail || widget.isPassword;
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      obscureText: widget.isPassword && _hidden,
      keyboardType: widget.keyboardType ??
          (widget.isEmail && !widget.isPassword
              ? TextInputType.emailAddress
              : null),
      textDirection: ltr ? TextDirection.ltr : null,
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: const TextStyle(color: AppColors.textSecondary),
        prefixIcon: Icon(widget.icon, color: AppColors.textSecondary),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () => setState(() => _hidden = !_hidden),
                icon: Icon(
                  _hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  color: AppColors.textSecondary,
                ),
              )
            : null,
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
        border: _border(AppColors.goldLight),
        enabledBorder: _border(AppColors.goldLight),
        focusedBorder: _border(AppColors.gold),
        errorBorder: _border(AppColors.error),
        focusedErrorBorder: _border(AppColors.error),
      ),
    );
  }
}
