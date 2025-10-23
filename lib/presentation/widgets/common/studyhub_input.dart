import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// StudyHubInput - Reusable input field with validation
/// 
/// Features:
/// - 56px height (comfortable for mobile)
/// - Floating label
/// - Focus state with primary blue border
/// - Error state with red border and message
/// - Optional prefix/suffix icons
/// - Password visibility toggle
/// - Multiline support (textarea)
class StudyHubInput extends StatefulWidget {
  final String label;
  final String? hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextInputType keyboardType;
  final int maxLines;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool enabled;

  const StudyHubInput({
    super.key,
    required this.label,
    this.hint,
    required this.controller,
    this.validator,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.prefixIcon,
    this.suffixIcon,
    this.enabled = true,
  });

  @override
  State<StudyHubInput> createState() => _StudyHubInputState();
}

class _StudyHubInputState extends State<StudyHubInput> {
  final FocusNode _focusNode = FocusNode();
  String? _errorText;
  bool _obscureText = true;
  bool _showPasswordToggle = false;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
    _showPasswordToggle = widget.obscureText;
    
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        _validateField();
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _validateField() {
    if (widget.validator != null) {
      setState(() {
        _errorText = widget.validator!(widget.controller.text);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasError = _errorText != null && _errorText!.isNotEmpty;

    // Determine border color
    Color borderColor;
    if (hasError) {
      borderColor = AppColors.error;
    } else if (_focusNode.hasFocus) {
      borderColor = AppColors.primaryBlue;
    } else {
      borderColor = isDark ? AppColors.gray600 : AppColors.gray300;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Input field
        TextFormField(
          controller: widget.controller,
          focusNode: _focusNode,
          obscureText: _obscureText,
          keyboardType: widget.keyboardType,
          maxLines: widget.obscureText ? 1 : widget.maxLines,
          enabled: widget.enabled,
          style: TextStyle(
            fontSize: 16,
            color: isDark ? Colors.white : AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            labelText: widget.label,
            hintText: widget.hint,
            labelStyle: TextStyle(
              color: _focusNode.hasFocus
                  ? AppColors.primaryBlue
                  : (isDark ? AppColors.gray400 : AppColors.textSecondary),
              fontSize: 14,
            ),
            hintStyle: TextStyle(
              color: isDark ? AppColors.gray500 : AppColors.textLight,
              fontSize: 14,
            ),
            prefixIcon: widget.prefixIcon != null
                ? Icon(
                    widget.prefixIcon,
                    color: _focusNode.hasFocus
                        ? AppColors.primaryBlue
                        : (isDark ? AppColors.gray400 : AppColors.gray500),
                  )
                : null,
            suffixIcon: _showPasswordToggle
                ? IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                      color: isDark ? AppColors.gray400 : AppColors.gray500,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                  )
                : widget.suffixIcon,
            filled: true,
            fillColor: isDark ? AppColors.gray800 : AppColors.gray50,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: borderColor, width: 1.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: borderColor, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: borderColor, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.error, width: 1.5),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.error, width: 1.5),
            ),
          ),
        ),
        
        // Error message
        if (hasError) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(
                Icons.error_outline,
                size: 16,
                color: AppColors.error,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  _errorText!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.error,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
