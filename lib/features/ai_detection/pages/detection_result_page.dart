import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/common_widgets.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../scanner/providers/scanner_provider.dart';

class DetectionResultPage extends ConsumerStatefulWidget {
  const DetectionResultPage({super.key});

  @override
  ConsumerState<DetectionResultPage> createState() => _DetectionResultPageState();
}

class _DetectionResultPageState extends ConsumerState<DetectionResultPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..forward();
  }

  @override
  void dispose() { _animController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final result = ref.watch(scannerProvider).result;
    
    // Fallback if accessed without scanning
    final diseaseName = result?.diseaseName ?? 'Unknown Disease';
    final confidence = result?.confidence ?? 0.0;
    final severity = result?.severity ?? 'low';
    final description = result?.description ?? 'No description available.';
    final treatments = result?.treatments ?? ['No immediate treatments specified.'];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: FadeTransition(
          opacity: CurvedAnimation(parent: _animController, curve: Curves.easeOut),
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(height: 8),
                      _buildDiseaseCard(diseaseName),
                      const SizedBox(height: 20),
                      _buildConfidenceSection(confidence, severity),
                      const SizedBox(height: 20),
                      _buildSeverityMeter(),
                      const SizedBox(height: 20),
                      _buildDescriptionCard(description),
                      const SizedBox(height: 20),
                      _buildTreatmentPreview(treatments),
                      const SizedBox(height: 24),
                      _buildActionButton(),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
              child: const Icon(Icons.arrow_back_rounded, size: 20),
            ),
          ),
          const SizedBox(width: 14),
          const Text('AI Detection Result', style: TextStyle(fontFamily: 'Poppins', fontSize: 20, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _buildDiseaseCard(String diseaseName) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFE53935), Color(0xFFEF5350)]),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.error.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Row(
        children: [
          Container(
            width: 72, height: 72,
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
            child: const Center(child: Text('🦠', style: TextStyle(fontSize: 36))),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                  child: const Text('DISEASE DETECTED', style: TextStyle(fontFamily: 'Poppins', fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 1)),
                ),
                const SizedBox(height: 8),
                Text(diseaseName, style: const TextStyle(fontFamily: 'Poppins', fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfidenceSection(double confidence, String severity) {
    final confPercent = (confidence * 100).toStringAsFixed(1);
    final severityText = severity.isNotEmpty ? severity[0].toUpperCase() + severity.substring(1) : 'Unknown';
    
    return Row(
      children: [
        Expanded(child: _miniCard('Confidence', '$confPercent%', AppColors.primary, Icons.verified_rounded)),
        const SizedBox(width: 12),
        Expanded(child: _miniCard('Health Score', '32/100', AppColors.error, Icons.favorite_rounded)),
        const SizedBox(width: 12),
        Expanded(child: _miniCard('Severity', severityText, AppColors.warning, Icons.warning_rounded)),
      ],
    );
  }

  Widget _miniCard(String label, String value, Color color, IconData icon) {
    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w700, color: color)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, color: AppColors.textSecondary)),
        ],
      ),
    );
  }

  Widget _buildSeverityMeter() {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Disease Severity', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: 0.75,
              minHeight: 12,
              backgroundColor: AppColors.border,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.error),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Low', style: TextStyle(fontFamily: 'Poppins', fontSize: 11, color: AppColors.severityLow, fontWeight: FontWeight.w600)),
              Text('Medium', style: TextStyle(fontFamily: 'Poppins', fontSize: 11, color: AppColors.severityMedium, fontWeight: FontWeight.w600)),
              Text('High', style: TextStyle(fontFamily: 'Poppins', fontSize: 11, color: AppColors.severityHigh, fontWeight: FontWeight.w600)),
              Text('Critical', style: TextStyle(fontFamily: 'Poppins', fontSize: 11, color: AppColors.severityCritical, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionCard(String description) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.info_rounded, color: AppColors.primary, size: 20)),
            const SizedBox(width: 10),
            const Text('About This Disease', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w700)),
          ]),
          const SizedBox(height: 14),
          Text(
            description,
            style: const TextStyle(fontFamily: 'Poppins', fontSize: 13, height: 1.6, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildTreatmentPreview(List<String> treatments) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.medical_services_rounded, color: AppColors.primary, size: 20)),
            const SizedBox(width: 10),
            const Text('Quick Treatment', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w700)),
          ]),
          const SizedBox(height: 14),
          ...treatments.map((t) => Column(
            children: [
              _treatmentRow('💊', 'Recommended Action', t),
              const Divider(height: 20),
            ],
          )).toList(),
        ],
      ),
    );
  }

  Widget _treatmentRow(String emoji, String title, String desc) {
    return Row(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 20)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600)),
            Text(desc, style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: AppColors.textSecondary)),
          ]),
        ),
      ],
    );
  }

  Widget _buildActionButton() {
    return SizedBox(
      width: double.infinity, height: 56,
      child: ElevatedButton(
        onPressed: () => context.push('/recommendation'),
        style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
        child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('View Full Recommendation', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
          SizedBox(width: 8),
          Icon(Icons.arrow_forward_rounded, color: Colors.white),
        ]),
      ),
    );
  }
}
