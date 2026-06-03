import 'dart:async';
import 'package:flutter/material.dart';
import 'package:loop/controllers/dashboard_controller.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/models/category_model.dart';
import 'package:loop/views/widgets/search_widgets/category_chip.dart';
import 'package:loop/views/widgets/search_widgets/store_search_field.dart';
import 'package:loop/views/widgets/search_widgets/store_tile.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _scrollController = ScrollController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().searchController.addListener(
        _onSearchChanged,
      );
    });
  }

  void _onScroll() {
    final provider = context.read<DashboardProvider>();
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      provider.loadMoreShops();
    }
  }

  void _onSearchChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (!mounted) return;
      final provider = context.read<DashboardProvider>();
      final catId = provider.selectedCategories.isNotEmpty
          ? provider.selectedCategories.first.id
          : null;
      provider.fetchShops(
        categoryId: catId,
        searchTerm: provider.searchController.text.trim(),
      );
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scrollController.dispose();
    try {
      context.read<DashboardProvider>().searchController.removeListener(
        _onSearchChanged,
      );
    } catch (_) {}
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardProvider>(
      builder: (context, dashboardProvider, child) => Scaffold(
        appBar: AppBar(
          backgroundColor: ColorPalette.primary,
          toolbarHeight: 1.h,
          automaticallyImplyLeading: false,
        ),
        body: Padding(
          padding: EdgeInsets.all(3.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StoreSearchField(
                controller: dashboardProvider.searchController,
                onClear: () {
                  dashboardProvider.searchController.clear();
                },
              ),
              SizedBox(height: 2.h),
              Builder(
                builder: (context) {
                  final categories = dashboardProvider.categories;
                  final orderedCategories = [
                    ...dashboardProvider.selectedCategories,
                    ...categories.where(
                      (c) => !dashboardProvider.selectedCategories.contains(c),
                    ),
                  ];
                  return SizedBox(
                    height: 7.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: orderedCategories.length,
                      separatorBuilder: (_, _) => SizedBox(width: 2.w),
                      itemBuilder: (context, index) {
                        final CategoryModel category = orderedCategories[index];
                        final bool isSelected = dashboardProvider
                            .selectedCategories
                            .contains(category);
                        return CategoryChip(
                          isSelected: isSelected,
                          category: category,
                          onSelected: (_) =>
                              dashboardProvider.toggleCategory(category),
                        );
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: 2.h),
              Expanded(
                child: ValueListenableBuilder(
                  valueListenable: dashboardProvider.searchController,
                  builder: (_, _, _) {
                    final filteredStores = dashboardProvider.getFilteredStores(
                      dashboardProvider.searchController.text.trim(),
                    );

                    if (filteredStores.isEmpty &&
                        !dashboardProvider.isLoadingMore) {
                      return Center(
                        child: Text(
                          'No stores found',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }

                    return ListView.separated(
                      controller: _scrollController,
                      itemCount:
                          filteredStores.length +
                          (dashboardProvider.hasMore ? 1 : 0),
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        if (index == filteredStores.length) {
                          return Padding(
                            padding: EdgeInsets.all(2.h),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                        return StoreTile(store: filteredStores[index]);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
