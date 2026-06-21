import 'package:flutter/material.dart';

class AdminClaimsTab extends StatefulWidget {
  const AdminClaimsTab({super.key});

  @override
  State<AdminClaimsTab> createState() => _AdminClaimsTabState();
}

class _AdminClaimsTabState extends State<AdminClaimsTab> {
  String _filter = 'All';

  final List<Map<String, String>> _allClaims = [
    {'name': 'Ravi Kumar', 'mobile': '9876543210', 'reward': 'Amazon Gift Card', 'pts': '5,000', 'date': '10 Nov 2024', 'ref': 'RZ-2024-00142', 'status': 'Pending'},
    {'name': 'Priya Sharma', 'mobile': '9812345678', 'reward': 'Flipkart Voucher', 'pts': '3,000', 'date': '09 Nov 2024', 'ref': 'RZ-2024-00141', 'status': 'Approved'},
    {'name': 'Amit Singh', 'mobile': '9845612378', 'reward': 'Swiggy Offer', 'pts': '1,500', 'date': '08 Nov 2024', 'ref': 'RZ-2024-00140', 'status': 'Pending'},
    {'name': 'Neha Gupta', 'mobile': '9823456789', 'reward': 'MakeMyTrip', 'pts': '7,000', 'date': '07 Nov 2024', 'ref': 'RZ-2024-00139', 'status': 'Rejected'},
    {'name': 'Suresh Patel', 'mobile': '9867234510', 'reward': 'BookMyShow', 'pts': '2,500', 'date': '06 Nov 2024', 'ref': 'RZ-2024-00138', 'status': 'Approved'},
    {'name': 'Meena Yadav', 'mobile': '9834567891', 'reward': 'Myntra Voucher', 'pts': '4,000', 'date': '05 Nov 2024', 'ref': 'RZ-2024-00137', 'status': 'Pending'},
    {'name': 'Rahul Verma', 'mobile': '9801234567', 'reward': 'Amazon Gift Card', 'pts': '5,000', 'date': '04 Nov 2024', 'ref': 'RZ-2024-00136', 'status': 'Approved'},
  ];

  List<Map<String, String>> get _filtered =>
      _filter == 'All' ? _allClaims : _allClaims.where((c) => c['status'] == _filter).toList();

  void _updateStatus(int idx, String status) {
    setState(() => _allClaims[idx]['status'] = status);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Claim $status successfully'), backgroundColor: Colors.green),
    );
  }

  Color _statusColor(String s) {
    switch (s) {
      case 'Approved': return const Color(0xFF2E7D32);
      case 'Rejected': return const Color(0xFFC62828);
      default: return const Color(0xFFE65100);
    }
  }

  Color _statusBg(String s) {
    switch (s) {
      case 'Approved': return const Color(0xFFE8F5E9);
      case 'Rejected': return const Color(0xFFFFEBEE);
      default: return const Color(0xFFFFF3E0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text('Manage Claims'),
        automaticallyImplyLeading: false,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(52),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: ['All', 'Pending', 'Approved', 'Rejected'].map((f) {
                  final isSel = f == _filter;
                  return GestureDetector(
                    onTap: () => setState(() => _filter = f),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSel ? Colors.white : Colors.white24,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(f, style: TextStyle(color: isSel ? const Color(0xFF1A237E) : Colors.white, fontWeight: FontWeight.w500, fontSize: 13)),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(14),
        itemCount: _filtered.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (ctx, i) {
          final c = _filtered[i];
          final globalIdx = _allClaims.indexOf(c);
          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFEEEEEE)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: const Color(0xFFE8EAF6),
                      child: Text(c['name']![0], style: const TextStyle(color: Color(0xFF1A237E), fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(c['name']!, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                          Text('+91 ${c['mobile']}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: _statusBg(c['status']!), borderRadius: BorderRadius.circular(20)),
                      child: Text(c['status']!, style: TextStyle(color: _statusColor(c['status']!), fontSize: 11, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    children: [
                      Expanded(child: _InfoItem(label: 'Reward', value: c['reward']!)),
                      Expanded(child: _InfoItem(label: 'Points', value: '${c['pts']} pts')),
                      Expanded(child: _InfoItem(label: 'Date', value: c['date']!)),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text('Ref: ${c['ref']}', style: const TextStyle(color: Colors.grey, fontSize: 11)),
                if (c['status'] == 'Pending') ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFFC62828),
                            side: const BorderSide(color: Color(0xFFC62828)),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          icon: const Icon(Icons.close_rounded, size: 16),
                          label: const Text('Reject', style: TextStyle(fontSize: 13)),
                          onPressed: () => _updateStatus(globalIdx, 'Rejected'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2E7D32),
                            minimumSize: const Size(0, 40),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          icon: const Icon(Icons.check_rounded, size: 16),
                          label: const Text('Approve', style: TextStyle(fontSize: 13)),
                          onPressed: () => _updateStatus(globalIdx, 'Approved'),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final String label;
  final String value;
  const _InfoItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
      ],
    );
  }
}
