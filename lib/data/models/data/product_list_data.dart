class ProductListData {
  int? id;
  String? product;
  String? productShortDesc;
  int? productLogo;
  int? displayAtHome;

  ProductListData({
    this.id,
    this.product,
    this.productShortDesc,
    this.productLogo,
    this.displayAtHome,
  });

  factory ProductListData.fromJson(Map<String, dynamic> json) =>
      ProductListData(
        id: json["ID"],
        product: json["Product"],
        productShortDesc: json["ProductShortDesc"],
        productLogo: json["ProductLogo"],
        displayAtHome: json["DisplayAtHome"],
      );

  Map<String, dynamic> toJson() => {
        "ID": id,
        "Product": product,
        "ProductShortDesc": productShortDesc,
        "ProductLogo": productLogo,
        "DisplayAtHome": displayAtHome,
      };
}
