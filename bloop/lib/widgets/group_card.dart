import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GroupCard extends StatelessWidget {
  final String name;
  final int members;
  final int subscriptions;

  const GroupCard({
    super.key,
    required this.name,
    required this.members,
    required this.subscriptions,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFF7B5CF5),
          child: Icon(Icons.group, color: Colors.white),
        ),
        title: Text(name, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        subtitle: Text(
          "$members membres • $subscriptions abonnements",
          style: GoogleFonts.poppins(fontSize: 13),
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
