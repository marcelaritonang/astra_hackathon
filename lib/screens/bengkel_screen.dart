import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BengkelScreen extends StatefulWidget {
  const BengkelScreen({super.key});

  @override
  State<BengkelScreen> createState() => _BengkelScreenState();
}

class _BengkelScreenState extends State<BengkelScreen> {
  int _selectedCategory = 0;
  final List<String> _categories = ['Semua', 'Motor', 'Mobil'];

  final List<Map<String, dynamic>> _bengkelList = [
    {
      'name': 'Bengkel Pak Joko',
      'type': 'Motor',
      'rating': 4.9,
      'reviews': 128,
      'distance': '500 m',
      'image': Icons.two_wheeler,
      'isOpen': true,
      'promo': 'Cashback 15%',
      'color': const Color(0xFF1565D8),
    },
    {
      'name': 'Maju Jaya Motor',
      'type': 'Motor',
      'rating': 4.7,
      'reviews': 85,
      'distance': '1.1 km',
      'image': Icons.two_wheeler,
      'isOpen': true,
      'promo': 'Gratis Cek Mesin',
      'color': const Color(0xFFFF6B00),
    },
    {
      'name': 'Bengkel Mandiri Jaya',
      'type': 'Mobil',
      'rating': 4.6,
      'reviews': 62,
      'distance': '1.8 km',
      'image': Icons.directions_car,
      'isOpen': true,
      'promo': 'Diskon 20%',
      'color': const Color(0xFF2E7D32),
    },
    {
      'name': 'Berkah Motor Service',
      'type': 'Motor',
      'rating': 4.8,
      'reviews': 203,
      'distance': '2.3 km',
      'image': Icons.two_wheeler,
      'isOpen': false,
      'promo': null,
      'color': const Color(0xFF6A1B9A),
    },
    {
      'name': 'Sumber Rejeki Mobil',
      'type': 'Mobil',
      'rating': 4.5,
      'reviews': 47,
      'distance': '3.0 km',
      'image': Icons.directions_car,
      'isOpen': true,
      'promo': 'Free Check AC',
      'color': const Color(0xFFE65100),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildCategoryTabs(),
            Expanded(child: _buildContent()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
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
      child: Column(
        children: [
          // App bar
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'OtoCare',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              GestureDetector(
                child: const Icon(Icons.location_on_outlined, color: Colors.white, size: 22),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Search
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: Color(0xFFB0B0B0), size: 20),
                SizedBox(width: 10),
                Text(
                  'Cari bengkel terdekat...',
                  style: TextStyle(color: Color(0xFFB0B0B0), fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        children: List.generate(_categories.length, (i) {
          final isActive = _selectedCategory == i;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => setState(() => _selectedCategory = i),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                  color: isActive ? const Color(0xFF1565D8) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isActive ? const Color(0xFF1565D8) : const Color(0xFFE0E0E0),
                  ),
                ),
                child: Text(
                  _categories[i],
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: isActive ? Colors.white : const Color(0xFF666666),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildContent() {
    final filtered = _selectedCategory == 0
        ? _bengkelList
        : _bengkelList.where((b) => b['type'] == _categories[_selectedCategory]).toList();

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        return _buildBengkelCard(filtered[index]);
      },
    );
  }

  Widget _buildBengkelCard(Map<String, dynamic> bengkel) {
    final isOpen = bengkel['isOpen'] as bool;

    return GestureDetector(
      onTap: isOpen
          ? () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BengkelDetailScreen(bengkel: bengkel),
                ),
              )
          : null,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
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
            // Icon bengkel
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: (bengkel['color'] as Color).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                bengkel['image'] as IconData,
                color: bengkel['color'] as Color,
                size: 26,
              ),
            ),
            const SizedBox(width: 12),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bengkel['name'],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isOpen ? AppTheme.textDark : AppTheme.textGrey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: Color(0xFFFFC107), size: 14),
                      const SizedBox(width: 2),
                      Text(
                        '${bengkel['rating']}',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        ' (${bengkel['reviews']})',
                        style: const TextStyle(fontSize: 11, color: AppTheme.textGrey),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.circle, size: 3, color: AppTheme.textGrey),
                      const SizedBox(width: 8),
                      Text(
                        bengkel['distance'],
                        style: const TextStyle(fontSize: 12, color: AppTheme.textGrey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      // Status buka/tutup
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: isOpen
                              ? const Color(0xFF4CAF50).withOpacity(0.1)
                              : Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          isOpen ? 'Buka' : 'Tutup',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: isOpen ? const Color(0xFF4CAF50) : Colors.red,
                          ),
                        ),
                      ),
                      // Promo badge
                      if (bengkel['promo'] != null) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF6B00).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            bengkel['promo'],
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFFF6B00),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            // Arrow
            Icon(
              Icons.chevron_right,
              color: isOpen ? AppTheme.textGrey : Colors.grey.shade300,
            ),
          ],
        ),
      ),
    );
  }
}

