import 'package:flutter/material.dart';

enum WTextFormFieldType { text, email, phoneNumber, password }

class WTextFormField extends StatefulWidget {
  final String title;
  final TextEditingController? controller;
  final dynamic prefixIcon;
  final dynamic suffixIcon;
  final Color? selectedColor;
  final Color? errorColor;
  final Color? textColor;
  final String? hint;
  final TextInputType textInputType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final FocusNode? focusNode;
  final String? error;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  const WTextFormField({
    super.key,
    this.title = '',
    this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.hint,
    this.textInputType = TextInputType.text,
    this.textInputAction,
    this.obscureText = false,
    this.onTap,
    this.onChanged,
    this.onSubmitted,
    this.focusNode,
    this.error,
    this.selectedColor = Colors.green,
    this.errorColor = Colors.red,
    this.textColor = Colors.black,
  });

  factory WTextFormField.fromType({
    Key? key,
    required title,
    required WTextFormFieldType type,
    TextEditingController? controller,
    TextInputAction? textInputAction,
    dynamic prefixIcon,
    String? hint,
    VoidCallback? onTap,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    FocusNode? focusNode,
    String? error,
    Color selectedColor = Colors.green,
    Color errorColor = Colors.red,
    Color textColor = Colors.black,
    dynamic suffixIcon,
  }) {
    return WTextFormField(
      title: title,
      key: key,
      controller: controller,
      hint: hint,
      textInputType: _getInputType(type),
      textInputAction: textInputAction,
      obscureText: type == WTextFormFieldType.password ? true : false,
      onTap: onTap,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      focusNode: focusNode,
      error: error,
      selectedColor: selectedColor,
      errorColor: errorColor,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      textColor: textColor,
    );
  }

  static TextInputType _getInputType(WTextFormFieldType type) {
    switch (type) {
      case WTextFormFieldType.email:
        return TextInputType.emailAddress;
      case WTextFormFieldType.phoneNumber:
        return  TextInputType.phone;
      case WTextFormFieldType.password:
        return TextInputType.text;
      default:
        return TextInputType.text;
    }
  }

  @override
  State<WTextFormField> createState() => _WTextFormFieldState();
}

class _WTextFormFieldState extends State<WTextFormField> {
  bool? _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  void onTapShowHidePass() {
    if (_obscureText == null) return;
    setState(() {
      _obscureText = !_obscureText!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title ,
        ),
        const SizedBox(height: 6),
        TextField(
          textAlign: TextAlign.left,
          controller: widget.controller,
          autocorrect: false,
          enableSuggestions: false,
          obscureText: _obscureText ?? false,
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmitted,
          textInputAction: widget.textInputAction,
          onTap: widget.onTap,
          focusNode: widget.focusNode,
          decoration: InputDecoration(
            isDense: false,
            hintText: widget.hint,
            contentPadding: const EdgeInsets.all(16),
            filled: true,
            fillColor: Colors.transparent,
            enabledBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(30)),
              borderSide: BorderSide(
                  width: 0.8, color: Colors.grey),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(30)),
              borderSide: BorderSide(
                  width: 0.8, color: Colors.green),
            ),
            errorBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(30)),
              borderSide:
                  BorderSide(width: 0.8, color: Colors.red),
            ),
            focusedErrorBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(30)),
              borderSide:
                  BorderSide(width: 0.8, color: Colors.red),
            ),
            errorMaxLines: 2,
            errorText: widget.error,
            prefixIcon: widget.prefixIcon != null
                ? Padding(
                    padding: const EdgeInsets.all(12),
                    child: widget.prefixIcon,
                  )
                : null,
            suffixIcon: widget.obscureText
                ? IconButton(
                    padding: const EdgeInsets.all(8),
                    onPressed: onTapShowHidePass,
                    icon: _obscureText == true
                        ? const Icon(
                            Icons.visibility_rounded,
                            color: Colors.grey,
                          )
                        : const Icon(
                            Icons.visibility_off_rounded,
                            color: Colors.grey,
                          ))
                : widget.suffixIcon,
          ),
        ),
      ],
    );
  }
}
