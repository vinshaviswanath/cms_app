class ProductTypeData {
  int? Id;
  String? typeName;
  String? productType;
  String? descr;
  dynamic sNo;

  ProductTypeData({
    this.Id,
    this.productType,
    this.descr,
    this.sNo,
    this.typeName,
  });
  factory ProductTypeData.fromJson(Map<String, dynamic> json) =>
      ProductTypeData(
        Id: json["ID"],
        productType: json["ProductType"],
        descr: json["Descr"],
        sNo: json["SNo"],
        typeName: json["typename"],
      );

  Map<String, dynamic> toJson() => {
        "Id": Id,
        "ProductType": productType,
        "Descr": descr,
        "SNo": sNo,
        "typename": typeName,
      };
}
