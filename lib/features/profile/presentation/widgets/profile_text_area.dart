import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ProfileTextArea extends StatelessWidget {
  const ProfileTextArea({
    super.key,
    required this.label,
    required this.controller,
    required this.hintText,
    this.validator,
  });

  final String label;
  final TextEditingController controller;
  final String hintText;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            height: 1.43,
            fontWeight: FontWeight.w500,
            color: AppColors.labelColor,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 122.67,
          child: TextFormField(
            controller: controller,
            validator: validator,
            maxLines: 5,
            minLines: 5,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: const TextStyle(
                fontSize: 16,
                height: 1.5,
                fontWeight: FontWeight.w400,
                color: Color(0x800A0A0A),
              ),
              filled: true,
              fillColor: const Color(0xFFEFF6FF),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: Color(0xFFDBEAFE),
                  width: 1.33,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: AppColors.actionBlue,
                  width: 1.33,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: Colors.redAccent,
                  width: 1.33,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: Colors.redAccent,
                  width: 1.33,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
