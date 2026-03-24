import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../data/models/rental.dart';
import '../../data/repositories/rental_repository.dart';

final exploreSearchControllerProvider =
    StateNotifierProvider<ExploreSearchController, ExploreSearchState>((ref) {
      return ExploreSearchController();
    });

final filteredRentalsProvider = Provider<List<Rental>>((ref) {
  final rentals = ref.watch(rentalRepositoryProvider).getAllRentals();
  final filters = ref.watch(exploreSearchControllerProvider);

  final scoredRentals =
      rentals
          .where((rental) {
            return filters.selectedCategory == null ||
                rental.category == filters.selectedCategory;
          })
          .map((rental) {
            return _ScoredRental(
              rental: rental,
              score: _matchScore(rental: rental, query: filters.query),
            );
          })
          .where((entry) => filters.query.isEmpty || entry.score > 0)
          .toList()
        ..sort((a, b) {
          final scoreComparison = b.score.compareTo(a.score);
          if (scoreComparison != 0) {
            return scoreComparison;
          }
          return b.rental.rating.compareTo(a.rental.rating);
        });

  return scoredRentals.map((entry) => entry.rental).toList();
});

class ExploreSearchState {
  const ExploreSearchState({this.query = '', this.selectedCategory});

  final String query;
  final RentalCategory? selectedCategory;

  bool get hasActiveFilters =>
      query.trim().isNotEmpty || selectedCategory != null;

  ExploreSearchState copyWith({
    String? query,
    RentalCategory? selectedCategory,
    bool clearCategory = false,
  }) {
    return ExploreSearchState(
      query: query ?? this.query,
      selectedCategory: clearCategory
          ? null
          : selectedCategory ?? this.selectedCategory,
    );
  }
}

class ExploreSearchController extends StateNotifier<ExploreSearchState> {
  ExploreSearchController() : super(const ExploreSearchState());

  void updateQuery(String value) {
    state = state.copyWith(query: value.trimLeft());
  }

  void selectCategory(RentalCategory? category) {
    state = state.copyWith(
      selectedCategory: category,
      clearCategory: category == null,
    );
  }

  void clear() {
    state = const ExploreSearchState();
  }
}

class _ScoredRental {
  const _ScoredRental({required this.rental, required this.score});

  final Rental rental;
  final int score;
}

int _matchScore({required Rental rental, required String query}) {
  final normalizedQuery = query.trim().toLowerCase();
  if (normalizedQuery.isEmpty) {
    return 1;
  }

  var score = 0;
  final title = rental.title.toLowerCase();
  final location = rental.location.toLowerCase();
  final category = rental.category.label.toLowerCase();
  final features = rental.features.join(' ').toLowerCase();
  final description = rental.description.toLowerCase();

  if (title.contains(normalizedQuery)) {
    score += 6;
  }
  if (location.contains(normalizedQuery)) {
    score += 5;
  }
  if (category.contains(normalizedQuery)) {
    score += 4;
  }
  if (features.contains(normalizedQuery)) {
    score += 3;
  }
  if (description.contains(normalizedQuery)) {
    score += 2;
  }

  final queryTerms = normalizedQuery
      .split(RegExp(r'\s+'))
      .where((term) => term.isNotEmpty)
      .toList();

  for (final term in queryTerms) {
    if (title.contains(term)) {
      score += 3;
    }
    if (location.contains(term)) {
      score += 2;
    }
    if (features.contains(term) || description.contains(term)) {
      score += 1;
    }
  }

  return score;
}
