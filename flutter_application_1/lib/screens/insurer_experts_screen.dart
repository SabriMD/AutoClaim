import 'package:flutter/material.dart';

class InsurerExpertsScreen extends StatelessWidget {
  const InsurerExpertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Experts'),
        backgroundColor: const Color(0xFF004AAD),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Experts internes / externes', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: [
                  _expertCard('Mme. Lefèvre', 'Expert automobile', 'Rapport 12/04/2026'),
                  _expertCard('M. Moreau', 'Expert bâtiment', 'Rapport 08/04/2026'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _expertCard(String name, String specialization, String lastReport) {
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
          Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(specialization, style: const TextStyle(color: Color(0xFF475569))),
          const SizedBox(height: 6),
          Text('Dernier rapport : $lastReport', style: const TextStyle(color: Color(0xFF64748B))),
          const SizedBox(height: 12),
          Row(
            children: [
              ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF004AAD)), child: const Text('Voir rapport')),
              const SizedBox(width: 10),
              OutlinedButton(onPressed: () {}, child: const Text('Réassigner')),
            ],
          ),
        ],
      ),
    );
  }
}
