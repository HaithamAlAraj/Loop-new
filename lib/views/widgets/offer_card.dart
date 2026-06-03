import 'package:flutter/material.dart';
import 'package:loop/models/offer_model.dart';
import 'package:loop/views/widgets/safe_network_image.dart';
import 'package:sizer/sizer.dart';

class OfferCard extends StatelessWidget {
  final OfferModel offer;
  final void Function()? onTap;
  final String storeName;

  const OfferCard({
    super.key,
    required this.offer,
    required this.onTap,
    this.storeName = '',
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: Colors.grey.shade200,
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
                  child: Container(
                    color: Colors.grey.shade300,
                    child: offer.imageUrl.isEmpty
                        ? const Center(
                            child: Text(
                              "Image not found",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          )
                        : SafeNetworkImage(
                            imageUrl: offer.imageUrl,
                            fit: BoxFit.contain,
                          ),
                  ),
                ),
              ),
              SizedBox(height: 1.h),
              if (storeName.isNotEmpty)
                Text(
                  storeName,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16.sp,
                  ),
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
