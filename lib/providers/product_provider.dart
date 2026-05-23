import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _service = ProductService();

  List<Product> _products = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Product> get products => List.unmodifiable(_products);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;
  bool get isEmpty => !_isLoading && _products.isEmpty;

  //method for getting the products (prod_service just had logic now we are actually using the logic)
  Future<void> fetchProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await _service.fetchProducts();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // method for posting
  Future<void> addProduct(Product product) async {
    _errorMessage = null;
    try {
      final newProduct = await _service.createProduct(product);
      _products.add(newProduct);
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  // method fpr updating
  Future<void> updateProduct(Product product) async {
    _errorMessage = null;
    try {
      await _service.updateProduct(product); //updating crudcrud
      //updating ui
      final index = _products.indexWhere(
        (p) => p.id == product.id,
      ); //p=each prod in prod list , the funct searches the list and returns the index of the product whose id matches the given product’s id
      if (index != -1) {
        _products[index] = product;
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  // delete
  Future<void> deleteProduct(String id) async {
    _errorMessage = null;
    try {
      await _service.deleteProduct(id); //deletig from crudcrud
      //deleting from ui
      _products.removeWhere((p) => p.id == id);
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }
}
