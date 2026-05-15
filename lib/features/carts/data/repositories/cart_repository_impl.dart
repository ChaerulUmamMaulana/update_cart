
import 'package:mycatalog/features/auth/data/models/product_model.dart';
import 'package:mycatalog/features/carts/domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final List<ProductModel> _items = [];
  @override
  List<ProductModel> getCartItems() => List.unmodifiable(_items);
  @override
  void addItem(ProductModel product) => _items.add(product);
  @override
  bool isItemInCart(int productId) => _items.any((p) => p.id == productId);
  
  @override
  void removeAllItems() {
     _items.clear();
  }

   @override
  Future<CartModel> getCart() async {
    final response = await DioClient.instance.get(ApiConstants.cart);
    final data = response.data['data'] as Map<String, dynamic>;
    return CartModel.fromJson(data);
  }


  @override
  Future<void> addToCart(int productId, int quantity) async {
    await DioClient.instance.post(
      ApiConstants.cart,
      data: {'product_id': productId, 'quantity': quantity},
    );
  }


  @override
  Future<void> updateCartItem(int cartItemId, int quantity) async {
    await DioClient.instance.put(
      '${ApiConstants.cart}/$cartItemId',   
       data: {'quantity': quantity},
    );
  }


  @override
  Future<void> removeCartItem(int cartItemId) async {
    await DioClient.instance.delete('${ApiConstants.cart}/$cartItemId');
  }


  @override
  Future<void> clearCart() async {
    await DioClient.instance.delete(ApiConstants.cart);
  }
}
// /v1/cart/1

