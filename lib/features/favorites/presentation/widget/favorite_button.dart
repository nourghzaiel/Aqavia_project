import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/core/widget/circle_icon_button.dart';
import 'package:hawalayk/features/favorites/presentation/manager/favorites_cubit.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.placeId});

  final String placeId;

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.select(
      (FavoritesCubit c) => c.state.ids.contains(placeId),
    );
    return CircleIconButton(
      icon: isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
      iconColor: isFavorite ? Colors.red : Colors.black54,
      onTap: () => context.read<FavoritesCubit>().toggle(placeId),
    );
  }
}
