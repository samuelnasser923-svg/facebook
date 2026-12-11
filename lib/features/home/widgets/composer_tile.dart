import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';

class ComposerTile extends StatelessWidget {
  const ComposerTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 5, 12, 5),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 17,
            backgroundImage: AssetImage(AppAssets.avatarUser),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'What’s in Your Mind?',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Image.asset(
            AppAssets.iconPhoto,
            width: 28,
            height: 28,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
