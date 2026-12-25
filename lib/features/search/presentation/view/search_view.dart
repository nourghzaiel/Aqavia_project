import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/core/widget/error_view.dart';
import 'package:hawalayk/core/widget/loading_view.dart';
import 'package:hawalayk/features/search/presentation/manager/search_cubit.dart';
import 'package:hawalayk/features/search/presentation/manager/search_state.dart';
import 'package:hawalayk/features/search/presentation/widget/empty_results_view.dart';
import 'package:hawalayk/features/search/presentation/widget/search_field.dart';
import 'package:hawalayk/features/search/presentation/widget/search_result_tile.dart';

class SearchView extends StatelessWidget {
  const SearchView({
    super.key,
    this.onPlaceSelected,
    this.showResults = true,
  });

  final ValueChanged<Place>? onPlaceSelected;
  final bool showResults;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SearchField(),
        if (showResults) ...[
          AppSpacing.gapSm,
          const SearchResultsPanel(),
        ],
      ],
    );
  }
}

class SearchResultsPanel extends StatelessWidget {
  const SearchResultsPanel({
    super.key,
    this.onPlaceSelected,
  });

  final ValueChanged<Place>? onPlaceSelected;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        if (state.query.isEmpty) return const SizedBox.shrink();

        return Container(
          clipBehavior: Clip.antiAlias,
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.37,
          ),
          decoration: AppDecorations.floating().copyWith(
            borderRadius: AppRadius.mdAll,
          ),
          child: _buildBody(context, state),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, SearchState state) {
    if (state.status == ViewStatus.loading && state.results.isEmpty) {
      return const SizedBox(height: 80, child: LoadingView());
    }

    if (state.status == ViewStatus.failure) {
      return SizedBox(
        height: 220,
        child: ErrorView(
          message: state.errorMessage ?? 'حدث خطأ أثناء البحث',
          onRetry: () =>
              context.read<SearchCubit>().onQueryChanged(state.query),
        ),
      );
    }

    if (state.hasNoResults) {
      return EmptyResultsView(query: state.query);
    }

    if (state.results.isEmpty) return const SizedBox.shrink();

    return ListView.separated(
      shrinkWrap: true,
      padding: const EdgeInsets.all(AppSpacing.sm),
      itemCount: state.results.length,
      separatorBuilder: (_, __) => AppSpacing.gapSm,
      itemBuilder: (context, index) {
        final place = state.results[index];

        return SearchResultTile(
          place: place,
          onTap: () {
            FocusScope.of(context).unfocus();
            onPlaceSelected?.call(place);
            context.read<SearchCubit>().onQueryChanged('');
          },
        );
      },
    );
  }
}