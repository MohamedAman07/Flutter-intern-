// lib/src/models/models.dart

class BannerItem {
  final String title;
  final String subtitle;
  final String discount;
  final int bgColorHex;
  final int accentColorHex;
  final String emoji;

  const BannerItem({
    required this.title,
    required this.subtitle,
    required this.discount,
    required this.bgColorHex,
    required this.accentColorHex,
    required this.emoji,
  });
}


class CategoryItem {
  final String name;
  final String iconKey; // mapped to IconData in the widget layer
  final int colorHex;

  const CategoryItem({
    required this.name,
    required this.iconKey,
    required this.colorHex,
  });
}


class ProductItem {
  final String id;
  final String name;
  final double price;
  final double rating;
  final String emoji;
  final double? discountPercent;
  int quantity;

  ProductItem({
    required this.id,
    required this.name,
    required this.price,
    required this.rating,
    required this.emoji,
    this.discountPercent,
    this.quantity = 0,
  });
}



class PreviousOrder {
  final String orderId;
  final String deliveryDate;
  final double total;
  final List<String> itemEmojis;
  final int extraItems;

  const PreviousOrder({
    required this.orderId,
    required this.deliveryDate,
    required this.total,
    required this.itemEmojis,
    required this.extraItems,
  });
}