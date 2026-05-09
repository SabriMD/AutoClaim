import 'package:flutter/material.dart';
import 'insurer_contract_screen.dart';
import 'insurer_declarations_screen.dart';
import 'insurer_experts_screen.dart';
import 'insurer_payments_screen.dart';
import 'insurer_fraud_screen.dart';
import 'insurer_notifications_screen.dart';

class InsurerDashboardScreen extends StatefulWidget {
  const InsurerDashboardScreen({super.key});

  @override
  State<InsurerDashboardScreen> createState() => _InsurerDashboardScreenState();
}

class _InsurerDashboardScreenState extends State<InsurerDashboardScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String searchValue = '';

  void _navigateTo(Widget screen) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset('assets/logo.png', width: 80, height: 80),
                    IconButton(
                      icon: const Icon(Icons.close, color: Color(0xFF004AAD)),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Text('Navigation', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                _drawerItem(Icons.receipt_long, 'Contrats', () => _navigateTo(const InsurerContractScreen())),
                _drawerItem(Icons.description, 'Déclarations de sinistres', () => _navigateTo(const InsurerDeclarationsScreen())),
                _drawerItem(Icons.engineering, 'Experts', () => _navigateTo(const InsurerExpertsScreen())),
                _drawerItem(Icons.payments, 'Paiements', () => _navigateTo(const InsurerPaymentsScreen())),
                _drawerItem(Icons.report_gmailerrorred, 'Fraude', () => _navigateTo(const InsurerFraudScreen())),
                _drawerItem(Icons.notifications, 'Notifications', () => _navigateTo(const InsurerNotificationsScreen())),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                    icon: const Icon(Icons.menu, color: Color(0xFF004AAD)),
                  ),
                  const SizedBox(width: 12),
                  Image.asset('assets/logo.png', width: 60, height: 80),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Text(
                      'Espace Assureur',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF004AAD)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              TextField(
                onChanged: (value) => setState(() => searchValue = value),
                decoration: InputDecoration(
                  hintText: 'Rechercher contrat / sinistre / assuré',
                  prefixIcon: const Icon(Icons.search, color: Color(0xFF004AAD)),
                  filled: true,
                  fillColor: const Color(0xFFF4F8FF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              const Text('Résumé rapide', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: const [
                  _StatCard(title: 'Sinistres en attente', value: '23', color: Color(0xFF38B6FF)),
                  _StatCard(title: 'Indemnisations à valider', value: '11', color: Color(0xFF4ADE80)),
                  _StatCard(title: 'Alertes fraude', value: '4', color: Color(0xFFF59E0B)),
                  _StatCard(title: 'Notifications', value: '7', color: Color(0xFF6366F1)),
                ],
              ),
              const SizedBox(height: 32),
              const Text('Accès rapide', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _ActionCard(
                    icon: Icons.receipt_long,
                    title: 'Contrats',
                    subtitle: 'Garanties, plafonds, franchise',
                    onTap: () => _navigateTo(const InsurerContractScreen()),
                  ),
                  _ActionCard(
                    icon: Icons.description,
                    title: 'Déclarations',
                    subtitle: 'Filtrer et consulter les sinistres',
                    onTap: () => _navigateTo(const InsurerDeclarationsScreen()),
                  ),
                  _ActionCard(
                    icon: Icons.engineering,
                    title: 'Experts',
                    subtitle: 'Assignments et rapports',
                    onTap: () => _navigateTo(const InsurerExpertsScreen()),
                  ),
                  _ActionCard(
                    icon: Icons.payments,
                    title: 'Paiements',
                    subtitle: 'Indemnités et remboursements',
                    onTap: () => _navigateTo(const InsurerPaymentsScreen()),
                  ),
                  _ActionCard(
                    icon: Icons.report_gmailerrorred,
                    title: 'Fraude',
                    subtitle: 'Scoring et dossiers suspects',
                    onTap: () => _navigateTo(const InsurerFraudScreen()),
                  ),
                  _ActionCard(
                    icon: Icons.notifications,
                    title: 'Notifications',
                    subtitle: 'Messages et alertes',
                    onTap: () => _navigateTo(const InsurerNotificationsScreen()),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text('Vue générale des sinistres', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _statusTile('En attente', '12 dossiers en attente de traitement', Icons.timer, const Color(0xFF38B6FF)),
              const SizedBox(height: 12),
              _statusTile('Expertisé', '8 dossiers avec avis expert', Icons.assessment, const Color(0xFF4ADE80)),
              const SizedBox(height: 12),
              _statusTile('Indemnisé', '5 paiements validés', Icons.check_circle, const Color(0xFF10B981)),
              const SizedBox(height: 12),
              _statusTile('Fraude en vérification', '3 dossiers bloqués', Icons.warning_amber, const Color(0xFFF59E0B)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: const Color(0xFF004AAD)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      onTap: onTap,
    );
  }

  Widget _statusTile(String title, String subtitle, IconData icon, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withAlpha((0.12 * 255).round()), borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(subtitle, style: const TextStyle(color: Color(0xFF64748B))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.title, required this.value, required this.color});

  final String title;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 172,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Color(0xFF64748B), fontSize: 14)),
          const SizedBox(height: 14),
          Text(value, style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({required this.icon, required this.title, required this.subtitle, required this.onTap});

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 172,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(13),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF004AAD).withAlpha((0.08 * 255).round()),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: const Color(0xFF004AAD), size: 24),
            ),
            const SizedBox(height: 16),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(subtitle, style: const TextStyle(color: Color(0xFF64748B), fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
