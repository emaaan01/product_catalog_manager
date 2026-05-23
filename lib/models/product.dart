class Product {
  final String?
  id; //id is nullable becuz for posting we leaveid field empty cuz crudcrud generates id on its own
  final String name;
  final double price;

  Product({this.id, required this.name, required this.price});

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'] as String?,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'price': price,
    }; //doesnt include id cuz crudcrud generates unique ids on its ownfor each product
  }
}
