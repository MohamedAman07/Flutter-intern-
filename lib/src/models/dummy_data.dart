// lib/src/models/dummy_data.dart
import 'models.dart';

const List<BannerItem> kBanners = [
  BannerItem(
    title: 'Happy Weekend',
    subtitle: '*for All Menus',
    discount: '25% OFF',
    bgColorHex: 0xFFE8F8F5,
    accentColorHex: 0xFF00B4A6,
    emoji: '🛒',
  ),
  BannerItem(
    title: 'Flash Sale',
    subtitle: '*Selected Items',
    discount: '40% OFF',
    bgColorHex: 0xFFFFF3E0,
    accentColorHex: 0xFFF97316,
    emoji: '⚡',
  ),
  BannerItem(
    title: 'New Arrivals',
    subtitle: '*Premium Brands',
    discount: '15% OFF',
    bgColorHex: 0xFFF3E5F5,
    accentColorHex: 0xFF9B59B6,
    emoji: '🌟',
  ),
];


const List<CategoryItem> kCategories = [
  CategoryItem(name: 'Groceries',   iconKey: 'grocery',     colorHex: 0xFF00B4A6),
  CategoryItem(name: 'Appliances',  iconKey: 'kitchen',     colorHex: 0xFF3B82F6),
  CategoryItem(name: 'Fashion',     iconKey: 'fashion',     colorHex: 0xFF9B59B6),
  CategoryItem(name: 'Furniture',   iconKey: 'chair',       colorHex: 0xFFF97316),
  CategoryItem(name: 'Beauty',      iconKey: 'beauty',      colorHex: 0xFFFF5A5A),
  CategoryItem(name: 'Electronics', iconKey: 'electronics', colorHex: 0xFF10B981),
];


final List<ProductItem> kPopularDeals = [
  ProductItem(id: 'p1', name: 'Strawberries',       price: 10,    rating: 4.8, emoji: '🍓', discountPercent: 5,  quantity: 2),
  ProductItem(id: 'p2', name: 'Fried Chips',        price: 12,    rating: 4.8, emoji: '🥔'),
  ProductItem(id: 'p3', name: 'Modern Chair',       price: 3599,  rating: 4.8, emoji: '🪑'),
  ProductItem(id: 'p4', name: 'LG Washing Machine', price: 45999, rating: 4.8, emoji: '🫧'),
];

final List<ProductItem> kFeaturedProducts = [
  ProductItem(id: 'f1', name: 'Fresh Avocado',  price: 45,   rating: 4.7, emoji: '🥑', discountPercent: 10),
  ProductItem(id: 'f2', name: 'Orange Juice',   price: 85,   rating: 4.6, emoji: '🍊'),
  ProductItem(id: 'f3', name: 'Aloe Vera Gel',  price: 299,  rating: 4.9, emoji: '🌿'),
  ProductItem(id: 'f4', name: 'Smart Watch',    price: 8999, rating: 4.5, emoji: '⌚', discountPercent: 20),
];


const kPreviousOrder = PreviousOrder(
  orderId: '#28292999',
  deliveryDate: 'Wed, 27 Jul 2022',
  total: 123,
  itemEmojis: ['🥑', '🍲', '🍹'],
  extraItems: 5,
);