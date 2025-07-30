import 'package:flutter/material.dart';
import 'package:veconnect/core/utils/extensions/extensions.dart';
import 'package:veconnect/feature/health/presentation/common_tile.dart';
import 'package:veconnect/gen/app_size.dart';
import 'package:veconnect/generated/assets.gen.dart';
class HealthTile extends StatefulWidget {
  const HealthTile({super.key, required this.items});

  final List<CommonTile> items;
  @override
  State<HealthTile> createState() => _HealthTileState();
}

class _HealthTileState extends State<HealthTile> {
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        dividerColor: Colors.transparent,
      ),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        title: Row(
          children: [
            SizedBox(child: Assets.svg.icLocation.svg(),),
            Column(
              children: [
                Text("Xe có 2 cảnh báo ắc quy"),
                const SizedBox(height: AppSize.size4,),
                Text("12/07/2024 - 18/07/2024")
              ],
            )
          ],
        ),
        iconColor: Colors.black,
        collapsedIconColor: Colors.black,
        children: widget.items.map((item) {
          return ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            onTap: () {}, // Thêm logic nếu cần
          );
        }).toList(),
      ),
    );
  }
}
