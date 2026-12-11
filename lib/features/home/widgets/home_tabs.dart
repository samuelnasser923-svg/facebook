import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';

class HomeTabBar extends StatelessWidget {
  const HomeTabBar({super.key});

  static const List<IconData> _icons = <IconData>[
    Icons.home_rounded,
    Icons.smart_display_outlined,
    Icons.storefront_outlined,
    Icons.account_circle_outlined,
    Icons.notifications_none_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Row(
        children: [
          for (int index = 0; index < 6; index++)
            Expanded(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (index == 5)
                    const CircleAvatar(
                      radius: 14,
                      backgroundImage: AssetImage(AppAssets.avatarUser),
                    )
                  else
                    Icon(
                      _icons[index],
                      size: 26,
                      color: index == 0
                          ? AppColors.primary
                          : AppColors.inactiveIcon,
                    ),
                  if (index == 0)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        height: 3,
                        color: AppColors.primary,
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
