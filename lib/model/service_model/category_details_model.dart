class CategoryDetailModel {
  bool? status;
  Data? data;

  CategoryDetailModel({this.status, this.data});

  CategoryDetailModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  String? serviceName;
  String? descTitle;
  String? description;
  String? slug;
  String? image;
  String? cover;
  String? categoryId;
  String? subCategoryId;
  String? createdAt;
  String? updatedAt;
  List<Services>? services;
  List<SubCategory>? subCategory;

  Data(
      {this.id,
        this.serviceName,
        this.descTitle,
        this.description,
        this.slug,
        this.image,
        this.cover,
        this.categoryId,
        this.subCategoryId,
        this.createdAt,
        this.updatedAt,
        this.services,
        this.subCategory});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    serviceName = json['service_name'];
    descTitle = json['desc_title'];
    description = json['description'];
    slug = json['slug'];
    image = json['image'];
    cover = json['cover'];
    categoryId = json['category_id'];
    subCategoryId = json['sub_category_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['services'] != null) {
      services = <Services>[];
      json['services'].forEach((v) {
        services!.add(new Services.fromJson(v));
      });
    }
    if (json['sub_category'] != null) {
      subCategory = <SubCategory>[];
      json['sub_category'].forEach((v) {
        subCategory!.add(new SubCategory.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['service_name'] = this.serviceName;
    data['desc_title'] = this.descTitle;
    data['description'] = this.description;
    data['slug'] = this.slug;
    data['image'] = this.image;
    data['cover'] = this.cover;
    data['category_id'] = this.categoryId;
    data['sub_category_id'] = this.subCategoryId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.services != null) {
      data['services'] = this.services!.map((v) => v.toJson()).toList();
    }
    if (this.subCategory != null) {
      data['sub_category'] = this.subCategory!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Services {
  int? id;
  String? name;
  int? price;
  String? image;
  Null? status;
  int? categoryId;
  int? subCategoryId;
  String? slug;
  String? createdAt;
  String? updatedAt;

  Services(
      {this.id,
        this.name,
        this.price,
        this.image,
        this.status,
        this.categoryId,
        this.subCategoryId,
        this.slug,
        this.createdAt,
        this.updatedAt});

  Services.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    price = json['price'];
    image = json['image'];
    status = json['status'];
    categoryId = json['category_id'];
    subCategoryId = json['sub_category_id'];
    slug = json['slug'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['price'] = this.price;
    data['image'] = this.image;
    data['status'] = this.status;
    data['category_id'] = this.categoryId;
    data['sub_category_id'] = this.subCategoryId;
    data['slug'] = this.slug;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class SubCategory {
  int? id;
  String? name;
  String? slug;
  String? image;
  int? categoryId;
  String? createdAt;
  String? updatedAt;

  SubCategory(
      {this.id,
        this.name,
        this.slug,
        this.image,
        this.categoryId,
        this.createdAt,
        this.updatedAt});

  SubCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    slug = json['slug'];
    image = json['image'];
    categoryId = json['category_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['slug'] = this.slug;
    data['image'] = this.image;
    data['category_id'] = this.categoryId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
