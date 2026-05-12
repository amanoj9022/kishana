import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/common_widgets.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildMapPlaceholder(),
                    const SizedBox(height: 20),
                    const Text('Active Alerts', style: TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    _alertCard('🔴', 'Rice Blast Outbreak', '2.3 km away • Reported 2h ago', 'High', AppColors.error),
                    const SizedBox(height: 10),
                    _alertCard('🟡', 'Aphid Infestation', '5.1 km away • Reported 6h ago', 'Medium', AppColors.warning),
                    const SizedBox(height: 10),
                    _alertCard('🟢', 'Brown Spot Detected', '8.7 km away • Reported 1d ago', 'Low', AppColors.success),
                    const SizedBox(height: 20),
                    const Text('Community Reports', style: TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    _communityReport('Ramesh K.', 'Hubli', 'Noticed white fungus on tomato stems', '3h ago'),
                    const SizedBox(height: 10),
                    _communityReport('Suresh P.', 'Dharwad', 'Caterpillar attack on cotton crop', '5h ago'),
                    const SizedBox(height: 10),
                    _communityReport('Lakshmi D.', 'Belgaum', 'Yellowing of sugarcane leaves', '1d ago'),
                    const SizedBox(height: 20),
                    _buildReportButton(context),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Row(children: [
        Icon(Icons.warning_amber_rounded, color: AppColors.error, size: 28),
        SizedBox(width: 10),
        Text('Disease Alerts', style: TextStyle(fontFamily: 'Poppins', fontSize: 22, fontWeight: FontWeight.w700)),
      ]),
    );
  }

  Widget _buildMapPlaceholder() {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        color: const Color(0xFF1A2E1A),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Stack(
        children: [
          // Simulated map grid
          Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.map_rounded, color: Colors.white24, size: 48),
              const SizedBox(height: 10),
              Text('Live Disease Heatmap', style: TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.5))),
              const SizedBox(height: 4),
              Text('Requires Google Maps API key', style: TextStyle(fontFamily: 'Poppins', fontSize: 11, color: Colors.white.withOpacity(0.3))),
            ]),
          ),
          // Danger zone indicators
          Positioned(top: 50, left: 60, child: _dangerDot(20, AppColors.error)),
          Positioned(top: 90, right: 80, child: _dangerDot(14, AppColors.warning)),
          Positioned(bottom: 60, left: 120, child: _dangerDot(10, AppColors.warning)),
          Positioned(bottom: 80, right: 60, child: _dangerDot(16, AppColors.error)),
          // Location badge
          Positioned(
            top: 12, right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.my_location_rounded, color: Colors.white.withOpacity(0.7), size: 14),
                const SizedBox(width: 4),
                Text('5 km radius', style: TextStyle(fontFamily: 'Poppins', fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.7))),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dangerDot(double size, Color color) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        color: color.withOpacity(0.4), shape: BoxShape.circle,
        border: Border.all(color: color, width: 2),
        boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 10)],
      ),
    );
  }

  Widget _alertCard(String emoji, String title, String subtitle, String level, Color color) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(children: [
        Text(emoji, style: const TextStyle(fontSize: 24)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 2),
          Text(subtitle, style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: AppColors.textSecondary)),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
          child: Text(level, style: TextStyle(fontFamily: 'Poppins', fontSize: 11, fontWeight: FontWeight.w600, color: color)),
        ),
      ]),
    );
  }

  Widget _communityReport(String name, String location, String report, String time) {
    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Row(children: [
        CircleAvatar(
          radius: 20, backgroundColor: AppColors.primarySurface,
          child: Text(name[0], style: const TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w700, color: AppColors.primary)),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(name, style: const TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600)),
            Text(' • $location', style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, color: AppColors.textHint)),
          ]),
          Text(report, style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: AppColors.textSecondary)),
        ])),
        Text(time, style: const TextStyle(fontFamily: 'Poppins', fontSize: 10, color: AppColors.textHint)),
      ]),
    );
  }

  Widget _buildReportButton(BuildContext context) {
    return SizedBox(
      width: double.infinity, height: 56,
      child: ElevatedButton.icon(
        onPressed: () => context.push('/community-report'),
        icon: const Icon(Icons.add_alert_rounded, color: Colors.white),
        label: const Text('Report Disease in Your Area', style: TextStyle(fontFamily: 'Poppins', fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
        style: ElevatedButton.styleFrom(backgroundColor: AppColors.error, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
      ),
    );
  }
}
