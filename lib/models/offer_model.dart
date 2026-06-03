class OfferModel {
  final String id;
  final String storeId;
  final String imageUrl;
  final String description;
  final String shopName;
  final bool isRedeemed;

  const OfferModel({
    required this.id,
    this.storeId = '',
    this.imageUrl = 'assets/images/offer.jpg',
    required this.description,
    this.shopName = '',
    this.isRedeemed = false,
  });

  factory OfferModel.fromShopJson(Map<String, dynamic> json, {required String shopId}) {
    return OfferModel(
      id: json['offerId'] as String? ?? '',
      storeId: shopId,
      imageUrl: json['coverImageUrl'] as String? ?? '',
      description: json['offerDescription'] as String? ?? '',
    );
  }

  factory OfferModel.fromCategoryItemJson(Map<String, dynamic> json) {
    return OfferModel(
      id: json['offerId'] as String? ?? '',
      imageUrl: json['coverImageUrl'] as String? ?? '',
      description: json['offerDescription'] as String? ?? '',
      shopName: json['shopName'] as String? ?? '',
    );
  }
}
class CategoryOffersModel {
  final String categoryName;
  final List<OfferModel> offers;

  const CategoryOffersModel({
    required this.categoryName,
    required this.offers,
  });

  factory CategoryOffersModel.fromJson(Map<String, dynamic> json) {
    return CategoryOffersModel(
      categoryName: json['categoryName'] as String? ?? '',
      offers: (json['offers'] as List? ?? [])
          .map((e) => OfferModel.fromCategoryItemJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
