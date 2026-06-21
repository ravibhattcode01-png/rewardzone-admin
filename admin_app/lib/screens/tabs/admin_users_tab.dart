import 'package:flutter/material.dart';

class AdminUsersTab extends StatefulWidget {
  const AdminUsersTab({super.key});

  @override
  State<AdminUsersTab> createState() => _AdminUsersTabState();
}

class _AdminUsersTabState extends State<AdminUsersTab> {
  final _searchCtrl = TextEditingController();
  String _search = '';

  final List<Map<String, dynamic>> _users = [
    {'name': 'Ravi Kumar', 'mobile': '9876543210', 'points': 7456, 'tier': 'Gold', 'claims': 12, 'status': true},
    {'name': 'Priya Sharma', 'mobile': '9812345678', 'points': 4230, 'tier': 'Silver', 'claims': 7, 'status': true},
    {'name': 'Amit Singh', 'mobile': '9845612378', 'points': 1850, 'tier': 'Bronze', 'claims': 3, 'status': true},
    {'name': 'Neha Gupta', 'mobile': '9823456789', 'points': 9120, 'tier': 'Platinum', 'claims': 18, 'status': false},
    {'name': 'Suresh Patel', 'mobile': '9867234510', 'points': 3400, 'tier': 'Silver', 'claims': 5, 'status': true},
    {'name': 'Meena Yadav', 'mobile': '9834567891', 'points': 6780, 'tier': 'Gold', 'claims': 10, 'status': true},
    {'name': 'Rahul Verma', 'mobile': '9801234567', 'points': 2100, 'tier': 'Bronze', 'claims': 4, 'status': false},
    {'name': 'Kavita Joshi', 'mobile': '9878901234', 'points': 5600, 'tier': 'Gold', 'claims': 9, 'status': true},
  ];

  List<Map<String, dynamic>> get _filtered => _search.isEmpty
      ? _users
      : _users.where((u) =>
          u['name'].toLowerCase().contains(_search.toLowerCase()) ||
          u['mobile'].contains(_search)).toList();

  Color _tierColor(String t) {
    switch (t) {
      case 'Platinum': return const Color(0xFF4527A0);
      case 'Gold': return const Color(0xFFE65100);
      case 'Silver': return const Color(0xFF37474F);
      default: return const Color(0xFF5D4037);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text('Users'),
        automaticallyImplyLeading: false,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (v) => setState(() => _search = v),
              decoration: InputDecoration(
                hintText: 'Search by name or mobile...',
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                hintStyle: const TextStyle(color: Colors.white60),
                filled: true,
                fillColor: Colors.white24,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: [
                Text('${_filtered.length} users found',
                    style: const TextStyle(color: Colors.grey, fontSize: 13)),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(14),
              itemCount: _filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (ctx, i) {
                final u = _filtered[i];
                final globalIdx = _users.indexOf(u);
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFEEEEEE)),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: const Color(0xFFE8EAF6),
                        child: Text(u['name'][0],
                            style: const TextStyle(
                                color: Color(0xFF1A237E),
                                fontWeight: FontWeight.w700,
                                fontSize: 16)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(u['name'],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600, fontSize: 14)),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: _tierColor(u['tier']).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(u['tier'],
                                      style: TextStyle(
                                          color: _tierColor(u['tier']),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600)),
                                ),
                              ],
                            ),
                            Text('+91 ${u['mobile']}',
                                style: const TextStyle(color: Colors.grey, fontSize: 12)),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.star_rounded,
                                    color: Color(0xFFE65100), size: 13),
                                Text(' ${u['points']} pts',
                                    style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1A237E))),
                                const SizedBox(width: 12),
                                const Icon(Icons.assignment_rounded,
                                    color: Colors.grey, size: 13),
                                Text(' ${u['claims']} claims',
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.grey)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: u['status'],
                        onChanged: (v) => setState(() => _users[globalIdx]['status'] = v),
                        activeColor: const Color(0xFF1A237E),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
