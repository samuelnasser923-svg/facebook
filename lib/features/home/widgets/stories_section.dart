import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';

class StoriesSection extends StatelessWidget {
  const StoriesSection({super.key});

  static const List<String> _storyAssets = <String>[
    AppAssets.storyCreate,
    AppAssets.storyMessi,
    AppAssets.storyYamal,
    AppAssets.storyStats,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 232,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(6, 36, 6, 10),
        itemCount: _storyAssets.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          return SizedBox(
            width: 116,
            height: 192,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                _storyAssets[index],
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}
