import 'package:cms/presentation/logic/product_gallery_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/contants.dart';
import '../../../../data/models/data/product_typelist_data.dart';

class ProductGalleryType extends StatefulWidget {
  final int productid;
  final ProductTypeListData productTypeListData;

  const ProductGalleryType(
      {super.key, required this.productid, required this.productTypeListData});

  @override
  State<ProductGalleryType> createState() => _ProductGalleryTypeState();
}

class _ProductGalleryTypeState extends State<ProductGalleryType> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<ProductGalleryProvider>()
          .productGalleryType(widget.productid);
    });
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
              widget.productTypeListData.productType ?? "",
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
                color: Theme.of(context).colorScheme.onPrimary,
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
                    final viewProduct = productProvider.productList?.data;

                    if (viewProduct != null) {
                      return GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          //crossAxisSpacing: 0, // Space between columns
                          //   mainAxisSpacing: 20, // Space between rows
                          childAspectRatio:
                              0.8, // Adjust aspect ratio to fit content
                        ),
                        itemCount: viewProduct.length,
                        itemBuilder: (context, index) {
                          final product = viewProduct[index];
                          final imageUrl =
                              "${Urls.ProductImageUrl}${product.productLogo}";
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  context.pushNamed("productgallerydetail",
                                      extra: {"productid": product.id});
                                },
                                child: Container(
                                    height: MediaQuery.of(context).size.height *
                                        0.190,
                                    width: MediaQuery.of(context).size.width *
                                        0.411,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFE8EDFB),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Center(
                                        child: productProvider.isLoading
                                            ? CircularProgressIndicator()
                                            : Image.network(
                                                imageUrl,
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.090,
                                              ))),
                              ),
                              SizedBox(height: 10),
                              productProvider.isLoading
                                  ? SizedBox()
                                  : Text(product.product ?? "",
                                      style: GoogleFonts.raleway(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xfff2F52A2)))
                            ],
                          );
                        },
                      );
                    }
                    return Center(child: CircularProgressIndicator());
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
