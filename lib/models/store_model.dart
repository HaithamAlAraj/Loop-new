import 'package:loop/models/offer_model.dart';
import 'package:loop/models/stamp_model.dart';

class StoreModel {
  final String id;
  final String coverImageLink;
  final String logoLink;
  final String name;
  final Map<String, String> socialMediaLinks;
  final List<StampModel> stamps;
  final List<OfferModel> offers;
  final String? categoryName;

  const StoreModel({
    required this.id,
    this.coverImageLink = 'assets/images/cover1.jpg',
    this.logoLink = 'assets/images/store_logo.jpg',
    required this.name,
    this.socialMediaLinks = const {},
    this.stamps = const [],
    this.offers = const [],
    this.categoryName,
  });

  factory StoreModel.fromJson(Map<String, dynamic> json) {
    return StoreModel(
      id: json['shopId'] as String? ?? '',
      name: json['shopName'] as String? ?? '',
      categoryName: json['categoryName'] as String?,
      logoLink: json['shopImageUrl'] as String? ?? 'assets/images/store_logo.jpg',
    );
  }

  factory StoreModel.fromDetailJson(Map<String, dynamic> json, {String? shopId}) {
    final rawLinks = json['socialLinks'];
    Map<String, String> socialMediaLinks = const {};
    if (rawLinks is List) {
      socialMediaLinks = {
        for (final link in rawLinks)
          if (link is Map)
            (link['name'] as String? ?? ''): (link['link'] as String? ?? ''),
      };
      socialMediaLinks.remove('');
    } else if (rawLinks is Map) {
      socialMediaLinks = rawLinks.map((k, v) => MapEntry(k.toString(), v.toString()));
    }
    final website = json['websiteLink'] as String?;
    if (website != null && website.isNotEmpty) {
      socialMediaLinks = Map<String, String>.from(socialMediaLinks);
      socialMediaLinks['website'] = website;
    }
    return StoreModel(
      id: shopId ?? json['shopId'] as String? ?? '',
      name: json['shopName'] as String? ?? '',
      categoryName: json['categoryName'] as String?,
      logoLink: json['logoUrl'] as String? ?? 'assets/images/store_logo.jpg',
      coverImageLink: json['coverUrl'] as String? ?? 'assets/images/cover1.jpg',
      socialMediaLinks: socialMediaLinks,
    );
  }

  StoreModel copyWith({
    List<StampModel>? stamps,
    List<OfferModel>? offers,
    String? coverImageLink,
    String? logoLink,
    Map<String, String>? socialMediaLinks,
  }) {
    return StoreModel(
      id: id,
      coverImageLink: coverImageLink ?? this.coverImageLink,
      logoLink: logoLink ?? this.logoLink,
      name: name,
      socialMediaLinks: socialMediaLinks ?? this.socialMediaLinks,
      stamps: stamps ?? this.stamps,
      offers: offers ?? this.offers,
      categoryName: categoryName,
    );
  }

  String get formattedTags {
    if (categoryName != null && categoryName!.isNotEmpty) return categoryName!;
    return 'No category';
  }
}
