import 'package:flutter/material.dart';
import 'package:veconnect/generated/assets.gen.dart';
import 'package:veconnect/gen/app_size.dart';
class CommonTile extends StatefulWidget {
  const CommonTile({super.key});

  @override
  State<CommonTile> createState() => _HealthTileState();
}

class _HealthTileState extends State<CommonTile> {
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
            SizedBox(
              child: Assets.svg.icLocation.svg(),
            ),
            Column(
              children: [
                Text("Điện áp ắc quy"),
                const SizedBox(height: AppSize.size4,),
                Text("Thời điểm:")
              ],
            ),
          ],
        ),
        iconColor: Colors.black,
        collapsedIconColor: Colors.black,
        children: [
          Container(),
        ],
      ),
    );
  }
}
