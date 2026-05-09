import 'package:flutter/material.dart';

class InsurerDeclarationsScreen extends StatefulWidget {
  const InsurerDeclarationsScreen({super.key});

  @override
  State<InsurerDeclarationsScreen> createState() => _InsurerDeclarationsScreenState();
}

class _InsurerDeclarationsScreenState extends State<InsurerDeclarationsScreen> {
  String selectedFilter = 'En attente';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Déclarations de sinistres'),
        backgroundColor: const Color(0xFF004AAD),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 10,
              children: ['En attente', 'Expertisé', 'Indemnisé'].map((filter) {
                final bool selected = filter == selectedFilter;
                return ChoiceChip(
                  label: Text(filter),
                  selected: selected,
                  selectedColor: const Color(0xFF004AAD),
                  labelStyle: TextStyle(color: selected ? Colors.white : const Color(0xFF004AAD)),
                  backgroundColor: const Color(0xFFF4F8FF),
                  onSelected: (_) => setState(() => selectedFilter = filter),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: [
                  _declarationCard(
                    title: 'Accident véhicule léger',
                    status: selectedFilter,
                    date: '12/04/2026',
                    location: 'Lyon',
                    circumstances: 'Collision arrière sur autoroute',
                  ),
                  _declarationCard(
                    title: 'Bris de glace',
                    status: selectedFilter,
                    date: '05/04/2026',
                    location: 'Paris',
                    circumstances: 'Caillou sur pare-brise',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _declarationCard({required String title, required String status, required String date, required String location, required String circumstances}) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Chip(
                label: Text(status, style: const TextStyle(color: Colors.white)),
                backgroundColor: const Color(0xFF004AAD),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text('Date : $date', style: const TextStyle(color: Color(0xFF475569))),
          const SizedBox(height: 6),
          Text('Lieu : $location', style: const TextStyle(color: Color(0xFF475569))),
          const SizedBox(height: 6),
          Text('Circonstances : $circumstances', style: const TextStyle(color: Color(0xFF475569))),
          const SizedBox(height: 12),
          Row(
            children: [
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF004AAD)),
                child: const Text('Voir détails'),
              ),
              const SizedBox(width: 10),
              TextButton(onPressed: () {}, child: const Text('Voir pièces')),
            ],
          ),
        ],
      ),
    );
  }
}