// ============ DETAIL + BOOKING (SIMPLE) ============
class BengkelDetailScreen extends StatefulWidget {
  final Map<String, dynamic> bengkel;

  const BengkelDetailScreen({super.key, required this.bengkel});

  @override
  State<BengkelDetailScreen> createState() => _BengkelDetailScreenState();
}

class _BengkelDetailScreenState extends State<BengkelDetailScreen> {
  int _selectedService = -1;

  final List<Map<String, dynamic>> _services = [
    {'name': 'Servis Rutin', 'price': 'Rp75.000 - Rp150.000', 'duration': '±1 jam', 'icon': Icons.build},
    {'name': 'Ganti Oli', 'price': 'Rp50.000 - Rp120.000', 'duration': '±30 menit', 'icon': Icons.water_drop},
    {'name': 'Tune Up Mesin', 'price': 'Rp100.000 - Rp250.000', 'duration': '±2 jam', 'icon': Icons.settings},
    {'name': 'Ganti Ban', 'price': 'Rp80.000 - Rp300.000', 'duration': '±45 menit', 'icon': Icons.tire_repair},
    {'name': 'Perbaikan Kelistrikan', 'price': 'Rp50.000 - Rp200.000', 'duration': '±1-2 jam', 'icon': Icons.electric_bolt},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Promo if available
                    if (widget.bengkel['promo'] != null) _buildPromo(),
                    if (widget.bengkel['promo'] != null) const SizedBox(height: 16),
                    // Pilih layanan
                    const Text(
                      'Mau servis apa?',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Pilih satu layanan yang kamu butuhkan',
                      style: TextStyle(fontSize: 12, color: AppTheme.textGrey),
                    ),
                    const SizedBox(height: 14),
                    // Service list
                    ...List.generate(_services.length, (i) => _buildServiceCard(i)),
                  ],
                ),
              ),
            ),
            // Bottom button
            if (_selectedService >= 0) _buildBookingButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1565D8), Color(0xFF1E88E5)],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.bengkel['name'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Info bengkel simple
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    widget.bengkel['image'] as IconData,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.star_rounded, color: Colors.amber, size: 15),
                          const SizedBox(width: 3),
                          Text(
                            '${widget.bengkel['rating']} (${widget.bengkel['reviews']} ulasan)',
                            style: const TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.location_on, color: Colors.white70, size: 13),
                          const SizedBox(width: 3),
                          Text(
                            '${widget.bengkel['distance']} dari lokasi kamu',
                            style: const TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromo() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF8C00), Color(0xFFFF6B00)],
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_offer, color: Colors.white, size: 18),
          const SizedBox(width: 8),
          Text(
            '${widget.bengkel['promo']} bayar pakai AstraPay!',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(int index) {
    final service = _services[index];
    final isSelected = _selectedService == index;

    return GestureDetector(
      onTap: () => setState(() => _selectedService = index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF1565D8) : const Color(0xFFE8E8E8),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF1565D8).withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF1565D8).withOpacity(0.1)
                    : const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                service['icon'] as IconData,
                color: isSelected ? const Color(0xFF1565D8) : AppTheme.textGrey,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service['name'],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? const Color(0xFF1565D8) : AppTheme.textDark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${service['price']}  •  ${service['duration']}',
                    style: const TextStyle(fontSize: 12, color: AppTheme.textGrey),
                  ),
                ],
              ),
            ),
            // Radio indicator
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? const Color(0xFF1565D8) : const Color(0xFFD0D0D0),
                  width: 2,
                ),
                color: isSelected ? const Color(0xFF1565D8) : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Summary
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _services[_selectedService]['name'],
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    _services[_selectedService]['price'],
                    style: const TextStyle(fontSize: 12, color: AppTheme.textGrey),
                  ),
                ],
              ),
              Text(
                _services[_selectedService]['duration'],
                style: const TextStyle(fontSize: 12, color: AppTheme.textGrey),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _showConfirmation(),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1565D8),
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.calendar_today, color: Colors.white, size: 18),
                  SizedBox(width: 8),
                  Text(
                    'Booking Sekarang',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showConfirmation() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            // Success icon
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFF4CAF50).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle, color: Color(0xFF4CAF50), size: 40),
            ),
            const SizedBox(height: 16),
            const Text(
              'Booking Berhasil! 🎉',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark),
            ),
            const SizedBox(height: 8),
            Text(
              'Kamu sudah booking ${_services[_selectedService]['name']} di ${widget.bengkel['name']}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: AppTheme.textGrey, height: 1.4),
            ),
            const SizedBox(height: 16),
            // Detail
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7FA),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  _confirmRow('Bengkel', widget.bengkel['name']),
                  const SizedBox(height: 8),
                  _confirmRow('Layanan', _services[_selectedService]['name']),
                  const SizedBox(height: 8),
                  _confirmRow('Estimasi', _services[_selectedService]['price']),
                  const SizedBox(height: 8),
                  _confirmRow('Pembayaran', 'AstraPay'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565D8),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: const Text(
                  'Kembali ke Beranda',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _confirmRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textGrey)),
        Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
