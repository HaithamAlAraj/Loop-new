import 'package:flutter/material.dart';
import 'package:loop/controllers/dashboard_controller.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/models/category_model.dart';
import 'package:loop/views/widgets/search_widgets/category_chip.dart';
import 'package:loop/views/widgets/search_widgets/store_search_field.dart';
import 'package:loop/views/widgets/search_widgets/store_tile.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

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

                    if (filteredStores.isEmpty) {
                      return Center(
                        child: Text(
                          'No stores found',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    } else {
                      return ListView.separated(
                        itemCount: filteredStores.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          return StoreTile(store: filteredStores[index]);
                        },
                      );
                    }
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
