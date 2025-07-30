import 'package:flutter/material.dart';
import 'package:veconnect/core/utils/extensions/extensions.dart';
import 'package:veconnect/core/utils/theme_utils.dart';
import 'package:veconnect/gen/app_size.dart';

class MultiButtonSwitch extends StatefulWidget {
  final List<String> labels;
  final int initialIndex;
  final Function(int selectedIndex)? onChanged;
  static const double itemWidth = AppSize.size88;

  const MultiButtonSwitch({
    Key? key,
    required this.labels,
    this.initialIndex = 0,
    this.onChanged,
  }) : super(key: key);

  @override
  State<MultiButtonSwitch> createState() => _MultiButtonSwitchState();
}

class _MultiButtonSwitchState extends State<MultiButtonSwitch> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex;
  }

  void _onTap(int index) {
    setState(() {
      selectedIndex = index;
    });
    widget.onChanged?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSize.size30,
      // padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(AppSize.size15),
      ),
      child: Row(
        children: List.generate(widget.labels.length, (index) {
          final isSelected = selectedIndex == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => _onTap(index),
              child: Container(
                width: MultiButtonSwitch.itemWidth,
                // duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: AppSize.size4),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppSize.size15),
                ),
                alignment: Alignment.center,
                child: Text(
                  widget.labels[index],
                  style: context.getTextTheme().bodyLarge?.copyWith(
                    fontSize: AppSize.size14,
                    color: isSelected ? Palette.primaryColor : Color(0xFFB8B8B8)
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}