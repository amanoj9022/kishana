import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/common_widgets.dart';
import '../../scanner/providers/scanner_provider.dart';

class ScanHistoryPage extends ConsumerWidget {
  const ScanHistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(scanHistoryProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(children: [
                GestureDetector(
                  onTap: () => context.pop(),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                    child: const Icon(Icons.arrow_back_rounded, size: 20),
                  ),
                ),
                const SizedBox(width: 14),
                const Text('Scan History', style: TextStyle(fontFamily: 'Poppins', fontSize: 20, fontWeight: FontWeight.w700)),
                const Spacer(),
                Text('${history.length} scans', style: const TextStyle(fontFamily: 'Poppins', fontSize: 13, color: AppColors.textSecondary)),
              ]),
            ),
            Expanded(
              child: history.isEmpty
                  ? const EmptyStateWidget(
                      title: 'No Scans Yet',
                      message: 'Use the AI Scanner to detect crop diseases. Your results will appear here.',
                      icon: Icons.document_scanner_rounded,
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: history.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final scan = history[index];
                        final isHealthy = scan.diseaseName.toLowerCase() == 'healthy';
                        final color = _getSeverityColor(scan.severity);
                        final daysAgo = DateTime.now().difference(scan.scannedAt).inDays;
                        final timeStr = daysAgo == 0 ? 'Today' : daysAgo == 1 ? 'Yesterday' : '$daysAgo days ago';

                        return GlassCard(
                          padding: const EdgeInsets.all(16),
                          onTap: () => context.push('/detection-result'),
                          child: Row(children: [
                            Container(
                              width: 56, height: 56,
                              decoration: BoxDecoration(
                                color: color.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Center(child: Text(
                                isHealthy ? '✅' : '🦠',
                                style: const TextStyle(fontSize: 24),
                              )),
                            ),
                            const SizedBox(width: 14),
                            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(scan.diseaseName, style: TextStyle(fontFamily: 'Poppins', fontSize: 15, fontWeight: FontWeight.w600, color: color)),
                              const SizedBox(height: 2),
                              Text('Confidence: ${(scan.confidence * 100).toStringAsFixed(1)}%', style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: AppColors.textSecondary)),
                              Text(timeStr, style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, color: AppColors.textHint)),
                            ])),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                              child: Text(
                                scan.severity == 'none' ? 'OK' : scan.severity.toUpperCase(),
                                style: TextStyle(fontFamily: 'Poppins', fontSize: 11, fontWeight: FontWeight.w700, color: color),
                              ),
                            ),
                          ]),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'low': return AppColors.success;
      case 'medium': return AppColors.warning;
      case 'high': return AppColors.error;
      case 'critical': return const Color(0xFFB71C1C);
      case 'none': return AppColors.success;
      default: return AppColors.textSecondary;
    }
  }
}
