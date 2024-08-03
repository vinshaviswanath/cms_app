class ProductDetailData {
  int? id;
  String? product;
  String? productShortDesc;
  int? productLogo;
  int? displayAtHome;
  int? productBroucher;
  String? productVideo;
  String? productDesc;

  ProductDetailData({
    this.id,
    this.product,
    this.productShortDesc,
    this.productLogo,
    this.displayAtHome,
    this.productBroucher,
    this.productVideo,
    this.productDesc,
  });

  factory ProductDetailData.fromJson(Map<String, dynamic> json) =>
      ProductDetailData(
        id: json["ID"],
        product: json["Product"],
        productShortDesc: json["ProductShortDesc"],
        productLogo: json["ProductLogo"],
        displayAtHome: json["DisplayAtHome"],
        productBroucher: json["ProductBroucher"],
        productVideo: json["ProductVideo"],
        productDesc: json["ProductDesc"],
      );

  Map<String, dynamic> toJson() => {
        "ID": id,
        "Product": product,
        "ProductShortDesc": productShortDesc,
        "ProductLogo": productLogo,
        "DisplayAtHome": displayAtHome,
        "ProductBroucher": productBroucher,
        "ProductVideo": productVideo,
        "ProductDesc": productDesc,
      };
}
