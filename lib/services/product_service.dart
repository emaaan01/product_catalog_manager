import 'dart:convert';
import 'package:http/http.dart' as http;

import '../core/constants/api_constants.dart';
import '../models/product.dart';

class ProductService {
  final String _endpoint = ApiConstants.productsEndpoint;

  //logic for get method

  Future<List<Product>> fetchProducts() async {
    final response = await http.get(
      Uri.parse(_endpoint),
    ); //it means go to this url, get everything from there and store in response
    //response stores body, status codes

    if (response.statusCode == 200) {
      final List data = jsonDecode(
        response.body,
      ); //converts json string to dart list (a list of maps)
      return data
          .map((item) => Product.fromJson(item))
          .toList(); //converting each map into a product object and returning the list of objs to caller
    } else {
      throw Exception('Failed to load products');
    }
  }

  //logic for post method (we create products here)

  Future<Product> createProduct(Product product) async {
    // this part sends data to crudcrud and returns the created product(wih id )in response
    final response = await http.post(
      Uri.parse(_endpoint),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode == 201) {
      return Product.fromJson(
        jsonDecode(response.body),
      ); //takes the created product(its in json), converts json string to dart map then converts that map into Product object and retrurs to caller
    } else {
      throw Exception('Failed to create product');
    }
  }

  //logic for put/update method
  Future<void> updateProduct(Product product) async {
    final response = await http.put(
      Uri.parse('$_endpoint/${product.id}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update product');
    }
  }

  //logic for delete method
  Future<void> deleteProduct(String id) async {
    final response = await http.delete(Uri.parse('$_endpoint/$id'));

    if (response.statusCode != 200) {
      throw Exception('Failed to delete product');
    }
  }
}
 //200=success and 201= created successfully


//when u call get= 
//it gets all products from crudcrud 
// converts them into list<prod objs> 
//and returns that list 

//when u call  post=
// sends a new product to API
// then receives the created product back (with id) 
// converts it into a Product object 
//retuns that product object 