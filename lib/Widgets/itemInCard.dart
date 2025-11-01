import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../ui/proDetails.dart';

Widget itemInCard({
  required String Name,
  required String Details,
  required String Number,
  required int Amount,
  required BuildContext context,
  required int id
}) {
  return GestureDetector(
    onTap: (){ Navigator.push(
      context,
      MaterialPageRoute(builder: (BuildContext context) {
        return Prodetails(id: id,);
      }),
    );},
    child: Container(
      width: 250,
      height: 160,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(width: 1, color: Colors.white),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 18.0),
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.4),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(
              Icons.image,
              color: Color(0xff845162),
              size: 40,
            ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(top: 25.0, left: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Name,
                  style: TextStyle(
                    color: Color(0xff150016),
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    letterSpacing: 0.5,
                    fontFamily: 'Georgia',
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  Details,
                  style: TextStyle(
                    color: Color(0xff150016),
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    fontFamily: 'Georgia',
                    letterSpacing: 0.3,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                Text(
                  "$Amount",
                  style: TextStyle(
                    color: Color(0xff150016),
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    fontFamily: 'Georgia',
                  ),
                ),
                Text(
                  "$Number\$",
                  style: TextStyle(
                    color: Color(0xff150016),
                    fontFamily: 'Georgia',
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
