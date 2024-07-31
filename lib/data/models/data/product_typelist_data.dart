class ProductTypeListData {
  int? id;
  String? productType;
  String? productDesc;
  int? productImage;

  ProductTypeListData({
    this.id,
    this.productType,
    this.productDesc,
    this.productImage,
  });

  factory ProductTypeListData.fromJson(Map<String, dynamic> json) =>
      ProductTypeListData(
        id: json["ID"],
        productType: json["ProductType"],
        productDesc: json["ProductDesc"],
        productImage: json["ProductImage"],
      );

  Map<String, dynamic> toJson() => {
        "ID": id,
        "ProductType": productType,
        "ProductDesc": productDesc,
        "ProductImage": productImage,
      };
}
