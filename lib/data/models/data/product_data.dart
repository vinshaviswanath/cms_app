class ProductData {
  int? Id;
  int? productTypeId;
  String? productName;
  String? description;
  ProductData({
    this.Id,
    this.productTypeId,
    this.productName,
    this.description,
  });
  factory ProductData.fromJson(Map<String, dynamic> json) => ProductData(
        Id: json["ID"],
        productTypeId: json["ProductTypeID"],
        productName: json["ProductName"],
        description: json["Description"],
      );

  Map<String, dynamic> toJson() => {
        "Id": Id,
        "ProductTypeID": productTypeId,
        "ProductName": productName,
        "Description": description,
      };
}
