
import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

class GroupActivitiesScreen extends StatefulWidget {
  const GroupActivitiesScreen({super.key});

  @override
  State<GroupActivitiesScreen> createState() => _GroupActivitiesScreen();
}

class _GroupActivitiesScreen extends State<GroupActivitiesScreen> {
  late final PdfControllerPinch _controller;

  @override
  void initState() {
    super.initState();
    _controller = PdfControllerPinch(
      document: PdfDocument.openAsset(
        'assets/pdfs/group_activities.pdf',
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
