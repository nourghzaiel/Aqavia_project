import 'package:flutter/material.dart';

import 'package:hawalayk/core/util/app_constants.dart';

class MapAttribution extends StatelessWidget {
  const MapAttribution({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
    color: Colors.white.withValues(alpha: 0.85),
    child: Text(
      AppConstants.osmAttribution,
      style: Theme.of(context).textTheme.labelSmall,
    ),
  );
}
