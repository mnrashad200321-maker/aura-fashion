part of '../main.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.image,
    required this.description,
    required this.colors,
  });

  final int id;
  final String name;
  final String category;
  final double price;
  final double rating;
  final String image;
  final String description;
  final List<Color> colors;
}

const products = [
  Product(
    id: 1,
    name: 'Silk Aura Dress',
    category: 'Dresses',
    price: 89,
    rating: 4.9,
    image:
        'https://images.unsplash.com/photo-1539008835657-9e8e9680c956?auto=format&fit=crop&w=900&q=80',
    description:
        'Soft satin finish, sculpted waist, and evening-ready movement for a refined Aura Fashion look.',
    colors: [_rose, _ink, _gold],
  ),
  Product(
    id: 2,
    name: 'Linen City Blazer',
    category: 'Blazers',
    price: 124,
    rating: 4.8,
    image:
        'https://images.unsplash.com/photo-1487222477894-8943e31ef7b2?auto=format&fit=crop&w=900&q=80',
    description:
        'A breathable premium blazer designed for office styling, brunch plans, and capsule wardrobes.',
    colors: [_sage, _linen, _ink],
  ),
  Product(
    id: 3,
    name: 'Pearl Knit Top',
    category: 'Tops',
    price: 46,
    rating: 4.7,
    image:
        'https://images.unsplash.com/photo-1529139574466-a303027c1d8b?auto=format&fit=crop&w=900&q=80',
    description:
        'Polished knit texture with a relaxed fit that pairs beautifully with trousers or denim.',
    colors: [Colors.white, _rose, _sage],
  ),
  Product(
    id: 4,
    name: 'Noir Wide Pants',
    category: 'Bottoms',
    price: 68,
    rating: 4.6,
    image:
        'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=900&q=80',
    description:
        'High-waist tailored pants with clean drape, deep pockets, and all-day comfort.',
    colors: [_ink, _sage, _gold],
  ),
  Product(
    id: 5,
    name: 'Weekend Tote',
    category: 'Bags',
    price: 59,
    rating: 4.8,
    image:
        'https://images.unsplash.com/photo-1591561954557-26941169b49e?auto=format&fit=crop&w=900&q=80',
    description:
        'Structured vegan leather tote with roomy compartments for work, travel, and daily essentials.',
    colors: [_linen, _ink, _rose],
  ),
  Product(
    id: 6,
    name: 'Gold Hoop Set',
    category: 'Jewelry',
    price: 32,
    rating: 4.9,
    image:
        'https://images.unsplash.com/photo-1515562141207-7a88fb7ce338?auto=format&fit=crop&w=900&q=80',
    description:
        'Lightweight layered hoop set with a warm polished finish for everyday styling.',
    colors: [_gold, _rose, Colors.white],
  ),
  Product(
    id: 7,
    name: 'Rose Pleated Skirt',
    category: 'Bottoms',
    price: 54,
    rating: 4.7,
    image:
        'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?auto=format&fit=crop&w=900&q=80',
    description:
        'A soft pleated midi skirt with graceful flow and a comfortable everyday waistband.',
    colors: [_rose, _linen, _ink],
  ),
  Product(
    id: 8,
    name: 'Ivory Wrap Dress',
    category: 'Dresses',
    price: 96,
    rating: 4.8,
    image:
        'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=900&q=80',
    description:
        'Elegant wrap silhouette with a flattering neckline and soft ivory finish.',
    colors: [Colors.white, _gold, _sage],
  ),
  Product(
    id: 9,
    name: 'Sage Utility Shirt',
    category: 'Tops',
    price: 42,
    rating: 4.6,
    image:
        'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=900&q=80',
    description:
        'Light utility shirt with clean pockets, relaxed sleeves, and soft brushed texture.',
    colors: [_sage, _linen, _ink],
  ),
  Product(
    id: 10,
    name: 'Classic Denim Jacket',
    category: 'Jackets',
    price: 78,
    rating: 4.7,
    image:
        'https://images.unsplash.com/photo-1543076447-215ad9ba6923?auto=format&fit=crop&w=900&q=80',
    description:
        'A timeless denim jacket cut for layering with dresses, skirts, and wide-leg pants.',
    colors: [Colors.blueGrey, _ink, _linen],
  ),
  Product(
    id: 11,
    name: 'Velvet Evening Bag',
    category: 'Bags',
    price: 63,
    rating: 4.8,
    image:
        'https://images.unsplash.com/photo-1584917865442-de89df76afd3?auto=format&fit=crop&w=900&q=80',
    description:
        'Compact velvet evening bag with chain strap and refined metallic hardware.',
    colors: [_ink, _rose, _gold],
  ),
  Product(
    id: 12,
    name: 'Layered Chain Set',
    category: 'Jewelry',
    price: 38,
    rating: 4.9,
    image:
        'https://images.unsplash.com/photo-1611591437281-460bfbe1220a?auto=format&fit=crop&w=900&q=80',
    description:
        'Three-piece chain set that adds a polished glow to minimalist outfits.',
    colors: [_gold, Colors.white, _rose],
  ),
  Product(
    id: 13,
    name: 'Tailored Cream Vest',
    category: 'Tops',
    price: 57,
    rating: 4.7,
    image:
        'https://images.unsplash.com/photo-1551803091-e20673f15770?auto=format&fit=crop&w=900&q=80',
    description:
        'Sleeveless tailored vest with a structured fit and premium button detail.',
    colors: [_linen, _ink, _sage],
  ),
  Product(
    id: 14,
    name: 'Black Slip Dress',
    category: 'Dresses',
    price: 82,
    rating: 4.8,
    image:
        'https://images.unsplash.com/photo-1566174053879-31528523f8ae?auto=format&fit=crop&w=900&q=80',
    description:
        'Minimal slip dress with fluid fabric and a clean silhouette for night styling.',
    colors: [_ink, _rose, _gold],
  ),
  Product(
    id: 15,
    name: 'Canvas Mini Tote',
    category: 'Bags',
    price: 35,
    rating: 4.5,
    image:
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=900&q=80',
    description:
        'Compact canvas tote for daily essentials with durable handles and inner pocket.',
    colors: [_linen, _sage, _rose],
  ),
  Product(
    id: 16,
    name: 'Pearl Drop Earrings',
    category: 'Jewelry',
    price: 29,
    rating: 4.9,
    image:
        'https://images.unsplash.com/photo-1506630448388-4e683c67ddb0?auto=format&fit=crop&w=900&q=80',
    description:
        'Delicate pearl drops with a lightweight feel and graceful evening shine.',
    colors: [Colors.white, _gold, _rose],
  ),
  Product(
    id: 17,
    name: 'Olive Trench Coat',
    category: 'Jackets',
    price: 138,
    rating: 4.8,
    image:
        'https://images.unsplash.com/photo-1520975954732-35dd22299614?auto=format&fit=crop&w=900&q=80',
    description:
        'Weather-ready trench coat with a belted waist, clean lapel, and city finish.',
    colors: [_sage, _linen, _ink],
  ),
  Product(
    id: 18,
    name: 'Soft Rib Cardigan',
    category: 'Tops',
    price: 61,
    rating: 4.6,
    image:
        'https://images.unsplash.com/photo-1544441893-675973e31985?auto=format&fit=crop&w=900&q=80',
    description:
        'Warm rib cardigan with a neat crop length and soft brushed hand-feel.',
    colors: [_linen, _rose, _sage],
  ),
  Product(
    id: 19,
    name: 'Satin Cargo Pants',
    category: 'Bottoms',
    price: 74,
    rating: 4.6,
    image:
        'https://images.unsplash.com/photo-1552374196-1ab2a1c593e8?auto=format&fit=crop&w=900&q=80',
    description:
        'A dressy take on cargo pants with satin texture and refined pocket placement.',
    colors: [_ink, _sage, _gold],
  ),
  Product(
    id: 20,
    name: 'Champagne Heels',
    category: 'Shoes',
    price: 88,
    rating: 4.7,
    image:
        'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?auto=format&fit=crop&w=900&q=80',
    description:
        'Elegant block heels with cushioned sole and champagne shimmer finish.',
    colors: [_gold, _linen, _rose],
  ),
  Product(
    id: 21,
    name: 'White Street Sneakers',
    category: 'Shoes',
    price: 72,
    rating: 4.8,
    image:
        'https://images.unsplash.com/photo-1460353581641-37baddab0fa2?auto=format&fit=crop&w=900&q=80',
    description:
        'Clean white sneakers with soft lining for everyday city movement.',
    colors: [Colors.white, _sage, _ink],
  ),
  Product(
    id: 22,
    name: 'Printed Resort Shirt',
    category: 'Tops',
    price: 49,
    rating: 4.5,
    image:
        'https://images.unsplash.com/photo-1506629905607-d9d297d078b4?auto=format&fit=crop&w=900&q=80',
    description:
        'Light resort shirt with an easy print and breathable warm-weather fabric.',
    colors: [_rose, _sage, _linen],
  ),
  Product(
    id: 23,
    name: 'Pleated Wide Trouser',
    category: 'Bottoms',
    price: 69,
    rating: 4.7,
    image:
        'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?auto=format&fit=crop&w=900&q=80',
    description:
        'Smart pleated trousers with long lines, polished drape, and side pockets.',
    colors: [_linen, _ink, _sage],
  ),
  Product(
    id: 24,
    name: 'Ruby Party Dress',
    category: 'Dresses',
    price: 112,
    rating: 4.9,
    image:
        'https://images.unsplash.com/photo-1596783074918-c84cb06531ca?auto=format&fit=crop&w=900&q=80',
    description:
        'Statement party dress with vivid color, fitted bodice, and graceful movement.',
    colors: [_rose, _gold, _ink],
  ),
  Product(
    id: 25,
    name: 'Structured Work Bag',
    category: 'Bags',
    price: 91,
    rating: 4.8,
    image:
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=900&q=80',
    description:
        'Polished work bag with laptop space, zip pockets, and premium vegan leather.',
    colors: [_ink, _linen, _gold],
  ),
  Product(
    id: 26,
    name: 'Crystal Bracelet',
    category: 'Jewelry',
    price: 44,
    rating: 4.8,
    image:
        'https://images.unsplash.com/photo-1605100804763-247f67b3557e?auto=format&fit=crop&w=900&q=80',
    description:
        'Fine crystal bracelet with adjustable chain and subtle light-catching detail.',
    colors: [_gold, Colors.white, _sage],
  ),
  Product(
    id: 27,
    name: 'Cropped Moto Jacket',
    category: 'Jackets',
    price: 129,
    rating: 4.7,
    image:
        'https://images.unsplash.com/photo-1521223890158-f9f7c3d5d504?auto=format&fit=crop&w=900&q=80',
    description:
        'Cropped moto jacket with smooth finish, zip pockets, and strong shoulder line.',
    colors: [_ink, _rose, _gold],
  ),
  Product(
    id: 28,
    name: 'Blush Ballet Flats',
    category: 'Shoes',
    price: 52,
    rating: 4.6,
    image:
        'https://images.unsplash.com/photo-1515347619252-60a4bf4fff4f?auto=format&fit=crop&w=900&q=80',
    description:
        'Soft ballet flats with a rounded toe, flexible sole, and blush finish.',
    colors: [_rose, _linen, Colors.white],
  ),
  Product(
    id: 29,
    name: 'Minimal Watch',
    category: 'Jewelry',
    price: 76,
    rating: 4.7,
    image:
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=900&q=80',
    description:
        'Slim watch with a minimal dial and soft leather strap for polished days.',
    colors: [_gold, _ink, _linen],
  ),
  Product(
    id: 30,
    name: 'Cashmere Scarf',
    category: 'Accessories',
    price: 58,
    rating: 4.9,
    image:
        'https://images.unsplash.com/photo-1601379329542-31c59347e6d3?auto=format&fit=crop&w=900&q=80',
    description:
        'Warm cashmere-feel scarf with a soft weave and elegant everyday texture.',
    colors: [_linen, _sage, _rose],
  ),
];

