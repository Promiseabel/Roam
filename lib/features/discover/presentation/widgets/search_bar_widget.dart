import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:roam/features/discover/data/models/place_prediction.dart';
import 'package:roam/features/discover/logic/discover_bloc.dart';
import 'package:roam/features/discover/logic/discover_event.dart';
import 'package:roam/features/discover/logic/discover_state.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// Frosted-glass search bar with autocomplete dropdown for the Discover screen.
class SearchBarWidget extends StatefulWidget {
  const SearchBarWidget({super.key});

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DiscoverBloc, DiscoverState>(
      buildWhen: (prev, curr) =>
          prev.autocompleteResults != curr.autocompleteResults,
      builder: (context, state) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildSearchField(),
            if (state.autocompleteResults.isNotEmpty) _buildDropdown(state),
          ],
        );
      },
    ).animate().fadeIn(duration: 200.ms).slideY(begin: -0.1);
  }

  Widget _buildSearchField() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: ColorTokens.inkSurface.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Semantics(
            label: 'Search for venues or events',
            child: TextField(
              key: const ValueKey('search_bar'),
              controller: _controller,
              focusNode: _focusNode,
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: ColorTokens.cloudWhite,
              ),
              decoration: InputDecoration(
                hintText: 'Find a venue or event...',
                hintStyle: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: ColorTokens.silver.withValues(alpha: 0.7),
                ),
                prefixIcon: const Icon(
                  LucideIcons.search,
                  size: 20,
                  color: ColorTokens.silver,
                ),
                suffixIcon: _controller.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          LucideIcons.x,
                          size: 18,
                          color: ColorTokens.silver,
                        ),
                        onPressed: _clearSearch,
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onChanged: (query) {
                setState(() {}); // Rebuild for clear button visibility.
                context
                    .read<DiscoverBloc>()
                    .add(DiscoverEvent.searchQueryChanged(query));
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(DiscoverState state) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          margin: const EdgeInsets.only(top: 8),
          constraints: const BoxConstraints(maxHeight: 240),
          decoration: BoxDecoration(
            color: ColorTokens.inkSurface.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(16),
          ),
          child: ListView.separated(
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: state.autocompleteResults.length,
            separatorBuilder: (_, __) => Divider(
              height: 1,
              color: ColorTokens.ink3.withValues(alpha: 0.5),
              indent: 16,
              endIndent: 16,
            ),
            itemBuilder: (context, index) {
              final prediction = state.autocompleteResults[index];
              return _buildPredictionTile(prediction);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPredictionTile(PlacePrediction prediction) {
    return Semantics(
      button: true,
      label: 'Select venue: ${prediction.mainText ?? prediction.description}',
      child: InkWell(
        onTap: () {
          context
              .read<DiscoverBloc>()
              .add(DiscoverEvent.venueSelected(prediction.placeId));
          _clearSearch();
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                const Icon(
                  LucideIcons.mapPin,
                  size: 18,
                  color: ColorTokens.tangerine,
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        prediction.mainText ?? prediction.description,
                        style: const TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: ColorTokens.cloudWhite,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (prediction.secondaryText != null) ...[
                        const Gap(2),
                        Text(
                          prediction.secondaryText!,
                          style: const TextStyle(
                            fontFamily: 'DMSans',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: ColorTokens.silver,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _clearSearch() {
    _controller.clear();
    _focusNode.unfocus();
    setState(() {});
    context
        .read<DiscoverBloc>()
        .add(const DiscoverEvent.searchQueryChanged(''));
  }
}
