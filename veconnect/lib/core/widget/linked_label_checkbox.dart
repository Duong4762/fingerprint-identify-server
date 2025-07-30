
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class LinkedText {
  final TextStyle textStyle;
  final String text;

  LinkedText(this.textStyle, this.text);
}

class LinkedLabelCheckbox extends StatelessWidget {
  final List<LinkedText> linkedTexts;
  final EdgeInsets padding;
  final bool value;
  final ValueChanged<bool> onChanged;
  final void Function(LinkedText linkedText) onTapText;
  const LinkedLabelCheckbox(this.linkedTexts, this.padding, this.value,
      this.onChanged, this.onTapText,
      {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        children: [
          Checkbox(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0)),
            value: value,
            onChanged: (bool? newValue) {
              onChanged(newValue!);
            },
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                text: "",
                children: [
                  ...linkedTexts.map((item) => TextSpan(
                    text: item.text,
                    style: item.textStyle,
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        debugPrint('Label has been tapped.');
                        onTapText(item);
                      },
                  ))
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}