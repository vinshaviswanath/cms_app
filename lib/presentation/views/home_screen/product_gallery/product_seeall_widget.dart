import 'package:cms/presentation/logic/product_gallery_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/contants.dart';

class ProductGalleryList extends StatefulWidget {
  const ProductGalleryList({super.key});

  @override
  State<ProductGalleryList> createState() => _ProductGalleryListState();
}

class _ProductGalleryListState extends State<ProductGalleryList> {
  @override
  void initState() {
    Provider.of<ProductGalleryProvider>(context, listen: false)
        .productGalleryTypeList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF2F5FC),
      appBar: AppBar(
        title: Row(
          children: [
            SizedBox(width: 20),
            Text(
              "Product Gallery",
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          style: Theme.of(context).iconButtonTheme.style?.copyWith(
                  iconColor: MaterialStatePropertyAll(
                Color(0xFF3D3E8A),
              )),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Consumer<ProductGalleryProvider>(
                  builder: (context, productProvider, child) {
                    final viewProductsGalleryType =
                        productProvider.ProductTypeList?.data;

                    if (viewProductsGalleryType != null) {
                      return GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          //crossAxisSpacing: 0, // Space between columns
                          //   mainAxisSpacing: 20, // Space between rows
                          childAspectRatio:
                              0.8, // Adjust aspect ratio to fit content
                        ),
                        itemCount: viewProductsGalleryType.length,
                        itemBuilder: (context, index) {
                          final product = viewProductsGalleryType[index];
                          final imageUrl =
                              "${Urls.ProductImageUrl}${product.productImage}";
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  context.pushNamed("productgallerytype",
                                      extra: {
                                        "productid": product.id,
                                        "productGalleryTypeListData": product
                                      });
                                },
                                child: Container(
                                    height: MediaQuery.of(context).size.height *
                                        0.190,
                                    width: MediaQuery.of(context).size.width *
                                        0.411,
                                    decoration: BoxDecoration(
                                      color: Color(0xffffE8EDFB),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Center(
                                        child: Image.network(
                                      imageUrl,
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.080,
                                    ))),
                              ),
                              SizedBox(height: 10),
                              Text(product.productType!,
                                  style: GoogleFonts.raleway(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xfff2F52A2)))
                            ],
                          );
                        },
                      );
                    }
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
