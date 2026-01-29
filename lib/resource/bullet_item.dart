import 'package:flutter/material.dart';

class BulletItem extends StatefulWidget {
  final String text;
  const BulletItem(this.text);

  @override
  State<BulletItem> createState() => _BulletItem();
}

class _BulletItem extends State<BulletItem> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// RED DOT
          Container(
            margin: const EdgeInsets.only(top: 6),
            height: 8,
            width: 8,
            decoration: const BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
          ),

          const SizedBox(width: 12),

          /// TEXT
          Expanded(
            child: Text(
              widget.text,
              style: const TextStyle(
                fontSize: 15,
                fontStyle: FontStyle.normal,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
