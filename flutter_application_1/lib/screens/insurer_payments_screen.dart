import 'package:flutter/material.dart';

class InsurerPaymentsScreen extends StatefulWidget {
  const InsurerPaymentsScreen({super.key});

  @override
  State<InsurerPaymentsScreen> createState() => _InsurerPaymentsScreenState();
}

class _InsurerPaymentsScreenState extends State<InsurerPaymentsScreen> {
  String selectedTab = 'Indemnités';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paiements'),
        backgroundColor: const Color(0xFF004AAD),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ToggleButtons(
              borderRadius: BorderRadius.circular(14),
              isSelected: ['Indemnités', 'Remboursements', 'Garages'].map((item) => item == selectedTab).toList(),
              onPressed: (index) {
                setState(() => selectedTab = ['Indemnités', 'Remboursements', 'Garages'][index]);
              },
              children: const [
                Padding(padding: EdgeInsets.symmetric(horizontal: 18), child: Text('Indemnités')),
                Padding(padding: EdgeInsets.symmetric(horizontal: 18), child: Text('Remboursements')),
                Padding(padding: EdgeInsets.symmetric(horizontal: 18), child: Text('Garages')),
              ],
            ),
            const SizedBox(height: 24),
            Expanded(
              child: selectedTab == 'Indemnités'
                  ? _paymentCard('Dossier 1245', 'Montant calculé 3 200 €', 'Plafond 4 000 €, franchise 250 €')
                  : selectedTab == 'Remboursements'
                      ? _paymentCard('Remboursement frais médicaux', 'Montant 1 150 €', 'Validation en attente')
                      : _paymentCard('Paiement garage', 'Montant 2 600 €', 'Facture validée'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentCard(String title, String line1, String line2) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(line1, style: const TextStyle(color: Color(0xFF475569))),
          const SizedBox(height: 8),
          Text(line2, style: const TextStyle(color: Color(0xFF475569))),
          const SizedBox(height: 16),
          Row(
            children: [
              ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF004AAD)), child: const Text('Valider')),
              const SizedBox(width: 10),
              OutlinedButton(onPressed: () {}, child: const Text('Contrôler')),
            ],
          ),
        ],
      ),
    );
  }
}
