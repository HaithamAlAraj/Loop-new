import 'package:flutter/material.dart';
import 'package:loop/models/offer_model.dart';
import 'package:loop/models/store_model.dart';
import 'package:sizer/sizer.dart';

class OfferCard extends StatelessWidget {
  final OfferModel offer;
  final void Function()? onTap;

  const OfferCard({super.key, required this.offer, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(2.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 15.h,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: offer.imageUrl.isEmpty
                      ? Container(
                          color: Colors.grey.shade400,
                          child: const Center(
                            child: Text(
                              "Image not found",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        )
                      : Image.asset(offer.imageUrl, fit: BoxFit.cover),
                ),
              ),
              SizedBox(height: 1.h),
              Text(
                stores.firstWhere((store) => store.id == offer.storeId).name,
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 1.h),
              Center(
                child: Text(
                  offer.description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 15.sp,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
