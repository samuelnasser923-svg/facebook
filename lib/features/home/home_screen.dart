import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'widgets/composer_tile.dart';
import 'widgets/home_header.dart';
import 'widgets/home_tabs.dart';
import 'widgets/post_card.dart';
import 'widgets/stories_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const HomeHeader(),
            const HomeTabBar(),
            const Divider(),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  const ComposerTile(),
                  const Divider(),
                  const StoriesSection(),
                  const Divider(),
                  const PostCard(time: '8h ·'),
                  const Divider(),
                  const PostHeader(time: '8h ·'),
                  SizedBox(height: 24 + bottomInset),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
