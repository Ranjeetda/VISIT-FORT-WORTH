import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:pdfx/pdfx.dart';
import '../../../resource/Utils.dart';

class AloftHotelScreen extends StatefulWidget {
  const AloftHotelScreen({Key? key}) : super(key: key);

  @override
  State<AloftHotelScreen> createState() => _AloftHotelScreenState();
}

class _AloftHotelScreenState extends State<AloftHotelScreen> {
  PdfControllerPinch? _pdfController;

  InAppWebViewController? _controller;
  bool _isPdfLoading = true;
  String? _currentPdf;


  final Map<int, List<String>> galleries = {
    1: [
      'assets/gallery/aloft1.jpg',
      'assets/gallery/aloft2.jpg',
      'assets/gallery/aloft3.jpg',
      'assets/gallery/aloft4.jpg',
      'assets/gallery/aloft5.jpg',
      'assets/gallery/aloft6.jpg',
      'assets/gallery/aloft8.jpg',
      'assets/gallery/aloft9.jpg',
      'assets/gallery/aloft10.jpg',
    ],
    2: [
      'assets/gallery/ashton1.jpg',
      'assets/gallery/ashton2.jpg',
      'assets/gallery/ashton3.jpg',
      'assets/gallery/ashton4.jpg',
      'assets/gallery/ashton5.jpg',
      'assets/gallery/ashton6.jpg',
    ],
    3: [
      'assets/gallery/dfw1.jpg',
      'assets/gallery/dfw2.jpg',
      'assets/gallery/dfw3.jpg',
      'assets/gallery/dfw4.jpg',
      'assets/gallery/dfw5.jpg',
      'assets/gallery/dfw6.jpg',
      'assets/gallery/dfw7.jpg',
      'assets/gallery/dfw8.jpg',
      'assets/gallery/dfw9.jpg',
    ],
    4: [
      'assets/gallery/dfw_south1.jpg',
      'assets/gallery/dfw_south2.jpg',
      'assets/gallery/dfw_south3.jpg',
      'assets/gallery/dfw_south4.jpg',
      'assets/gallery/dfw_south5.jpg',
      'assets/gallery/dfw_south6.jpg',
      'assets/gallery/dfw_south7.jpg',
      'assets/gallery/dfw_south8.jpg',
      'assets/gallery/dfw_south9.jpg',
    ],
    5: [
      'assets/gallery/embasssy1.jpg',
      'assets/gallery/embasssy2.jpg',
      'assets/gallery/embasssy3.jpg',
      'assets/gallery/embasssy4.jpg',
      'assets/gallery/embasssy5.jpg',
      'assets/gallery/embasssy6.jpg',
      'assets/gallery/embasssy7.jpg',
      'assets/gallery/embasssy8.jpg',
      'assets/gallery/embasssy9.jpg',
    ],
    6: [
      'assets/gallery/hilton1.jpg',
      'assets/gallery/hilton2.jpg',
      'assets/gallery/hilton3.jpg',
      'assets/gallery/hilton4.jpg',
      'assets/gallery/hilton5.jpg',
      'assets/gallery/hilton6.jpg',
      'assets/gallery/hilton7.jpg',
      'assets/gallery/hilton8.jpg',
      'assets/gallery/hilton9.jpg',
    ],
    7: [
      'assets/gallery/omni1.jpg',
      'assets/gallery/omni2.jpg',
      'assets/gallery/omni3.jpg',
      'assets/gallery/omni4.jpg',
      'assets/gallery/omni5.jpg',
      'assets/gallery/omni6.jpg',
      'assets/gallery/omni7.jpg',
      'assets/gallery/omni8.jpg',
      'assets/gallery/omni9.jpg',
    ],
    8: [
      'assets/gallery/radisson1.jpg',
      'assets/gallery/radisson2.jpg',
      'assets/gallery/radisson3.jpg',
      'assets/gallery/radisson4.jpg',
      'assets/gallery/radisson5.jpg',
      'assets/gallery/radisson6.jpg',
      'assets/gallery/radisson7.jpg',
      'assets/gallery/radisson8.jpg',
      'assets/gallery/radisson9.jpg',
    ],
    9: [
      'assets/gallery/sheraton1.jpg',
      'assets/gallery/sheraton2.jpg',
      'assets/gallery/sheraton3.jpg',
      'assets/gallery/sheraton4.jpg',
      'assets/gallery/sheraton5.jpg',
      'assets/gallery/sheraton6.jpg',
      'assets/gallery/sheraton7.jpg',
      'assets/gallery/sheraton8.jpg',
      'assets/gallery/sheraton9.jpg',
    ],
    10: [
      'assets/gallery/sinclair1.jpg',
      'assets/gallery/sinclair2.jpg',
      'assets/gallery/sinclair3.jpg',
      'assets/gallery/sinclair4.jpg',
      'assets/gallery/sinclair5.jpg',
      'assets/gallery/sinclair6.jpg',
      'assets/gallery/sinclair7.jpg',
      'assets/gallery/sinclair8.jpg',
      'assets/gallery/sinclair9.jpg',
    ],
    11: [
      'assets/gallery/stockyards1.jpg',
      'assets/gallery/stockyards2.jpg',
      'assets/gallery/stockyards3.jpg',
      'assets/gallery/stockyards4.jpg',
      'assets/gallery/stockyards5.jpg',
      'assets/gallery/stockyards6.jpg',
      'assets/gallery/stockyards7.jpg',
      'assets/gallery/stockyards8.jpg',
      'assets/gallery/stockyards9.jpg',
    ],
    12: [
      'assets/gallery/worthington1.jpg',
      'assets/gallery/worthington2.jpg',
      'assets/gallery/worthington3.jpg',
      'assets/gallery/worthington4.jpg',
      'assets/gallery/worthington5.jpg',
      'assets/gallery/worthington6.jpg',
      'assets/gallery/worthington7.jpg',
      'assets/gallery/worthington8.jpg',
      'assets/gallery/worthington9.jpg',
      'assets/gallery/worthington10.jpg',
    ],
    13: [
      'assets/gallery/springhill1.jpg',
      'assets/gallery/springhill2.jpg',
      'assets/gallery/springhill3.jpg',
      'assets/gallery/springhill4.jpg',
      'assets/gallery/springhill5.jpg',
      'assets/gallery/springhill6.jpg',
      'assets/gallery/springhill7.jpg',
      'assets/gallery/springhill8.jpg',
      'assets/gallery/springhill9.jpg',
      'assets/gallery/springhill10.jpg',
    ],
    14: [
      'assets/gallery/drover1.jpg',
      'assets/gallery/drover2.jpg',
      'assets/gallery/drover3.jpg',
      'assets/gallery/drover4.jpg',
      'assets/gallery/drover5.jpg',
      'assets/gallery/drover6.jpg',
      'assets/gallery/drover7.jpg',
      'assets/gallery/drover8.jpg',
      'assets/gallery/drover9.jpg',
    ],
  };

