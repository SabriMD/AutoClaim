import 'package:flutter/material.dart';

class InsurerNotificationsScreen extends StatelessWidget {
  const InsurerNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: const Color(0xFF004AAD),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: ListView(
          children: [
            _notificationTile('Acceptation de prise en charge', 'Email envoyé à l’assuré', 'Ilot 14/04/2026'),
            _notificationTile('Demande de documents', 'Email envoyé pour complément', '17/04/2026'),
            _notificationTile('Montant indemnité', 'SMS envoyé au bénéficiaire', '18/04/2026'),
            _notificationTile('Paiement déclenché', 'Virement en cours', '19/04/2026'),
          ],
        ),
      ),
    );
  }

  Widget _notificationTile(String title, String subtitle, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(13), blurRadius: 16, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(subtitle, style: const TextStyle(color: Color(0xFF475569))),
          const SizedBox(height: 8),
          Text(date, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
        ],
      ),
    );
  }
}
