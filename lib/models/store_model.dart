import 'package:loop/models/offer_model.dart';
import 'package:loop/models/stamp_model.dart';
import 'package:loop/models/tag.dart';

class StoreModel {
  final String id;
  final String mallId;
  final String coverImageLink;
  final String logoLink;
  final String name;
  final List<Tag> tags;
  final Map<String, String> socialMediaLinks;
  final List<StampModel> stamps;
  final List<OfferModel> offers;
  final List<String> reports;

  const StoreModel({
    required this.id,
    required this.mallId,
    this.coverImageLink = 'assets/images/cover1.jpg',
    this.logoLink = 'assets/images/store_logo.jpg',
    required this.name,
    required this.tags,
    this.socialMediaLinks = const {
      'facebook': 'https://www.facebook.com/',
      'instagram': 'https://www.instagram.com/',
      'twitter': 'https://www.twitter.com/',
      'tiktok': 'https://www.tiktok.com/',
      'website': 'https://www.example.com/',
    },
    required this.stamps,
    required this.offers,
    this.reports = const [],
  });

  static String formatTag(Tag tag) {
    final name = tag.name;
    if (name.isEmpty) return name;

    final spaced = name.replaceAllMapped(
      RegExp(r'([a-z])([A-Z])'),
      (match) => '${match[1]} ${match[2]}',
    );

    return '${spaced[0].toUpperCase()}${spaced.substring(1)}';
  }

  String get formattedTags {
    return tags.isNotEmpty ? tags.map(formatTag).join(', ') : 'No category';
  }
}

List<StoreModel> stores = [
  StoreModel(
    id: "1",
    mallId: "1",
    name: "storeName1",
    tags: [Tag.bakery, Tag.cafe],
    stamps: stamps.where((stamp) => stamp.storeId == "1").toList(),
    offers: offers.where((offer) => offer.storeId == "1").toList(),
  ),
  StoreModel(
    id: "2",
    mallId: "1",
    name: "storeName2",
    tags: [Tag.desserts, Tag.drinks],
    stamps: stamps.where((stamp) => stamp.storeId == "2").toList(),
    offers: offers.where((offer) => offer.storeId == "2").toList(),
  ),
];
