import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

class ImageGalleryScreen extends StatefulWidget {
  const ImageGalleryScreen({super.key});

  @override
  State<ImageGalleryScreen> createState() => _ImageGalleryScreen();
}

class _ImageGalleryScreen extends State<ImageGalleryScreen> {
  late final PdfControllerPinch _controller;

  @override
  void initState() {
    super.initState();
    _controller = PdfControllerPinch(
      document: PdfDocument.openAsset(
        'assets/pdfs/image_gallery.pdf',
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use MediaQuery to get available height
    final height = MediaQuery.of(context).size.height -
        kToolbarHeight - // app bar height
        MediaQuery.of(context).padding.top; // status bar height

    return SizedBox(
      width: double.infinity,
      height: height,
      child: PdfViewPinch(
        controller: _controller,
      ),
    );
  }
}