  // ===================== PDF PATHS =====================
  final Map<int, Map<String, String>> pdfs = {
    1: {'pdf': 'assets/pdfs/aloft.pdf'},
    2: {'pdf': 'assets/pdfs/ashton.pdf'},
    3: {'pdf': 'assets/pdfs/dfw_champions.pdf'},
    4: {'pdf': 'assets/pdfs/dfw_champions.pdf'},
    5: {'pdf': 'assets/pdfs/embassy.pdf'},
    6: {'pdf': 'assets/pdfs/hilton.pdf'},
    7: {'pdf': 'assets/pdfs/omni.pdf'},
    8: {'pdf': 'assets/pdfs/radisson.pdf'},
    9: {'pdf': 'assets/pdfs/sheraton.pdf'},
    10: {'pdf': 'assets/pdfs/sinclair.pdf'},
    11: {'pdf': 'assets/pdfs/stockyards.pdf'},
    12: {'pdf': 'assets/pdfs/worthington.pdf'},
    13: {'pdf': 'assets/pdfs/springhill.pdf'},
    14: {'pdf': 'assets/pdfs/drover.pdf'},
  };

  final Map<int, Map<String, String>> plan = {
    1: {'pdf': 'assets/pdfs/aloft_flor_plan.pdf'},
    2: {'pdf': 'assets/pdfs/ashton.pdf'},
    3: {'pdf': 'assets/pdfs/dfw_champions_plan.pdf'},
    4: {'pdf': 'assets/pdfs/dfw_south_plan.pdf'},
    5: {'pdf': 'assets/pdfs/embassy_plan.pdf'},
    6: {'pdf': 'assets/pdfs/hilton_plan.pdf'},
    7: {'pdf': 'assets/pdfs/omni_plan.pdf'},
    8: {'pdf': 'assets/pdfs/radisson.pdf'},
    9: {'pdf': 'assets/pdfs/sheraton.pdf'},
    10: {'pdf': 'assets/pdfs/sinclair_plan.pdf'},
    11: {'pdf': 'assets/pdfs/stockyards_plan.pdf'},
    12: {'pdf': 'assets/pdfs/worthington_plan.pdf'},
    13: {'pdf': 'assets/pdfs/springhill.pdf'},
    14: {'pdf': 'assets/pdfs/drover.pdf'},
  };

