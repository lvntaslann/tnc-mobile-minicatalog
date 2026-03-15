import 'package:flutter/material.dart';

class InfoBox extends StatelessWidget {
  const InfoBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.info_outline,
            size: 18,
            color: Color(0xFF8E8E8E),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Lorem Ipsum is simply dummy text of the printing.',
              style: TextStyle(
                fontSize: 12.5,
                color: Color(0xFF8E8E8E),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}