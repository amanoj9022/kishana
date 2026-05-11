import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/common_widgets.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileHeader(),
              const SizedBox(height: 20),
              _buildStatCards(),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const Text('Farm Overview', style: TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(height: 12),
              _buildFarmOverview(),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const Text('Scan History', style: TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(height: 12),
              _buildScanHistory(),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const Text('Subsidies & Loans', style: TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(height: 12),
              _buildSubsidyCards(),
              const SizedBox(height: 20),
              _buildSettingsSection(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Column(
        children: [
          Row(children: [
            Container(
              width: 64, height: 64,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(child: Text('👨‍🌾', style: TextStyle(fontSize: 32))),
            ),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Prajwal Khened', style: TextStyle(fontFamily: 'Poppins', fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
              Text('Farmer ID: KA-HBL-2024-0842', style: TextStyle(fontFamily: 'Poppins', fontSize: 12, color: Colors.white.withOpacity(0.7))),
            ])),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.edit_rounded, color: Colors.white, size: 18),
            ),
          ]),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(14)),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              _profileInfo('📱', '+91 98765 43210', 'Phone'),
              _divider(),
              _profileInfo('🆔', 'XXXX-XXXX-4521', 'Aadhaar'),
              _divider(),
              _profileInfo('📍', 'Hubli, KA', 'Location'),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _profileInfo(String emoji, String value, String label) {
    return Column(children: [
      Text(emoji, style: const TextStyle(fontSize: 16)),
      const SizedBox(height: 4),
      Text(value, style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white)),
      Text(label, style: TextStyle(fontFamily: 'Poppins', fontSize: 9, color: Colors.white.withOpacity(0.6))),
    ]);
  }

  Widget _divider() {
    return Container(width: 1, height: 36, color: Colors.white.withOpacity(0.15));
  }

  Widget _buildStatCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(children: [
        Expanded(child: _statBox('85', 'Crop Health\nScore', AppColors.success, Icons.favorite_rounded)),
        const SizedBox(width: 12),
        Expanded(child: _statBox('12', 'Total\nScans', AppColors.info, Icons.document_scanner_rounded)),
        const SizedBox(width: 12),
        Expanded(child: _statBox('3', 'Active\nAlerts', AppColors.error, Icons.warning_rounded)),
      ]),
    );
  }

  Widget _statBox(String value, String label, Color color, IconData icon) {
    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 8),
        Text(value, style: TextStyle(fontFamily: 'Poppins', fontSize: 24, fontWeight: FontWeight.w700, color: color)),
        Text(label, style: const TextStyle(fontFamily: 'Poppins', fontSize: 10, fontWeight: FontWeight.w500, color: AppColors.textSecondary), textAlign: TextAlign.center),
      ]),
    );
  }

  Widget _buildFarmOverview() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          _overviewRow('🌾', 'Primary Crop', 'Rice (Basmati)'),
          const Divider(height: 16),
          _overviewRow('📐', 'Farm Area', '5.2 Acres'),
          const Divider(height: 16),
          _overviewRow('🌱', 'Growth Stage', 'Vegetative (Week 6)'),
          const Divider(height: 16),
          _overviewRow('💧', 'Irrigation', 'Drip Irrigation'),
          const Divider(height: 16),
          _overviewRow('🧪', 'Soil Type', 'Alluvial (pH 6.5)'),
        ]),
      ),
    );
  }

  Widget _overviewRow(String emoji, String label, String value) {
    return Row(children: [
      Text(emoji, style: const TextStyle(fontSize: 18)),
      const SizedBox(width: 12),
      Text(label, style: const TextStyle(fontFamily: 'Poppins', fontSize: 13, color: AppColors.textSecondary)),
      const Spacer(),
      Text(value, style: const TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600)),
    ]);
  }

  Widget _buildScanHistory() {
    return SizedBox(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          _scanItem('May 10', 'Rice Blast', AppColors.error, '94.7%'),
          const SizedBox(width: 10),
          _scanItem('May 8', 'Healthy', AppColors.success, '98.2%'),
          const SizedBox(width: 10),
          _scanItem('May 5', 'Nitrogen Def.', AppColors.warning, '87.1%'),
          const SizedBox(width: 10),
          _scanItem('May 1', 'Healthy', AppColors.success, '96.5%'),
        ],
      ),
    );
  }

  Widget _scanItem(String date, String result, Color color, String conf) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(date, style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, color: AppColors.textHint)),
        const SizedBox(height: 4),
        Text(result, style: TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600, color: color)),
        const SizedBox(height: 2),
        Text('Conf: $conf', style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, color: AppColors.textSecondary)),
      ]),
    );
  }

  Widget _buildSubsidyCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(children: [
        _subsidyCard('PM-KISAN', '₹6,000/year', 'Next installment: June 2026', AppColors.success),
        const SizedBox(height: 10),
        _subsidyCard('KCC Loan', '₹3,00,000', 'Interest: 4% p.a.', AppColors.info),
      ]),
    );
  }

  Widget _subsidyCard(String name, String amount, String desc, Color color) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
          child: Icon(Icons.account_balance_rounded, color: color, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(name, style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600)),
          Text(desc, style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: AppColors.textSecondary)),
        ])),
        Text(amount, style: TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w700, color: color)),
      ]),
    );
  }

  Widget _buildSettingsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GlassCard(
        padding: const EdgeInsets.all(4),
        child: Column(children: [
          _settingsItem(Icons.language_rounded, 'Language', 'English'),
          _settingsItem(Icons.notifications_rounded, 'Notifications', 'On'),
          _settingsItem(Icons.dark_mode_rounded, 'Dark Mode', 'Off'),
          _settingsItem(Icons.help_outline_rounded, 'Help & Support', ''),
          _settingsItem(Icons.info_outline_rounded, 'About Kishana', 'v1.0.0'),
          _settingsItem(Icons.logout_rounded, 'Logout', '', isDestructive: true),
        ]),
      ),
    );
  }

  Widget _settingsItem(IconData icon, String title, String value, {bool isDestructive = false}) {
    return ListTile(
      leading: Icon(icon, color: isDestructive ? AppColors.error : AppColors.primary, size: 22),
      title: Text(title, style: TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w500, color: isDestructive ? AppColors.error : AppColors.textPrimary)),
      trailing: value.isNotEmpty
          ? Text(value, style: const TextStyle(fontFamily: 'Poppins', fontSize: 13, color: AppColors.textSecondary))
          : const Icon(Icons.chevron_right_rounded, color: AppColors.textHint),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
    );
  }
}
