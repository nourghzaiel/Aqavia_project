import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/features/map/presentation/manager/location_cubit.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_cubit.dart';

class RouteStartButton extends StatelessWidget {
  const RouteStartButton({super.key, required this.place});
  final Place place;

  @override
  Widget build(BuildContext context) => FilledButton.icon(
    onPressed: () => context.read<RouteCubit>().showRouteTo(
      destination: place,
      origin: context.read<LocationCubit>().state.userLocation,
    ),
    icon: const Icon(Icons.directions),
    label: const Text('ابدأ المسار'),
  );
}
