import 'package:flutter/material.dart';

class InsurerContractScreen extends StatelessWidget {
  const InsurerContractScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vérifier le contrat'),
        backgroundColor: const Color(0xFF004AAD),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Rechercher un contrat', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Numéro de contrat / sinistre',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xFFF4F8FF),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Détails du contrat', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _detailCard('Garanties', 'Tierce, bris de glace, vol, incendie'),
            const SizedBox(height: 12),
            _detailCard('Plafonds', '50 000 € par sinistre'),
            const SizedBox(height: 12),
            _detailCard('Franchise', '250 €'),
            const SizedBox(height: 12),
            _detailCard('Période de validité', '01/01/2026 - 31/12/2026'),
            const SizedBox(height: 12),
            _detailCard('Exclusions', 'Dommages volontaires, course de rue'),
          ],
        ),
      ),
    );
  }

  Widget _detailCard(String title, String content) {
    return Container(
      width: double.infinity,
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
          Text(content, style: const TextStyle(color: Color(0xFF475569))),
        ],
      ),
    );
  }
}
