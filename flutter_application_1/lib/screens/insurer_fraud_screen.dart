import 'package:flutter/material.dart';

class InsurerFraudScreen extends StatelessWidget {
  const InsurerFraudScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fraude'),
        backgroundColor: const Color(0xFF004AAD),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Scoring automatique', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            _fraudMetric('Incohérences détectées', '12', Colors.orange),
            const SizedBox(height: 12),
            _fraudMetric('Répétitions de sinistres', '4', Colors.red),
            const SizedBox(height: 24),
            const Text('Dossiers sous vérification', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _fraudCard('Dossier 2233', 'Élevé', 'Paiement bloqué, examen en cours'),
            _fraudCard('Dossier 1187', 'Moyen', 'Vérification complémentaire demandée'),
          ],
        ),
      ),
    );
  }

  Widget _fraudMetric(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(13), blurRadius: 16, offset: const Offset(0, 8)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  Widget _fraudCard(String title, String rating, String description) {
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
          Row(
            children: [
              Chip(label: Text(rating, style: const TextStyle(color: Colors.white)), backgroundColor: Colors.red),
              const SizedBox(width: 10),
              Expanded(child: Text(description, style: const TextStyle(color: Color(0xFF475569)))),
            ],
          ),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF004AAD)), child: const Text('Bloquer paiement')),
        ],
      ),
    );
  }
}
