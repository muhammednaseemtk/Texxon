import 'package:flutter/material.dart';

class ReportHeader extends StatelessWidget {
  final String title;

  const ReportHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      color:  Color(0xFFF2F2F2), 
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
               Icon(Icons.calendar_today, size: 18, color: Colors.black87),
               SizedBox(width: 8),
              Text(
                title,
                style:  TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
               SizedBox(width: 4),
               Icon(Icons.keyboard_arrow_down, size: 18),
            ],
          ),

          
          Row(
            children:  [
              Text(
                "Download",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 4),
              Icon(Icons.download, size: 18, color: Colors.blue),
            ],
          ),
        ],
      ),
    );
  }
}