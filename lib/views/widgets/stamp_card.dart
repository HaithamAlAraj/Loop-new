import 'dart:math';

import 'package:flutter/material.dart';
import 'package:loop/models/stamp_model.dart';
import 'package:sizer/sizer.dart';

class StampCard extends StatefulWidget {
  final StampModel stamp;

  const StampCard({super.key, required this.stamp});

  @override
  State<StampCard> createState() => _StampCardState();
}

class _StampCardState extends State<StampCard> {
  static const int _iconsPerPage = 5;
  int _page = 0;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _page);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int newPage) {
    _pageController.animateToPage(
      newPage,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final stamp = widget.stamp;
    final filled = stamp.completedSlots.clamp(0, stamp.totalSlots);
    final storeName = stamp.shopName ?? 'Store';
    final totalSlots = stamp.totalSlots <= 0 ? 1 : stamp.totalSlots;
    final maxPage = ((totalSlots - 1) / _iconsPerPage).floor();
    final startIndex = _page * _iconsPerPage;
    final endIndex = min(totalSlots, startIndex + _iconsPerPage);
    final visibleSlots = endIndex - startIndex;

    return SizedBox(
      width: 60.w,
      height: 13.h,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: Colors.grey.shade200,
        elevation: 4,
        child: Padding(
          padding: EdgeInsets.all(3.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    storeName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Spacer(),
                  Text(
                    stamp.itemName,
                    maxLines: 1,
                    textAlign: TextAlign.right,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 1.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    icon: Icon(Icons.arrow_back_ios_new, size: 5.w),
                    onPressed: _page > 0 ? () => _goToPage(_page - 1) : null,
                  ),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final iconSize = 5.5.w;
                        final available = constraints.maxWidth;
                        double spacing = 0;
                        if (visibleSlots > 1) {
                          spacing =
                              (available - iconSize * visibleSlots) /
                              (visibleSlots - 1);
                          spacing = spacing.clamp(0.0, 1.w);
                        }

                        final pageCount = maxPage + 1;

                        return SizedBox(
                          height: iconSize,
                          child: PageView.builder(
                            controller: _pageController,
                            itemCount: pageCount,
                            physics: const NeverScrollableScrollPhysics(),
                            onPageChanged: (newPage) =>
                                setState(() => _page = newPage),
                            itemBuilder: (context, pageIndex) {
                              final start = pageIndex * _iconsPerPage;
                              final end = min(
                                stamp.totalSlots,
                                start + _iconsPerPage,
                              );
                              final count = end - start;
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(count, (index) {
                                  final slotIndex = start + index;
                                  final isFilled = slotIndex < filled;
                                  return Padding(
                                    padding: EdgeInsets.only(
                                      right: index == count - 1 ? 0 : spacing,
                                    ),
                                    child: Icon(
                                      stamp.icon,
                                      size: iconSize,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primary
                                          .withValues(
                                            alpha: isFilled ? 1 : 0.25,
                                          ),
                                    ),
                                  );
                                }),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  IconButton(
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    icon: Icon(Icons.arrow_forward_ios, size: 5.w),
                    onPressed: _page < maxPage
                        ? () => _goToPage(_page + 1)
                        : null,
                  ),
                ],
              ),
              SizedBox(height: 1.h),
              Text(
                stamp.description ?? '',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15.sp),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
