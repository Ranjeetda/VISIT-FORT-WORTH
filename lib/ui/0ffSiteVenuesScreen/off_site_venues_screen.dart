import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

class OffSiteVenuesScreen extends StatefulWidget {
  const OffSiteVenuesScreen({super.key});

  @override
  State<OffSiteVenuesScreen> createState() => _OffSiteVenuesScreenState();
}

class _OffSiteVenuesScreenState extends State<OffSiteVenuesScreen> {
  late final PdfControllerPinch _controller;

  @override
  void initState() {
    super.initState();
    _controller = PdfControllerPinch(
      document: PdfDocument.openAsset(
        'assets/pdfs/offsite_venues.pdf',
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
