import 'package:flutter/material.dart';
import 'package:veconnect/core/utils/extensions/extensions.dart';
import 'package:veconnect/core/utils/theme_utils.dart';
import 'package:veconnect/gen/app_size.dart';
import 'package:veconnect/generated/assets.gen.dart';

enum WTextFormFieldType { text, email, phoneNumber, password }

class WTextFormField extends StatefulWidget {
  final TextEditingController? controller;
  final SvgGenImage? prefixIcon;
  final Color? selectedColor;
  final Color? errorColor;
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
    this.controller,
    this.prefixIcon,
    this.hint,
    this.textInputType = TextInputType.text,
    this.textInputAction,
    this.obscureText = false,
    this.onTap,
    this.onChanged,
    this.onSubmitted,
    this.focusNode,
    this.error,
    this.selectedColor = Palette.primaryColor,
    this.errorColor = Palette.statusColorError,
  });

  factory WTextFormField.fromType({
    Key? key,
    required WTextFormFieldType type,
    TextEditingController? controller,
    TextInputAction? textInputAction,
    SvgGenImage? prefixIcon,
    String? hint,
    VoidCallback? onTap,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    FocusNode? focusNode,
    String? error,
    Color selectedColor = Palette.primaryColor,
    Color errorColor = Palette.statusColorError,
  }) {
    return WTextFormField(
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
      prefixIcon: type == WTextFormFieldType.phoneNumber
          ? Assets.svg.icLocation
          : null, // Chỉ phoneNumber có prefixIcon
    );
  }

  static TextInputType _getInputType(WTextFormFieldType type) {
    switch (type) {
      case WTextFormFieldType.email:
        return TextInputType.emailAddress;
      case WTextFormFieldType.phoneNumber:
        return const TextInputType.numberWithOptions(decimal: false);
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
          widget.hint ?? '',
          style: context.getTextTheme().bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
              fontFamily: Assets.font.montserratMedium),
        ),
        const SizedBox(height: AppSize.size6),
        TextField(
          style:
              context.getTextTheme().bodyMedium?.copyWith(color: Colors.black),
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
            hintStyle: context.getTextTheme().bodyMedium?.copyWith(
                color: Palette.textColorSecondary,
                fontFamily: Assets.font.montserratRegular),
            contentPadding: const EdgeInsets.all(AppSize.size16),
            filled: true,
            fillColor: Palette.textColorGrey,
            enabledBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(AppSize.size30)),
              borderSide: BorderSide(
                  width: AppSize.miniSize, color: Palette.borderSideGrey),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(AppSize.size30)),
              borderSide: BorderSide(
                  width: AppSize.miniSize, color: Palette.primaryColor),
            ),
            errorBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(AppSize.size30)),
              borderSide:
                  BorderSide(width: AppSize.miniSize, color: Colors.red),
            ),
            focusedErrorBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(AppSize.size30)),
              borderSide:
                  BorderSide(width: AppSize.miniSize, color: Colors.red),
            ),
            errorMaxLines: 1,
            errorText: widget.error,
            errorStyle:
                context.getTextTheme().bodySmall?.copyWith(color: Colors.red),
            prefixIcon: widget.textInputType ==
                    TextInputType.numberWithOptions(decimal: false)
                ? Padding(
                    padding: const EdgeInsets.all(AppSize.size12),
                    child: widget.prefixIcon?.svg(
                      height: 24,
                      width: 24,
                    ),
                  )
                : null,
            suffixIcon: widget.obscureText
                ? IconButton(
                    padding: const EdgeInsets.all(AppSize.size8),
                    onPressed: onTapShowHidePass,
                    icon: _obscureText == true
                        ? const Icon(
                            Icons.visibility_rounded,
                            color: Palette.greyColor,
                          )
                        : const Icon(
                            Icons.visibility_off_rounded,
                            color: Palette.greyColor,
                          ))
                : null,
          ),
        ),
      ],
    );
  }
}
