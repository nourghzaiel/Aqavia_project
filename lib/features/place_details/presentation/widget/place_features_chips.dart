import 'package:flutter/material.dart';

import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/widget/info_chip.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// شيبس الخصائص (عائلات، بدون أركيلة، دراسة...). بتظهر الخصائص المتوفرة بس.
class PlaceFeaturesChips extends StatelessWidget {
  const PlaceFeaturesChips({super.key, required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    final chips = <Widget>[
      if (place.familyFriendly)
        const InfoChip(label: 'مناسب للعائلات', icon: AppIcons.family),
      if (place.noHookah)
        const InfoChip(label: 'بدون أركيلة', icon: AppIcons.noHookah),
      if (place.studyFriendly)
        const InfoChip(label: 'مناسب للدراسة', icon: AppIcons.study),
    ];

    if (chips.isEmpty) return const SizedBox.shrink();
    return Wrap(spacing: 8, runSpacing: 8, children: chips);
  }
}
