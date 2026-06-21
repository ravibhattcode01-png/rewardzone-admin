import 'package:flutter/material.dart';

class AdminRewardsTab extends StatefulWidget {
  const AdminRewardsTab({super.key});

  @override
  State<AdminRewardsTab> createState() => _AdminRewardsTabState();
}

class _AdminRewardsTabState extends State<AdminRewardsTab> {
  final List<Map<String, dynamic>> _rewards = [
    {'title': 'Amazon Gift Card', 'emoji': '🛒', 'pts': 5000, 'category': 'Shopping', 'active': true, 'claims': 234},
    {'title': 'Flipkart Voucher', 'emoji': '🛍️', 'pts': 3000, 'category': 'Shopping', 'active': true, 'claims': 189},
    {'title': 'MakeMyTrip 1000 Off', 'emoji': '✈️', 'pts': 7000, 'category': 'Travel', 'active': true, 'claims': 67},
    {'title': 'BookMyShow Tickets', 'emoji': '🎬', 'pts': 2500, 'category': 'Entertainment', 'active': false, 'claims': 312},
    {'title': 'Swiggy 200 Off', 'emoji': '🍔', 'pts': 1500, 'category': 'Food', 'active': true, 'claims': 445},
    {'title': 'Myntra Voucher', 'emoji': '👗', 'pts': 4000, 'category': 'Shopping', 'active': true, 'claims': 156},
  ];

  final _titleCtrl = TextEditingController();
  final _ptsCtrl = TextEditingController();
  final _catCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text('Rewards'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline_rounded),
            onPressed: () => _showAddDialog(context),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              children: [
                _SummaryChip(label: 'Total', value: '${_rewards.length}', color: const Color(0xFF1A237E)),
                const SizedBox(width: 10),
                _SummaryChip(label: 'Active', value: '${_rewards.where((r) => r['active']).length}', color: const Color(0xFF2E7D32)),
                const SizedBox(width: 10),
                _SummaryChip(label: 'Inactive', value: '${_rewards.where((r) => !r['active']).length}', color: const Color(0xFFC62828)),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(14),
              itemCount: _rewards.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (ctx, i) {
                final r = _rewards[i];
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFEEEEEE)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8EAF6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(child: Text(r['emoji'], style: const TextStyle(fontSize: 24))),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(r['title'],
                                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE8EAF6),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(r['category'],
                                      style: const TextStyle(
                                          color: Color(0xFF1A237E),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500)),
                                ),
                                const SizedBox(width: 8),
                                Text('${r['pts']} pts',
                                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                const SizedBox(width: 8),
                                Text('${r['claims']} claims',
                                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Switch(
                            value: r['active'],
                            onChanged: (v) => setState(() => _rewards[i]['active'] = v),
                            activeColor: const Color(0xFF1A237E),
                          ),
                          Text(r['active'] ? 'Active' : 'Off',
                              style: TextStyle(
                                  fontSize: 10,
                                  color: r['active'] ? const Color(0xFF2E7D32) : Colors.grey)),
                        ],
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

  void _showAddDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Add New Reward', style: TextStyle(fontWeight: FontWeight.w700)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _titleCtrl,
              decoration: InputDecoration(
                labelText: 'Reward Title',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _ptsCtrl,
              decoration: InputDecoration(
                labelText: 'Points Required',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _catCtrl,
              decoration: InputDecoration(
                labelText: 'Category (Shopping/Travel/Food)',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A237E),
              minimumSize: const Size(80, 40),
            ),
            onPressed: () {
              if (_titleCtrl.text.isNotEmpty) {
                setState(() {
                  _rewards.add({
                    'title': _titleCtrl.text,
                    'emoji': '🎁',
                    'pts': int.tryParse(_ptsCtrl.text) ?? 1000,
                    'category': _catCtrl.text.isEmpty ? 'Other' : _catCtrl.text,
                    'active': true,
                    'claims': 0,
                  });
                });
                _titleCtrl.clear();
                _ptsCtrl.clear();
                _catCtrl.clear();
              }
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Reward added!'), backgroundColor: Colors.green),
              );
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

class _SummaryChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _SummaryChip({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: color)),
            Text(label, style: TextStyle(fontSize: 11, color: color.withOpacity(0.7))),
          ],
        ),
      ),
    );
  }
}
