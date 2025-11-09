import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';

class QuestionTextField extends StatefulWidget {
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final int maxLength;

  const QuestionTextField({
    super.key,
    this.initialValue,
    this.onChanged,
    this.maxLength = 600,
  });

  @override
  State<QuestionTextField> createState() => _QuestionTextFieldState();
}

class _QuestionTextFieldState extends State<QuestionTextField> {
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
            minHeight: 250, // Increased minimum height
          ),
          decoration: BoxDecoration(
            color: AppColors.base2, // Dark gray background
            borderRadius: BorderRadius.circular(8), // Radius: 8px
            border: _isFocused
                ? Border.all(
                    color: AppColors.primaryAccent, // #9196FF
                    width: 1, // 1px solid
                  )
                : null,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              onChanged: widget.onChanged,
              maxLength: widget.maxLength,
              maxLines: null, // Allow dynamic height
              minLines: 6, // Increased minimum lines
              textAlign: TextAlign.left,
              style: AppTextStyles.textField,
              decoration: InputDecoration(
                hintText: '/ Start typing here',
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
                  top: 20, // Top padding: 20px
                  right: 25, // Right padding: 25px
                  bottom: 20, // Bottom padding: 20px
                  left: 20, // Left padding: 20px
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
