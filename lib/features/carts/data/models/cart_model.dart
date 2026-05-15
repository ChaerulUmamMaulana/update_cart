
class CartProductModel {
  final int id;
  final String name;
  final double price;
  final String imageUrl;
  final String category;


  factory CartProductModel.fromJson(Map<String, dynamic> json) =>
      CartProductModel(
        id: json['ID'] as int? ?? json['id'] as int? ?? 0,
        //  ^^^^^^^^^^^^^^^^^^^^ backend pakai 'ID' huruf kapital
        name: json['name'] as String? ?? '',
        price: (json['price'] as num?)?.toDouble() ?? 0.0,
        imageUrl: json['image_url'] as String? ?? '',
        category: json['category'] as String? ?? '',
      );

      factory CartItemModel.fromJson(Map<String, dynamic> json) {
  final product = CartProductModel.fromJson(
    json['product'] as Map<String, dynamic>? ?? {},
  );
  final quantity = json['quantity'] as int? ?? 0;


  // Prioritas: pakai subtotal dari API jika > 0
  // Fallback : hitung sendiri dari price × quantity
  final apiSubtotal = (json['subtotal'] as num?)?.toDouble() ?? 0.0;
  final subtotal = apiSubtotal > 0 ? apiSubtotal : product.price * quantity;


  return CartItemModel(..., subtotal: subtotal);
}

factory CartModel.fromJson(Map<String, dynamic> json) {
  final items = (json['items'] as List<dynamic>? ?? [])
      .map((e) => CartItemModel.fromJson(e))
      .toList();


  // SELALU hitung total dari items — tidak percaya field 'total' dari API
  final total = items.fold<double>(0.0, (sum, i) => sum + i.subtotal);
  //            ^^^^ menjumlahkan semua subtotal


  return CartModel(items: items, total: total, ...);
}

}



