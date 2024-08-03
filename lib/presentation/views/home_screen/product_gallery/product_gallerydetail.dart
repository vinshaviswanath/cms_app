import 'package:cms/presentation/logic/product_gallery_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:html/parser.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../../../core/constants/contants.dart';

class ProductGalleryDetail extends StatefulWidget {
  final int productid;

  const ProductGalleryDetail({super.key, required this.productid});

  @override
  State<ProductGalleryDetail> createState() => _ProductGalleryDetailState();
}

class _ProductGalleryDetailState extends State<ProductGalleryDetail> {
  WebViewController? webController;
  YoutubePlayerController? _controller;
  bool videoExpand = false;
  bool brochureExpand = false;

  late String productDesc;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductGalleryProvider>(context, listen: false)
          .productGalleryDetail(widget.productid);
      fetchProductDetails();
    });
  }

  Future<void> fetchProductDetails() async {
    try {
      await Provider.of<ProductGalleryProvider>(context, listen: false)
          .productGalleryDetail(widget.productid);

      final productDetail =
          Provider.of<ProductGalleryProvider>(context, listen: false)
              .ProductDetail;

      if (productDetail != null &&
          productDetail.data != null &&
          productDetail.data!.isNotEmpty) {
        final details = productDetail.data![0];
        productDesc = details.productDesc ?? "";
        final videoUrl = details.productVideo!;
        final videoId = extractVideoId(videoUrl);
        webView(productDesc!);
        videoController(videoId);
      }
    } catch (e) {
      print('Error fetching product details: $e');
    }
  }

  void webView(String productDesc) {
    final html =
        "<html><head> <meta name='viewport' content='width=device-width, initial-scale=1.0'></head><body>" +
            productDesc +
            "</body></html>";
    webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.disabled)
      ..loadHtmlString(html);
  }

  void videoController(String videoId) {
    _controller = YoutubePlayerController(
      initialVideoId: videoId,
      flags: YoutubePlayerFlags(
        autoPlay: true,
        controlsVisibleAtStart: true,
        mute: false,
      ),
    );
  }

  String extractVideoId(String url) {
    final regex = RegExp(r'embed\/([a-zA-Z0-9_-]+)');
    final match = regex.firstMatch(url);
    return match?.group(1) ?? '';
  }

  Future<void> shareOnWhatsApp(String description) async {
    // Parse the HTML content
    final document = parse(description);
    final plainText = parse(document.body!.text).documentElement!.text;

    final text = 'Check out this product:\n\n$plainText';
    Share.share(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFFF2F5FC),
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          title: Consumer<ProductGalleryProvider>(
            builder: (context, productProvider, child) {
              final productDetail = productProvider.ProductDetail;
              if (productDetail == null ||
                  productDetail.data == null ||
                  productDetail.data!.isEmpty) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }
              final details = productDetail.data![0];
              return Text(
                details.product!,
              );
            },
          ),
          //toolbarHeight: 80,
          backgroundColor: Color(0xFFF2F5FC),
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
        body: SingleChildScrollView(
          child: Column(
            children: [
              Stack(alignment: Alignment.topCenter, children: [
                Container(
                  margin: EdgeInsets.only(top: 60),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(28),
                        topRight: Radius.circular(28)),
                  ),
                  //   height: MediaQuery.of(context).size.height * 0.800,
                  //     width: double.infinity,
                  child: SingleChildScrollView(
                    //   physics: NeverScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        SizedBox(
                            height: MediaQuery.of(context).size.height * 0.065),
                        Divider(
                            indent: 21,
                            endIndent: 21,
                            color: Color(0xffffEAEAEA)),
                        SizedBox(
                            height: MediaQuery.of(context).size.height * 0.02),
                        Stack(children: [
                          Visibility(
                              visible: videoExpand,
                              child: Container(
                                child: SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 78,
                                      ),
                                      Container(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.75,
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.18,
                                          child: _controller != null
                                              ? YoutubePlayer(
                                                  controller: _controller!,
                                                )
                                              : SizedBox()),
                                    ],
                                  ),
                                ),
                                decoration: BoxDecoration(
                                    color: Color(0xFFF3F4F7),
                                    borderRadius: BorderRadius.circular(13)),
                                width: MediaQuery.of(context).size.width * 0.90,
                                height:
                                    MediaQuery.of(context).size.height * 0.30,
                              )),
                          Container(
                            decoration: BoxDecoration(
                                color: Color(0xfff2F52A2),
                                borderRadius: BorderRadius.circular(14)),
                            height: MediaQuery.of(context).size.height * 0.060,
                            width: MediaQuery.of(context).size.width * 0.90,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 20),
                                  child: Text(
                                    "Watch Video",
                                    style: GoogleFonts.raleway(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white),
                                  ),
                                ),
                                IconButton(
                                    onPressed: () {
                                      setState(() {
                                        videoExpand = !videoExpand;
                                      });
                                    },
                                    icon: Icon(
                                      videoExpand
                                          ? Icons.keyboard_arrow_up_sharp
                                          : Icons.keyboard_arrow_down_sharp,
                                      color: Colors.white,
                                      size: 16,
                                    ))
                              ],
                            ),
                          ),
                        ]),
                        SizedBox(
                            height: MediaQuery.of(context).size.height * 0.02),
                        Container(
                          decoration: BoxDecoration(
                              color: Color(0xfff2F52A2),
                              borderRadius: BorderRadius.circular(13)),
                          height: MediaQuery.of(context).size.height * 0.060,
                          width: MediaQuery.of(context).size.width * 0.90,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 20),
                                child: Text(
                                  "Brochure",
                                  style: GoogleFonts.raleway(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                              ),
                              IconButton(
                                  onPressed: () {
                                    setState(() {
                                      brochureExpand = !brochureExpand;
                                    });
                                  },
                                  icon: Icon(
                                    brochureExpand
                                        ? Icons.keyboard_arrow_up_sharp
                                        : Icons.keyboard_arrow_down_sharp,
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                    size: 16,
                                  ))
                            ],
                          ),
                        ),
                        SizedBox(
                            height: MediaQuery.of(context).size.height * 0.02),
                        Consumer<ProductGalleryProvider>(
                          builder: (context, productProvider, child) {
                            final productDetail = productProvider.ProductDetail;
                            if (productDetail == null ||
                                productDetail.data == null ||
                                productDetail.data!.isEmpty) {
                              return Center(
                                child: CircularProgressIndicator(),
                              );
                            }

                            final details = productDetail.data![0];
                            final imageUrl =
                                "${Urls.ProductImageUrl}${details.productBroucher}";
                            // final productDesc = details.productDesc;

                            return Column(
                              children: [
                                Visibility(
                                  visible: brochureExpand,
                                  child: Container(
                                    width: MediaQuery.of(context).size.width *
                                        0.90,
                                    child: Image.network(imageUrl),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    width: double.infinity,
                                    height: MediaQuery.of(context).size.height *
                                        0.360,
                                    child: webController != null
                                        ? WebViewWidget(
                                            controller: webController!)
                                        : SizedBox(),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        Container(
                          decoration: BoxDecoration(
                              color: Color(0xfff2F52A2),
                              borderRadius: BorderRadius.circular(13)),
                          height: MediaQuery.of(context).size.height * 0.065,
                          width: MediaQuery.of(context).size.width * 0.50,
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 20),
                                  child: Text(
                                    "Share",
                                    style: GoogleFonts.raleway(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    final productDetail =
                                        Provider.of<ProductGalleryProvider>(
                                                context,
                                                listen: false)
                                            .ProductDetail;
                                    if (productDetail != null &&
                                        productDetail.data != null &&
                                        productDetail.data!.isNotEmpty) {
                                      final details = productDetail.data![0];
                                      final imageUrl =
                                          "${Urls.ProductImageUrl}${details.productBroucher}";
                                      final productDesc =
                                          details.productDesc ?? "";
                                      shareOnWhatsApp(productDesc);
                                    }
                                  },
                                  icon: Icon(
                                    Icons.share,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        Container(
                          height: 5,
                        )
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 5,
                  child: Container(
                    child: Consumer<ProductGalleryProvider>(
                        builder: (context, productProvider, child) {
                      final productDetail = productProvider.ProductDetail;
                      if (productDetail == null ||
                          productDetail.data == null ||
                          productDetail.data!.isEmpty) {
                        return Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      final details = productDetail.data![0];
                      final imageUrl =
                          "${Urls.ProductImageUrl}${details.productLogo}";
                      return Center(
                          child:
                              Image.network(imageUrl, height: 60, width: 60));
                    }),
                    height: MediaQuery.of(context).size.height * 0.113,
                    width: MediaQuery.of(context).size.width * 0.241,
                    decoration: BoxDecoration(
                        color: Color(0xFFA2BAFF),
                        borderRadius: BorderRadius.circular(18)),
                  ),
                ),
              ])
            ],
          ),
        ));
  }
}
