import 'package:flutter/material.dart';

class AdminDashboardTab extends StatelessWidget {
  const AdminDashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text('Dashboard'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(icon: const Icon(Icons.logout_rounded), onPressed: () => Navigator.pop(context)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _welcomeCard(),
            const SizedBox(height: 16),
            const Text('Overview', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E))),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: const [
                _StatCard(label: 'Total Users', value: '1,248', icon: Icons.people_rounded, color: Color(0xFF1565C0)),
                _StatCard(label: 'Active Users', value: '986', icon: Icons.person_rounded, color: Color(0xFF2E7D32)),
                _StatCard(label: 'Pending Claims', value: '47', icon: Icons.pending_actions_rounded, color: Color(0xFFE65100)),
                _StatCard(label: 'Approved Today', value: '23', icon: Icons.check_circle_rounded, color: Color(0xFF6A1B9A)),
              ],
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: const [
                _StatCard(label: 'Total Claims', value: '3,451', icon: Icons.assignment_rounded, color: Color(0xFF00838F)),
                _StatCard(label: 'Points Issued', value: '8.4L', icon: Icons.star_rounded, color: Color(0xFFC62828)),
                _StatCard(label: 'Rewards Active', value: '12', icon: Icons.card_giftcard_rounded, color: Color(0xFF558B2F)),
                _StatCard(label: "Today's Signups", value: '18', icon: Icons.how_to_reg_rounded, color: Color(0xFF4527A0)),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Recent Claims', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            ..._recentClaims(),
          ],
        ),
      ),
    );
  }

  Widget _welcomeCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF1A237E), Color(0xFF3949AB)]),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 24,
            backgroundColor: Colors.white24,
            child: Icon(Icons.admin_panel_settings, color: Colors.white, size: 26),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome, Admin!', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                Text('RewardZone Control Panel', style: TextStyle(color: Colors.white60, fontSize: 12)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
            child: const Text('Live', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  List<Widget> _recentClaims() {
    final claims = [
      {'name': 'Ravi Kumar', 'reward': 'Amazon Gift Card', 'status': 'Pending', 'pts': '5,000'},
      {'name': 'Priya Sharma', 'reward': 'Flipkart Voucher', 'status': 'Approved', 'pts': '3,000'},
      {'name': 'Amit Singh', 'reward': 'Swiggy Offer', 'status': 'Pending', 'pts': '1,500'},
      {'name': 'Neha Gupta', 'reward': 'MakeMyTrip', 'status': 'Rejected', 'pts': '7,000'},
    ];
    return claims.map((c) {
      Color statusColor;
      Color statusBg;
      switch (c['status']) {
        case 'Approved':
          statusColor = const Color(0xFF2E7D32); statusBg = const Color(0xFFE8F5E9); break;
        case 'Rejected':
          statusColor = const Color(0xFFC62828); statusBg = const Color(0xFFFFEBEE); break;
        default:
          statusColor = const Color(0xFFE65100); statusBg = const Color(0xFFFFF3E0);
      }
      return Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFEEEEEE)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFFE8EAF6),
              child: Text(c['name']![0], style: const TextStyle(color: Color(0xFF1A237E), fontWeight: FontWeight.w700)),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(c['name']!, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  Text(c['reward']!, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(20)),
                  child: Text(c['status']!, style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.w600)),
                ),
                const SizedBox(height: 2),
                Text('${c['pts']} pts', style: const TextStyle(color: Color(0xFF1A237E), fontSize: 11, fontWeight: FontWeight.w600)),
              ],
            ),
          ],
        ),
      );
    }).toList();
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  const _StatCard({required this.label, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 10),
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: color)),
          Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}
