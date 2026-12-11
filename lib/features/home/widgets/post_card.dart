import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.time});

  final String time;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PostHeader(time: time),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 80),
          child: Image.asset(
            AppAssets.postRoute,
            width: double.infinity,
            fit: BoxFit.fitWidth,
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(12, 0, 12, 6),
          child: Row(
            children: [
              _PostAction(icon: Icons.favorite_border),
              _PostAction(icon: Icons.sms_outlined),
              _PostAction(icon: Icons.send_outlined),
              Spacer(),
              _PostAction(icon: Icons.bookmark_border),
            ],
          ),
        ),
      ],
    );
  }
}

class PostHeader extends StatelessWidget {
  const PostHeader({super.key, required this.time});

  final String time;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(
            radius: 22,
            backgroundImage: AssetImage(AppAssets.avatarRoute),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 1),
                  child: Text(
                    'Route',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      height: 1.25,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      time,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.public,
                      size: 12,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 4, right: 4),
            child: Icon(
              Icons.more_horiz,
              color: AppColors.textPrimary,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}

class _PostAction extends StatelessWidget {
  const _PostAction({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      height: 40,
      child: Center(
        child: Icon(icon, size: 24, color: AppColors.textPrimary),
      ),
    );
  }
}
