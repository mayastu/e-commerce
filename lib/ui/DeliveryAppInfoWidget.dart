import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../generated/l10n.dart';

class DeliveryAppInfoWidget extends StatefulWidget {
  @override
  _DeliveryAppInfoWidgetState createState() => _DeliveryAppInfoWidgetState();
}

class _DeliveryAppInfoWidgetState extends State<DeliveryAppInfoWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE3B6B1),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Color(0xffE3B6B1),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFeatureCard(
                icon: Icons.search,
                title: S.of(context).info1,
                description:S.of(context).info2,
                color: Color(0xff150016),
              ),
              SizedBox(height: 16),
              _buildFeatureCard(
                icon: Icons.favorite,
                title: S.of(context).info3,
                description:
                S.of(context).info4,
                color: Color(0xFF29104A),
              ),
              SizedBox(height: 16),
              _buildFeatureCard(
                icon: Icons.language,
                title: S.of(context).info5,
                description:
                S.of(context).info6,
                color: Color(0xFF522C5D),
              ),
              SizedBox(height: 16),
              _buildFeatureCard(
                icon: Icons.shopping_cart,
                title: S.of(context).info7,
                description:
                S.of(context).info8,
                color: Color(0xFF845162),
              ),
              SizedBox(height: 16),
              _buildFeatureCard(
                icon: Icons.edit,
                title: S.of(context).info9,
                description:
                S.of(context).info10,
                color: Color(0xFFB69A8F),
              ),
              SizedBox(height: 16),
              _buildFeatureCard(
                icon: Icons.notifications,
                title: S.of(context).info11,
                description:
                S.of(context).info12,
                color: Color(0xFF8C6B58),
              ),
              SizedBox(height: 16),
              _buildFeatureCard(
                icon: Icons.payment,
                title: S.of(context).info13,
                description:S.of(context).info14,
                color: Color(0xFF6A4A3C),
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 36,
            color: Colors.white,
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: isArabic()?20:18,
                    fontFamily: 'Georgia',
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: isArabic()?16:14,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,

                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

bool isArabic(){
  return Intl.getCurrentLocale() == 'ar';
}
