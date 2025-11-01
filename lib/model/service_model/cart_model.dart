class CartResponse {
  bool status;
  List<CartItem> cart;
  List<StateModel> states;
  String message;

  CartResponse({
    required this.status,
    required this.cart,
    required this.states,
    required this.message,
  });

  factory CartResponse.fromJson(Map<String, dynamic> json) {
    return CartResponse(
      status: json['status'] as bool,
      cart: (json['cart'] as List)
          .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      states: (json['states'] as List)
          .map((e) => StateModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String,
    );
  }
}

class CartItem {
  int id;
  int customerId;
  int serviceId;
  int categoryId;
  int subCategoryId;
  int quantity;
  String price;
  dynamic total; // can be num or double
  String? date;
  String? slot;
  String status;
  DateTime createdAt;
  DateTime updatedAt;
  Service service;
  Category category;
  SubCategory subCategory;

  CartItem({
    required this.id,
    required this.customerId,
    required this.serviceId,
    required this.categoryId,
    required this.subCategoryId,
    required this.quantity,
    required this.price,
    this.total,
    this.date,
    this.slot,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.service,
    required this.category,
    required this.subCategory,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] as int,
      customerId: json['customer_id'] as int,
      serviceId: json['service_id'] as int,
      categoryId: json['category_id'] as int,
      subCategoryId: json['sub_category_id'] as int,
      quantity: json['quantity'] as int,
      price: json['price'] as String,
      total: json['total'],
      date: json['date'] as String?,
      slot: json['slot'] as String?,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      service: Service.fromJson(json['service'] as Map<String, dynamic>),
      category:
      Category.fromJson(json['category'] as Map<String, dynamic>),
      subCategory: SubCategory.fromJson(
          json['sub_category'] as Map<String, dynamic>),
    );
  }
}

class Service {
  int id;
  String name;
  int price;
  String image;

  Service({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'] as int,
      name: json['name'] as String,
      price: json['price'] as int,
      image: json['image'] as String,
    );
  }
}

class Category {
  int id;
  String serviceName;
  String image;

  Category({
    required this.id,
    required this.serviceName,
    required this.image,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as int,
      serviceName: json['service_name'] as String,
      image: json['image'] as String,
    );
  }
}

class SubCategory {
  int id;
  String name;
  String image;

  SubCategory({
    required this.id,
    required this.name,
    required this.image,
  });

  factory SubCategory.fromJson(Map<String, dynamic> json) {
    return SubCategory(
      id: json['id'] as int,
      name: json['name'] as String,
      image: json['image'] as String,
    );
  }
}

class StateModel {
  int id;
  String name;
  List<City> cities;

  StateModel({
    required this.id,
    required this.name,
    required this.cities,
  });

  factory StateModel.fromJson(Map<String, dynamic> json) {
    return StateModel(
      id: json['id'] as int,
      name: json['name'] as String,
      cities: (json['cities'] as List)
          .map((e) => City.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class City {
  int id;
  int stateId;
  String name;

  City({
    required this.id,
    required this.stateId,
    required this.name,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'] as int,
      stateId: json['state_id'] as int,
      name: json['name'] as String,
    );
  }
}
