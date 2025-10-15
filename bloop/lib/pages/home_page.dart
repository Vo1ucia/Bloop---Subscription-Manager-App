import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/subscription_card.dart';
import '../widgets/group_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6FF),
      body: Stack(
        children: [
          // 🌈 Dégradé supérieur
          Container(
            height: 260,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF8A3FFC), Color(0xFFB24592)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
          ),

          // 📄 Contenu principal
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 👋 Header
                  Text(
                    "Bonjour, Alex 👋",
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Gérez vos abonnements simplement",
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 22),

                  // 💰 Cartes financières
                  Row(
                    children: [
                      Expanded(
                        child: _dataCard(
                          title: "Coût mensuel",
                          value: "17.81€",
                          subtitle: "Sur 3 abonnements",
                          icon: Icons.account_balance_wallet_outlined,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _dataCard(
                          title: "Économies",
                          value: "18.66€",
                          subtitle: "Ce mois-ci",
                          icon: Icons.trending_up,
                          valueColor: Colors.greenAccent,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // ➕ Boutons d’action
                  Row(
                    children: [
                      Expanded(
                        child: _actionButton(
                          icon: Icons.add,
                          label: "Nouvel abonnement",
                          color: const Color(0xFF8A3FFC),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _actionButton(
                          icon: Icons.group_add,
                          label: "Créer un groupe",
                          color: const Color(0xFFEF5DA8),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // 📅 Prochains paiements
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      "Prochains paiements",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),

                  const SubscriptionCard(
                    title: "Netflix",
                    date: "2025-10-20",
                    price: "5.99€",
                    total: "17.99€",
                    color: Colors.red,
                    members: 3,
                  ),
                  const SizedBox(height: 10),
                  const SubscriptionCard(
                    title: "Spotify",
                    date: "2025-10-18",
                    price: "3.33€",
                    total: "9.99€",
                    color: Colors.green,
                    members: 3,
                  ),

                  const SizedBox(height: 28),

                  // 👥 Groupes
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      "Mes groupes",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),

                  const GroupCard(
                    name: "Coloc Appart 🏡",
                    members: 4,
                    subscriptions: 3,
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),

      // 🧭 Barre de navigation
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        height: 65,
        elevation: 0,
        indicatorColor: const Color(0xFF8A3FFC).withOpacity(0.1),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: "Accueil"),
          NavigationDestination(icon: Icon(Icons.subscriptions_outlined), label: "Abonnements"),
          NavigationDestination(icon: Icon(Icons.group_outlined), label: "Groupes"),
          NavigationDestination(icon: Icon(Icons.person_outline), label: "Profil"),
        ],
        selectedIndex: 0,
      ),
    );
  }

  // 🧾 Carte d’infos financières
  Widget _dataCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    Color valueColor = Colors.white,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white70, size: 20),
          const SizedBox(height: 6),
          Text(title, style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.poppins(
              color: valueColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(subtitle, style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }

  // ➕ Bouton principal
  // ➕ Bouton principal
  Widget _actionButton({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: Icon(icon, color: color),
        label: Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.black87,
            fontWeight: FontWeight.w500,
            fontSize: 13,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    );
  }
}
