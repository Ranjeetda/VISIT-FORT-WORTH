import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

class ConventionCenterScreen extends StatefulWidget {
  const ConventionCenterScreen({super.key});

  @override
  State<ConventionCenterScreen> createState() => _ConventionCenterScreen();
}

class _ConventionCenterScreen extends State<ConventionCenterScreen> {
  late final PdfControllerPinch _controller;

  @override
  void initState() {
    super.initState();
    _controller = PdfControllerPinch(
      document: PdfDocument.openAsset(
        'assets/pdfs/convention_center.pdf',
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
