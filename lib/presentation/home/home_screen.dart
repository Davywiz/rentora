import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../data/repositories/rental_repository.dart';
import '../auth/auth_controller.dart';
import '../details/rental_details_screen.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/rental_card.dart';
import '../widgets/section_header.dart';
import 'search_controller.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  static const routePath = '/home';

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    ref
        .read(exploreSearchControllerProvider.notifier)
        .updateQuery(_searchController.text);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider).user;
    final rentals = ref.watch(rentalRepositoryProvider).getAllRentals();
    final searchState = ref.watch(exploreSearchControllerProvider);
    final featured = rentals.where((rental) => rental.isFeatured).toList();
    final filtered = ref.watch(filteredRentalsProvider);

    final greetingName = user?.fullName.split(' ').first ?? 'Guest';

    return Scaffold(
      bottomNavigationBar: const AppBottomNav(currentIndex: 0),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hello, $greetingName',
                                style: Theme.of(context).textTheme.titleLarge
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Find your next stay, venue, or ride.',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: const Color(0xFF66758F)),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF2B7AE5), Color(0xFF78B5FF)],
                            ),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.notifications_none_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search by location, category, or property',
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: searchState.query.isEmpty
                            ? null
                            : IconButton(
                                onPressed: () {
                                  _searchController.clear();
                                  ref
                                      .read(
                                        exploreSearchControllerProvider
                                            .notifier,
                                      )
                                      .clear();
                                },
                                icon: const Icon(Icons.close_rounded),
                              ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      height: 52,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: ChoiceChip(
                              label: const Text('All'),
                              selected: searchState.selectedCategory == null,
                              onSelected: (_) {
                                ref
                                    .read(
                                      exploreSearchControllerProvider.notifier,
                                    )
                                    .selectCategory(null);
                              },
                            ),
                          ),
                          for (final category in RentalCategory.values)
                            Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: ChoiceChip(
                                avatar: Icon(category.icon, size: 18),
                                label: Text(category.label),
                                selected:
                                    searchState.selectedCategory == category,
                                onSelected: (_) {
                                  ref
                                      .read(
                                        exploreSearchControllerProvider
                                            .notifier,
                                      )
                                      .selectCategory(category);
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (!searchState.hasActiveFilters) ...[
                      const SizedBox(height: 26),
                      Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF0E4AA5), Color(0xFF3E8BEE)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Featured this week',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(
                                          color: Colors.white.withValues(
                                            alpha: 0.84,
                                          ),
                                        ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    'Premium picks for work trips and quick escapes.',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: -0.6,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Icon(
                                Icons.travel_explore_rounded,
                                color: Colors.white,
                                size: 30,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 26),
                      const SectionHeader(
                        title: 'Featured rentals',
                        subtitle:
                            'Well-reviewed stays with standout presentation',
                      ),
                      const SizedBox(height: 16),
                    ] else ...[
                      const SizedBox(height: 20),
                      SectionHeader(
                        title: 'Search results',
                        subtitle: filtered.isEmpty
                            ? 'Nothing matched your search yet'
                            : '${filtered.length} listings matched your filters',
                        trailing: TextButton(
                          onPressed: () {
                            _searchController.clear();
                            ref
                                .read(exploreSearchControllerProvider.notifier)
                                .clear();
                          },
                          child: const Text('Reset'),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (!searchState.hasActiveFilters)
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 300,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    scrollDirection: Axis.horizontal,
                    itemCount: featured.length,
                    separatorBuilder: (_, index) => const SizedBox(width: 16),
                    itemBuilder: (context, index) {
                      final rental = featured[index];
                      final heroTag = 'featured-${rental.id}';
                      return SizedBox(
                        width: 290,
                        child: RentalCard(
                          rental: rental,
                          heroTag: heroTag,
                          compact: true,
                          onTap: () => context.push(
                            '${RentalDetailsScreen.routePath}/${rental.id}',
                            extra: heroTag,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                child: SectionHeader(
                  title: searchState.hasActiveFilters
                      ? 'Matching listings'
                      : 'Browse all listings',
                  subtitle: filtered.isEmpty
                      ? 'Try another keyword, location, or category'
                      : '${filtered.length} listings ready to book',
                ),
              ),
            ),
            if (filtered.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyStateView(
                  title: 'No listings found',
                  subtitle:
                      'Try searching for Lagos, workspace, villa, or clear a filter to explore more options.',
                  button: FilledButton.tonal(
                    onPressed: () {
                      _searchController.clear();
                      ref
                          .read(exploreSearchControllerProvider.notifier)
                          .clear();
                    },
                    child: const Text('Clear search'),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                sliver: SliverList.separated(
                  itemCount: filtered.length,
                  separatorBuilder: (_, index) => const SizedBox(height: 14),
                  itemBuilder: (context, index) {
                    final rental = filtered[index];
                    final heroTag = 'all-${rental.id}-$index';
                    return RentalCard(
                      rental: rental,
                      heroTag: heroTag,
                      onTap: () => context.push(
                        '${RentalDetailsScreen.routePath}/${rental.id}',
                        extra: heroTag,
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
