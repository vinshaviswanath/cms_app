import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/data_sources/products_datasource.dart';
import 'package:cms/data/models/product_type_model.dart';
import 'package:cms/presentation/views/products_screen.dart/products.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductTypesPage extends StatefulWidget {
  @override
  State<ProductTypesPage> createState() => _ProductTypesPageState();
}

class _ProductTypesPageState extends State<ProductTypesPage> {
  final ApiServices apiService = ApiServices();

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
            SizedBox(
              width: 50,
            ),
            Text(
              "Product Types",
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
                child: FutureBuilder<List<ProductTypeDtos?>>(
                  future: apiService.fetchProductTypes(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(child: Text('No product types found'));
                    }

                    final productTypes = snapshot.data!;
                    return ListView.builder(
                      itemCount: productTypes.length,
                      itemBuilder: (context, index) {
                        final productType = productTypes[index];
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
                                    productType?.productType?.substring(0, 1) ??
                                        '!',
                                    style: GoogleFonts.raleway(
                                      fontSize: 20,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    productType?.productType ?? '',
                                    style: GoogleFonts.raleway(
                                      color: Color(0xFF2F52A2),
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    productType?.descr ?? '',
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
                                          builder: (context) => ProductsPage(
                                            productTypeId: productType?.id ?? 0,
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
