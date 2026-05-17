import 'package:flutter/material.dart';
import 'package:randomquote/widgets/text.dart';

class ShareCopy extends StatelessWidget {
  const ShareCopy({super.key, required this.text, required this.icon});

  final String text;
  final IconData icon;


  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Icon(icon, color: Color(0xff745a67)),
            Textt(text: text,color: Color(0xff745a67))
          ],
        ),
      ),
    );
  }
}
