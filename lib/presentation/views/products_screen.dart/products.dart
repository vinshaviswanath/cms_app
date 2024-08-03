import 'package:cms/presentation/logic/product_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/contants.dart';
import '../create_Lead_screen/create_lead.dart';

class ProductsPage extends StatefulWidget {
  final int productTypeId;

  final String productTypeName;

  ProductsPage({
    required this.productTypeId,
    required this.productTypeName,
  });

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductProvider>(context, listen: false)
          .fetchProducts(widget.productTypeId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFF2F5FC),
        title: Row(
          children: [
            IconButton(
              onPressed: () {
                context.pop();
              },
              icon: Icon(
                Icons.arrow_back,
                color: Color(0xFF3D3E8A),
              ),
            ),
            SizedBox(width: 50),
            Text(
              widget.productTypeName,
              style: GoogleFonts.raleway(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3D3E8A),
              ),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(28),
                topRight: Radius.circular(28),
              ),
            ),
            child: Consumer<ProductProvider>(
              builder: (context, productProvider, child) {
                final products = productProvider.products?.data;
                if (products != null) {
                  return ListView.builder(
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return Padding(
                        padding: const EdgeInsets.only(left: 16, top: 5),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => CreateLead(
                                      productTypeName: widget.productTypeName,
                                      productName: product.productName!,
                                      productTypeid: product.productTypeId!,
                                      productid: product.Id!,
                                    ),
                                  ),
                                );
                              },
                              child: Row(
                                children: [
                                  Container(
                                    width: 55,
                                    height: 55,
                                    decoration: BoxDecoration(
                                      color: containerColors[
                                          index % containerColors.length],
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Center(
                                      child: Text(
                                        product.productName!.isNotEmpty
                                            ? product.productName!
                                                .substring(0, 1)
                                            : '!',
                                        style: TextStyle(
                                          fontSize: 20,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Expanded(
                                      child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(product.productName!),
                                          Spacer(),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                right: 15, top: 5),
                                            child: CircleAvatar(
                                              backgroundColor:
                                                  Color(0xFFFD1D1D1),
                                              radius: 12,
                                              child: Icon(
                                                Icons.arrow_forward_ios,
                                                color: Theme.of(context)
                                                    .iconTheme
                                                    .copyWith(
                                                        color: Colors.white)
                                                    .color,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        product.description!,
                                        style: TextStyle(
                                            color: Color(0xffff98A6BE),
                                            fontSize: 11),
                                      ),
                                    ],
                                  )),
                                ],
                              ),
                            ),
                            Divider(
                              endIndent: 10,
                              thickness: 0.5,
                              color: Color(0xFFFD1D1D1),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                } else {
                  return Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
