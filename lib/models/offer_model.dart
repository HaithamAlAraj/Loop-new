class OfferModel {
  final String id;
  final String storeId;
  final String imageUrl;
  final String description;

  const OfferModel({
    required this.id,
    required this.storeId,
    this.imageUrl = 'assets/images/offer.jpg',
    required this.description,
  });
}

List<OfferModel> offers = [
  OfferModel(id: "1", storeId: "1", description: "description1"),
  OfferModel(id: "2", storeId: "1", description: "description2"),
  OfferModel(id: "3", storeId: "1", description: "description3"),
  OfferModel(id: "4", storeId: "2", description: "description4"),
  OfferModel(id: "5", storeId: "2", description: "description5"),
];
