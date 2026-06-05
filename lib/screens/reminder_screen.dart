import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ReminderScreen extends StatelessWidget {
  const ReminderScreen({super.key});

  // Dummy data - riwayat servis & reminder
  final List<Map<String, dynamic>> _reminders = const [
    {
      'service': 'Ganti Oli',
      'vehicle': 'Honda Vario 160',
      'lastDate': '15 Mar 2026',
      'nextDate': '15 Jul 2026',
      'daysLeft': 40,
      'kmInterval': 4000,
      'icon': Icons.water_drop,
      'color': Color(0xFFFF6B00),
      'status': 'upcoming', // upcoming, due, overdue
    },
    {
      'service': 'Servis Berkala',
      'vehicle': 'Honda Vario 160',
      'lastDate': '15 Mar 2026',
      'nextDate': '15 Sep 2026',
      'daysLeft': 102,
      'kmInterval': 8000,
      'icon': Icons.build,
      'color': Color(0xFF1565D8),
      'status': 'upcoming',
    },
    {
      'service': 'Ganti Kampas Rem',
      'vehicle': 'Honda Vario 160',
      'lastDate': '10 Jan 2026',
      'nextDate': '10 Jun 2026',
      'daysLeft': 5,
      'kmInterval': 15000,
      'icon': Icons.disc_full,
      'color': Color(0xFFE53935),
      'status': 'due',
    },
    {
      'service': 'Ganti V-Belt',
      'vehicle': 'Honda Vario 160',
      'lastDate': '20 Des 2025',
      'nextDate': '20 Jun 2026',
      'daysLeft': 15,
      'kmInterval': 20000,
      'icon': Icons.settings_suggest,
      'color': Color(0xFF6A1B9A),
      'status': 'upcoming',
    },
    {
      'service': 'Ganti Busi',
      'vehicle': 'Honda Vario 160',
      'lastDate': '15 Mar 2026',
      'nextDate': '15 Sep 2026',
      'daysLeft': 102,
      'kmInterval': 16000,
      'icon': Icons.electric_bolt,
      'color': Color(0xFF2E7D32),
      'status': 'upcoming',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Vehicle card
                    _buildVehicleCard(),
                    const SizedBox(height: 18),
                    // Alert - items yang perlu segera
                    _buildAlertSection(),
                    const SizedBox(height: 18),
                    // All reminders
                    const Text(
                      'Jadwal Perawatan',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ..._reminders.map((r) => _buildReminderCard(r, context)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1565D8), Color(0xFF1E88E5)],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'OtoCare - Pengingat',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.add, color: Colors.white, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _buildVehicleCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFF1565D8).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.two_wheeler, color: Color(0xFF1565D8), size: 28),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Honda Vario 160',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textDark,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'B 1234 KJH  •  2023',
                  style: TextStyle(fontSize: 12, color: AppTheme.textGrey),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F0FE),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Ganti',
              style: TextStyle(
                fontSize: 11,
                color: Color(0xFF1565D8),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertSection() {
    final dueItems = _reminders.where((r) => r['daysLeft'] <= 7).toList();
    if (dueItems.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFE53935).withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE53935).withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE53935).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(Icons.warning_amber_rounded, color: Color(0xFFE53935), size: 16),
              ),
              const SizedBox(width: 8),
              const Text(
                'Perlu Segera!',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFE53935),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...dueItems.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Icon(item['icon'] as IconData, size: 16, color: const Color(0xFFE53935)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${item['service']} — ${item['daysLeft']} hari lagi',
                        style: const TextStyle(fontSize: 13, color: AppTheme.textDark),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1565D8),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'Booking',
                        style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildReminderCard(Map<String, dynamic> reminder, BuildContext context) {
    final daysLeft = reminder['daysLeft'] as int;
    final isDue = daysLeft <= 7;
    final color = reminder['color'] as Color;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(reminder['icon'] as IconData, color: color, size: 22),
          ),
          const SizedBox(width: 12),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reminder['service'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textDark,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Terakhir: ${reminder['lastDate']}',
                  style: const TextStyle(fontSize: 11, color: AppTheme.textGrey),
                ),
                const SizedBox(height: 2),
                Text(
                  'Setiap ${reminder['kmInterval']} km',
                  style: const TextStyle(fontSize: 11, color: AppTheme.textGrey),
                ),
              ],
            ),
          ),
          // Days left badge
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isDue
                      ? const Color(0xFFE53935).withOpacity(0.1)
                      : const Color(0xFF4CAF50).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isDue ? '$daysLeft hari' : '$daysLeft hari',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isDue ? const Color(0xFFE53935) : const Color(0xFF4CAF50),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                reminder['nextDate'],
                style: const TextStyle(fontSize: 10, color: AppTheme.textGrey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