const profilePhotos = [
  'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=300&q=80',
  'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=300&q=80',
  'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=300&q=80',
  'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?auto=format&fit=crop&w=300&q=80',
  'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?auto=format&fit=crop&w=300&q=80',
];

class CartLine {
  CartLine({required this.product, this.quantity = 1});

  final Product product;
  int quantity;
}

class OrderItem {
  const OrderItem({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  double get total => product.price * quantity;
}

class PlacedOrder {
  const PlacedOrder({
    required this.id,
    required this.items,
    required this.createdAt,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.city,
    required this.notes,
    required this.subtotal,
    this.shipping = 8,
    this.status = 'Confirmed',
  });

  final String id;
  final List<OrderItem> items;
  final DateTime createdAt;
  final String customerName;
  final String phone;
  final String address;
  final String city;
  final String notes;
  final double subtotal;
  final double shipping;
  final String status;

  double get total => subtotal + shipping;
  int get itemCount => items.fold(0, (total, item) => total + item.quantity);
}

class ShopState extends ChangeNotifier {
  final Set<int> wishlist = {};
  final List<CartLine> cart = [];
  final List<PlacedOrder> orders = [];
  int profilePhotoIndex = 0;

  String get profilePhoto => profilePhotos[profilePhotoIndex];
  int get wishlistCount => wishlist.length;
  int get cartCount => cart.fold(0, (total, line) => total + line.quantity);

  void selectProfilePhoto(int index) {
    profilePhotoIndex = index;
    notifyListeners();
  }

  void toggleWish(Product product) {
    wishlist.contains(product.id)
        ? wishlist.remove(product.id)
        : wishlist.add(product.id);
    notifyListeners();
  }

  void addToCart(Product product) {
    final index = cart.indexWhere((line) => line.product.id == product.id);
    if (index == -1) {
      cart.add(CartLine(product: product));
    } else {
      cart[index].quantity++;
    }
    notifyListeners();
  }

  void changeQty(Product product, int delta) {
    final index = cart.indexWhere((line) => line.product.id == product.id);
    if (index == -1) return;
    cart[index].quantity += delta;
    if (cart[index].quantity <= 0) cart.removeAt(index);
    notifyListeners();
  }

  double get subtotal =>
      cart.fold(0, (total, line) => total + line.product.price * line.quantity);

  PlacedOrder placeOrder({
    String? id,
    required String customerName,
    required String phone,
    required String address,
    required String city,
    required String notes,
  }) {
    final now = DateTime.now();
    final order = PlacedOrder(
      id: id ?? 'AF-${now.millisecondsSinceEpoch.remainder(900000) + 100000}',
      items: cart
          .map(
            (line) => OrderItem(product: line.product, quantity: line.quantity),
          )
          .toList(growable: false),
      createdAt: now,
      customerName: customerName,
      phone: phone,
      address: address,
      city: city,
      notes: notes,
      subtotal: subtotal,
    );

    orders.insert(0, order);
    cart.clear();
    notifyListeners();
    return order;
  }
}

String orderDateLabel(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  return '${months[date.month - 1]} ${date.day}, ${date.year}';
}

class AppScope extends InheritedNotifier<ShopState> {
  const AppScope({super.key, required ShopState notifier, required super.child})
    : super(notifier: notifier);

  static ShopState of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
  }
}
