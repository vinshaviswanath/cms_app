import 'package:cms/presentation/logic/product_gallery_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/contants.dart';

class ProductGalleryWidget extends StatefulWidget {
  const ProductGalleryWidget({super.key});

  @override
  State<ProductGalleryWidget> createState() => _ProductGalleryWidgetState();
}

class _ProductGalleryWidgetState extends State<ProductGalleryWidget> {
  @override
  void initState() {
    Provider.of<ProductGalleryProvider>(context, listen: false)
        .productGalleryHome();
    super.initState();
  }

  final containerColors = [
    Color(0xFFFFECEC),
    Color(0xFFEAEAFF),
    Color(0xFFFFEAFF),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 15, right: 5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Product Gallery",
                style: GoogleFonts.raleway(
                    color: Color(0xFFF3D3E8A),
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  context.pushNamed("productgallery");
                },
                child: Text(
                  "See All",
                  style: GoogleFonts.raleway(
                    color: Color(0XFFF2F52A2),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Consumer<ProductGalleryProvider>(
            builder: (context, productProvider, child) {
              final viewProduct = productProvider.ProductListHome?.data;
              if (viewProduct != null) {
                return Container(
                  height: MediaQuery.of(context).size.height * 0.11,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: viewProduct.length,
                    itemBuilder: (context, index) {
                      final product = viewProduct[index];
                      final imageUrl =
                          "${Urls.ProductImageUrl}${product.productLogo}";
                      return GestureDetector(
                        onTap: () {
                          context.pushNamed("productgallerydetail",
                              extra: {'productid': product.id});
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 7),
                          decoration: BoxDecoration(
                            color:
                                containerColors[index % containerColors.length],
                            borderRadius: BorderRadius.circular(32),
                          ),
                          height: MediaQuery.of(context).size.height * 0.11,
                          width: MediaQuery.of(context).size.width * 0.286,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.network(
                                imageUrl,
                                height:
                                    MediaQuery.of(context).size.height * 0.055,
                              ),
                              SizedBox(
                                height: 1,
                              ),
                              Text(
                                product.product ?? "",
                                style: GoogleFonts.raleway(
                                    fontSize: 10, color: Color(0xFF404040)),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              }
              return Center(
                child: CircularProgressIndicator(),
              );
            },
          ),
        ),
      ],
    );
  }
}
