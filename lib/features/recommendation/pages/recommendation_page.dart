import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/common_widgets.dart';

class RecommendationPage extends StatelessWidget {
  const RecommendationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildAiCard(),
                    const SizedBox(height: 20),
                    const Text('Recommended Products', style: TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    _buildProductCard('Tricyclazole 75% WP', 'Fungicide', '₹380', '4.5', 'Apply 0.6g/L water, spray twice', 'assets/images/products/bio.png'),
                    const SizedBox(height: 12),
                    _buildProductCard('Carbendazim 50% WP', 'Fungicide', '₹250', '4.2', 'Apply 1g/L as foliar spray', 'assets/images/products/urea.png'),
                    const SizedBox(height: 12),
                    _buildProductCard('Neem Oil Organic', 'Bio-Pesticide', '₹420', '4.7', 'Mix 2ml/L, spray every 7 days', 'assets/images/products/neem.png'),
                    const SizedBox(height: 20),
                    const Text('Treatment Schedule', style: TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    _buildScheduleCard(),
                    const SizedBox(height: 20),
                    const Text('Organic Alternatives 🌿', style: TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    _buildOrganicCard(),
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(children: [
        GestureDetector(
          onTap: () => context.pop(),
          child: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
            child: const Icon(Icons.arrow_back_rounded, size: 20)),
        ),
        const SizedBox(width: 14),
        const Text('AI Recommendation', style: TextStyle(fontFamily: 'Poppins', fontSize: 20, fontWeight: FontWeight.w700)),
      ]),
    );
  }

  Widget _buildAiCard() {
    return GradientCard(
      gradient: AppColors.primaryGradient,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.auto_awesome, color: Colors.white, size: 22),
          const SizedBox(width: 8),
          const Text('AI Treatment Plan', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
        ]),
        const SizedBox(height: 12),
        const Text('Based on disease severity analysis, we recommend immediate fungicide application followed by preventive organic treatment. Expected recovery in 10-14 days.',
          style: TextStyle(fontFamily: 'Poppins', fontSize: 13, color: Colors.white70, height: 1.5)),
      ]),
    );
  }

  Widget _buildProductCard(String name, String type, String price, String rating, String usage, String imagePath) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              imagePath,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(name, style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600)),
              const SizedBox(height: 2),
              Text(usage, style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, color: AppColors.textSecondary)),
              const SizedBox(height: 6),
              Row(children: [
                Text(price, style: const TextStyle(fontFamily: 'Poppins', fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.primary)),
                const SizedBox(width: 10),
                const Icon(Icons.star_rounded, color: Colors.amber, size: 14),
                Text(' $rating', style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, fontWeight: FontWeight.w600)),
              ]),
            ]),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(10)),
            child: const Text('Buy', style: TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleCard() {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        _scheduleRow('Day 1', 'Apply Tricyclazole spray', AppColors.error),
        const Divider(height: 20),
        _scheduleRow('Day 3', 'Reduce irrigation, drain fields', AppColors.warning),
        const Divider(height: 20),
        _scheduleRow('Day 7', 'Second fungicide application', AppColors.info),
        const Divider(height: 20),
        _scheduleRow('Day 14', 'Apply neem oil preventive spray', AppColors.success),
      ]),
    );
  }

  Widget _scheduleRow(String day, String task, Color color) {
    return Row(children: [
      Container(
        width: 44, height: 44,
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
        child: Center(child: Text(day.split(' ')[1], style: TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w700, color: color))),
      ),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(day, style: TextStyle(fontFamily: 'Poppins', fontSize: 12, fontWeight: FontWeight.w600, color: color)),
        Text(task, style: const TextStyle(fontFamily: 'Poppins', fontSize: 13, color: AppColors.textSecondary)),
      ])),
    ]);
  }

  Widget _buildOrganicCard() {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _organicRow('Neem Oil Extract', '2ml per litre of water'),
        const Divider(height: 16),
        _organicRow('Trichoderma', 'Bio-control agent, 5g/L soil drench'),
        const Divider(height: 16),
        _organicRow('Pseudomonas', 'Seed treatment @ 10g/kg seeds'),
      ]),
    );
  }

  Widget _organicRow(String name, String desc) {
    return Row(children: [
      const Text('🌿', style: TextStyle(fontSize: 18)),
      const SizedBox(width: 10),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(name, style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600)),
        Text(desc, style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: AppColors.textSecondary)),
      ])),
    ]);
  }
}
