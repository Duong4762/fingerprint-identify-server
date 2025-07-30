import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veconnect/gen/app_size.dart';
import 'package:veconnect/generated/assets.gen.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final itemsFeature = [
      {'icon': Assets.svg.icPersonal.path, 'text': 'Quản lý giấy tờ cá nhân'},
      {'icon': Assets.svg.icLocation.path, 'text': 'Quản lý khu vực chỉ định cá nhân'},
      {'icon': Assets.svg.icLocation.path, 'text': 'Quản lý thiết bị'},
      {'icon': Assets.svg.icLocation.path, 'text': 'Quản lý ô tô cá nhân'},
      {'icon': Assets.svg.icLocation.path, 'text': 'Quản lý tài khoản'},
      {'icon': Assets.svg.icLocation.path, 'text': 'Cấu hình cảnh báo'},
      {'icon': Assets.svg.icWifi.path, 'text': 'Cấu hình WiFi'},
      {'icon': Assets.svg.icLocation.path, 'text': 'Tra cứu phạt nguội'},
      {'icon': Assets.svg.icLocation.path, 'text': 'Thông tin gói cước, nạp tiền'},
      {'icon': Assets.svg.icLocation.path, 'text': 'Thiết bị đăng nhập'},
      {'icon': Assets.svg.icLocation.path, 'text': 'Lan tỏa VCar'},
    ];

    final itemsInfo = [
      {'icon': Assets.svg.icQa.path, 'text': 'Câu hỏi thường gặp'},
      {'icon': Assets.svg.icLocation.path, 'text': 'Ngôn ngữ (Tiếng Việt)'},
      {'icon': Assets.svg.icInfo.path, 'text': 'Về chúng tôi'},
      {'icon': Assets.svg.icLocation.path, 'text': 'Thoát'},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          children: [
            Center(
              child: SizedBox(
                height: AppSize.size100,
                width: AppSize.size300,
                child: Assets.png.veconnectLogo.image(),
              ),
            ),
            const SizedBox(height: AppSize.size14),
            _buildSectionTitle('Tính năng'),
            ...itemsFeature.map((item) => _buildMenuItem(item)),
            const SizedBox(height: AppSize.size12),
            _buildSectionTitle('Thông tin khác'),
            ...itemsInfo.map((item) => _buildMenuItem(item)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.all(AppSize.size8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: AppSize.size16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          Container(
            height: AppSize.size4,
            width: AppSize.size50,
            color: Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(Map<String, String> item) {
    return Container(
      color: Colors.grey[100],
      child: ListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        leading: Padding(
          padding: const EdgeInsets.only(left: AppSize.size8),
          child: SvgPicture.asset(
            item['icon']!,
            width: AppSize.size2,
            height: AppSize.size24,
          ),
        ),
        title: Text(
          item['text']!,
          style: const TextStyle(fontSize: AppSize.size14),
        ),
        onTap: () {},
      ),
    );
  }
}
