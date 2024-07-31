class ProductListHomeData {
  int? id;
  String? product;
  String? productShortDesc;
  int? productLogo;
  int? displayAtHome;

  ProductListHomeData({
    this.id,
    this.product,
    this.productShortDesc,
    this.productLogo,
    this.displayAtHome,
  });

  factory ProductListHomeData.fromJson(Map<String, dynamic> json) =>
      ProductListHomeData(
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
