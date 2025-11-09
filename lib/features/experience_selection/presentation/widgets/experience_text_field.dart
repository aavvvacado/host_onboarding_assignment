import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';

class ExperienceTextField extends StatefulWidget {
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final int maxLength;

  const ExperienceTextField({
    super.key,
    this.initialValue,
    this.onChanged,
    this.maxLength = 250,
  });

  @override
  State<ExperienceTextField> createState() => _ExperienceTextFieldState();
}

class _ExperienceTextFieldState extends State<ExperienceTextField> {
  late TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          constraints: const BoxConstraints(
            minHeight: 140, // Increased minimum height
          ),
          decoration: BoxDecoration(
            color:
                AppColors.base2, // Dark gray background (Surface/white2 base)
            borderRadius: BorderRadius.circular(8), // Radius: 8px
            border: _isFocused
                ? Border.all(
                    color: AppColors.primaryAccent, // #9196FF
                    width: 1, // 1px solid
                  )
                : null,
            // Background blur: 12 (using BackdropFilter)
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Stack(
              children: [
                // Background blur effect
                // BackdropFilter(
                //   filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                //   child: Container(color: Colors.transparent),
                // ),
                // // White overlay with 5% opacity (#FFFFFF, 5%)
                // Container(color: Colors.white.withValues(alpha: 0.05)),
                // Text field
                TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  onChanged: widget.onChanged,
                  maxLength: widget.maxLength,
                  maxLines: null, // Allow dynamic height
                  minLines: 4, // Increased from 3 to 4
                  textAlign: TextAlign.left,
                  style: AppTextStyles.textField,
                  decoration: InputDecoration(
                    hintText: '/ Describe your perfect hotspot',
                    hintStyle: AppTextStyles.textFieldHint,
                    counterText: '', // Hide character counter
                    filled: false, // No fill, using container background
                    border: InputBorder.none, // No border
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none, // Border handled by Container
                    disabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.only(
                      top: 20, // Increased top padding
                      right: 25, // Right padding: 25px
                      bottom: 20, // Increased bottom padding
                      left: 20, // Left padding: 20px
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
