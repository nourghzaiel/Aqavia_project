import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/features/search/presentation/manager/search_cubit.dart';
import 'package:hawalayk/features/search/presentation/manager/search_state.dart';

class SearchResultsPanel extends StatelessWidget {
  const SearchResultsPanel({super.key, required this.onPlaceSelected});

  final ValueChanged<Place> onPlaceSelected;

  @override
  Widget build(BuildContext context) => BlocBuilder<SearchCubit, SearchState>(
    builder: (context, state) {
      if (state.query.isEmpty) return const SizedBox.shrink();
      if (state.results.isEmpty) {
        return const Card(
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Text('لا توجد نتائج'),
          ),
        );
      }
      return Card(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: state.results
              .map(
                (place) => ListTile(
                  title: Text(place.name),
                  onTap: () => onPlaceSelected(place),
                ),
              )
              .toList(),
        ),
      );
    },
  );
}
