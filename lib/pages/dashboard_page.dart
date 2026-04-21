import 'package:flutter/material.dart';
import '../widgets/info_card.dart';
import '../widgets/roll_number_banner.dart';

class DashboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          RollNumberBanner(),

          InfoCard(title: "Users", value: "120"),
          SizedBox(height: 10),
          InfoCard(title: "Revenue", value: "₹5000"),
        ],
      ),
    );
  }
}