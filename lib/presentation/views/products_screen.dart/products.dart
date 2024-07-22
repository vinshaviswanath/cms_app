import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/data_sources/products_datasource.dart';
import 'package:cms/data/models/product_model.dart';
import 'package:cms/presentation/views/create_Lead_screen/create_lead.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductsPage extends StatefulWidget {
  final int productTypeId;

  ProductsPage({required this.productTypeId});

  @override
  _ProductsPageState createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final ApiServices apiService = ApiServices();
  String productTypeName = "";
  void initState() {
    super.initState();
    _fetchProductTypeName();
  }

  void _fetchProductTypeName() async {
    final productTypes = await apiService.fetchProductTypes();
    final productType =
        productTypes.firstWhere((type) => type?.id == widget.productTypeId);
    setState(() {
      productTypeName = productType?.productType ?? "Products";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF2F5FC),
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
                )),
            Center(
              child: Text(
                productTypeName,
                style: GoogleFonts.raleway(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3D3E8A),
                ),
              ),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: FutureBuilder<List<ProductDtos?>>(
                  future: apiService.fetchProducts(widget.productTypeId),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(child: Text('No products found'));
                    }

                    final products = snapshot.data!;
                    return ListView.builder(
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return Padding(
                          padding: const EdgeInsets.all(10.0),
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
                                    product?.productName?.substring(0, 1) ??
                                        '!',
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 8,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product?.productName ?? "",
                                    style: GoogleFonts.raleway(
                                      color: Color(0xFF2F52A2),
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    product?.description ?? '',
                                    style: GoogleFonts.raleway(
                                      color: Color(0XFFF98A6BE),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                              Spacer(),
                              CircleAvatar(
                                backgroundColor: Color(0xFFD1D1D1),
                                radius: 14,
                                child: Center(
                                  child: IconButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => CreateLead(
                                            productTypeId: widget.productTypeId,
                                            productTypeName: productTypeName,
                                            productName:
                                                product?.productName ?? '',
                                          ),
                                        ),
                                      );
                                    },
                                    color: Colors.white,
                                    icon: Icon(
                                      Icons.arrow_forward_ios,
                                      size: 11,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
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
