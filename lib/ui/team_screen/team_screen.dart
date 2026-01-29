import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

class TeamScreen extends StatefulWidget {
  const TeamScreen({super.key});

  @override
  State<TeamScreen> createState() => _TeamScreen();
}

class _TeamScreen extends State<TeamScreen> {
  late final PdfControllerPinch _controller;

  @override
  void initState() {
    super.initState();
    _controller = PdfControllerPinch(
      document: PdfDocument.openAsset(
        'assets/pdfs/meet_our_team.pdf',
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
