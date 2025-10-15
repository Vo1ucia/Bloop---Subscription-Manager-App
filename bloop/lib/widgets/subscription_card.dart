import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SubscriptionCard extends StatelessWidget {
  final String title;
  final String date;
  final String price;
  final String total;
  final Color color;
  final int members;

  const SubscriptionCard({
    super.key,
    required this.title,
    required this.date,
    required this.price,
    required this.total,
    required this.color,
    required this.members,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.15),
          child: Icon(Icons.subscriptions, color: color),
        ),
        title: Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        subtitle: Text("👥 $members membres • $date", style: GoogleFonts.poppins(fontSize: 13)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(price, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15)),
            Text("/$total", style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