  Future<void> _openPdf(String path) async {
    try {
      // If the PDF is already open, do nothing
      if (_currentPdf == path) return;

      // Dispose previous controller if exists
      _pdfController?.dispose();
      _currentPdf = path;

      // Open the new PDF
      _pdfController = PdfControllerPinch(
        document: PdfDocument.openAsset(path), // await added for async
      );
    } catch (e, stackTrace) {
      // Print the exception and stack trace
      print('Failed to open PDF: $e');
      print(stackTrace);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: Utils.selectedTab,
      builder: (_, tab, __) {
        return Container(
          margin: const EdgeInsets.only(bottom: 100),
          child: _buildByTab(tab),
        );
      },
    );
  }

  Widget _buildByTab(String tab) {
    final index = Utils.selectedIndex;

    if (tab == 'gallery' && galleries.containsKey(index)) {
      return _galleryGrid(galleries[index]!);
    }

    if (pdfs.containsKey(index)) {
      if (tab == 'plan') {
        _controller?.clearCache();
        return _pdfView(plan[index]!['pdf']!);
      }
      if (tab == 'pdf') {
        _controller?.clearCache();
        return _pdfView(pdfs[index]!['pdf']!);
      }
    }

    return const Center(child: Text(''));
  }

  Widget _pdfView1(String path) {
    return FutureBuilder(
      future: _openPdf(path),
      builder: (_, __) {
        if (_pdfController == null) {
          return const Center(
            child: Text('PDF Load Failed', style: TextStyle(color: Colors.red)),
          );
        }
        final height =
            MediaQuery.of(context).size.height -
            kToolbarHeight -
            MediaQuery.of(context).padding.top;

        return SizedBox(
          width: double.infinity,
          height: height,
          child: PdfViewPinch(controller: _pdfController!),
        );
      },
    );
  }


  Widget _pdfView(String assetPath) {
    debugPrint("PDF PATH ======> $assetPath");

    final height =
        MediaQuery.of(context).size.height -
            kToolbarHeight -
            MediaQuery.of(context).padding.top;

    // 🔁 If PDF path changes, reload it
    if (_currentPdf != assetPath && _controller != null) {
      _currentPdf = assetPath;
      _isPdfLoading = true;

      _controller!
          .loadFile(assetFilePath: assetPath)
          .catchError((e) {
        debugPrint("LOAD ERROR: $e");
      });
    }

    return SizedBox(
      width: double.infinity,
      height: height,
      child: Stack(
        children: [
          InAppWebView(
            initialSettings: InAppWebViewSettings(
              javaScriptEnabled: true,
              allowsInlineMediaPlayback: true,
              allowFileAccessFromFileURLs: true,
              allowUniversalAccessFromFileURLs: true,
            ),
            onWebViewCreated: (controller) async {
              _controller = controller;
              _currentPdf = assetPath;
              _isPdfLoading = true;

              await controller.loadFile(
                assetFilePath: assetPath,
              );
            },
            onLoadStart: (controller, url) {
              setState(() => _isPdfLoading = true);
            },
            onLoadStop: (controller, url) {
              setState(() => _isPdfLoading = false);
            },
            onLoadError: (controller, url, code, message) {
              setState(() => _isPdfLoading = false);
              debugPrint("LOAD ERROR: $code $message");
            },
          ),

          // ⏳ Loader overlay
          if (_isPdfLoading)
            const Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }





  Widget _galleryGrid(List<String> images) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: images.length,
      itemBuilder: (_, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(images[index], fit: BoxFit.cover),
        );
      },
    );
  }

  @override
  void dispose() {
    _pdfController?.dispose();
    super.dispose();
  }
}
