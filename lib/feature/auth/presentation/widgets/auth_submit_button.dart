import 'package:flutter/material.dart';
import 'package:flutter_architecture/core/common_widgets/app_primary_button.dart';

class AuthSubmitButton extends StatelessWidget {
  final String title;
  final bool isLoading;
  final VoidCallback onPressed;

  const AuthSubmitButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return MainButton(
      buttonText: title,
      isLoading: isLoading,
      onPressed: onPressed,
    );
  }
}
