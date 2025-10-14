import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class MainButton extends StatefulWidget {
  final String? buttonText;
  final VoidCallback? onPressed;
  final bool isLoading; // New property

  const MainButton({
    super.key,
    required this.buttonText,
    required this.onPressed,
    this.isLoading = false, // default false
  });

  @override
  State<MainButton> createState() => _MainButtonState();
}

class _MainButtonState extends State<MainButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width - 60,
      height: 50, // optional: fixed height
      child: ElevatedButton(
        onPressed: widget.isLoading ? null : widget.onPressed,
        style: ButtonStyle(
          backgroundColor: MaterialStatePropertyAll<Color>(AppColors.primary!),
          foregroundColor: const MaterialStatePropertyAll<Color>(Colors.white),
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        child: widget.isLoading
            ? const SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            color: Colors.white,
            strokeWidth: 2,
          ),
        )
            : Text(
          widget.buttonText ?? "",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
