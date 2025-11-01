import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget _buildGridItem(IconData icon, String label) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16.0),
      border: Border.all(
        color: Color(0xff150016),
        width: 1.0,
      ),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xff845162),
          ),
          padding: const EdgeInsets.all(12.0),
          child: Icon(
            icon,
            color: Color(0xffE3B6B1),
            size: 28,
          ),
        ),
        const SizedBox(height: 8.0),
        Text(
          label,
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 15.0,
          ),
        ),
      ],
    ),
  );}
