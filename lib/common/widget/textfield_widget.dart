import 'package:flutter/material.dart';
import 'package:fruiteforest/common/theme/colors/colors.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.keyboardType,
    this.maxLines = 1,
    this.validator,
    this.enabled = true,
    this.isPassword = false,
  });

  final String hintText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final int maxLines;
  final String? Function(String?)? validator;
  final bool enabled;
  final bool isPassword;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width - 50;
    const lineHeight = 60.0;
    final totalHeight = lineHeight * widget.maxLines;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        /// Shadow
        Positioned(
          top: -3,
          left: 3,
          child: Container(
            width: width,
            height: totalHeight,
            decoration: BoxDecoration(
              color: AppColors.black,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),

        /// Front container
        Container(
          width: width,
          height: totalHeight,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.backgroundColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.black, width: 2),
          ),
          child: TextFormField(
            controller: widget.controller,
            enabled: widget.enabled,
            obscureText: _obscureText,
            keyboardType: widget.keyboardType ?? TextInputType.multiline,
            minLines: widget.maxLines,
            maxLines: widget.maxLines,
            textAlignVertical: TextAlignVertical.center,
            validator: widget.validator,
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(color: AppColors.black),
            decoration: InputDecoration(
              isCollapsed: false,
              border: InputBorder.none,
              hintText: widget.hintText,
              hintStyle: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(color: AppColors.gray),
              errorStyle: const TextStyle(height: 0.8),
              suffixIcon: widget.isPassword
                  ? IconButton(
                      icon: Icon(
                        _obscureText ? Icons.visibility_off : Icons.visibility,
                        color: AppColors.gray,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}
