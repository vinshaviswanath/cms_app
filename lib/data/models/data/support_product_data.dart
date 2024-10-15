class SupportProductData {
  int? id;
  String? productType;

  SupportProductData({
    this.id,
    this.productType,
  });

  factory SupportProductData.fromJson(Map<String, dynamic> json) =>
      SupportProductData(
        id: json["id"],
        productType: json["product_type"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "product_type": productType,
      };
}
