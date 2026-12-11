import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 20, 12, 20),
      child: Row(
        children: [
          Image.asset(
            AppAssets.facebookWordmark,
            height: 23,
            fit: BoxFit.contain,
          ),
          const Spacer(),
          _HeaderIcon(asset: AppAssets.iconPlus, size: 26),
          const SizedBox(width: 10),
          _HeaderIcon(asset: AppAssets.iconSearch, size: 25),
          const SizedBox(width: 10),
          _HeaderIcon(asset: AppAssets.iconMessenger, size: 25),
        ],
      ),
    );
  }
}

class _HeaderIcon extends StatelessWidget {
  const _HeaderIcon({required this.asset, required this.size});

  final String asset;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 30,
      height: 30,
      child: Center(
        child: Image.asset(
          asset,
          width: size,
          height: size,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
