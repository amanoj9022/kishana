import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/common_widgets.dart';

class ProductDetailPage extends StatelessWidget {
  final String productId;
  const ProductDetailPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(children: [
                GestureDetector(
                  onTap: () => context.pop(),
                  child: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                    child: const Icon(Icons.arrow_back_rounded, size: 20)),
                ),
                const Spacer(),
                Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.favorite_border_rounded, color: AppColors.error, size: 22)),
                const SizedBox(width: 8),
                Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.share_rounded, size: 22)),
              ]),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  // Product Image
                  Container(
                    height: 220, width: double.infinity,
                    decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(24)),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset('assets/images/products/npk.png', fit: BoxFit.cover),
                  ),
                  const SizedBox(height: 20),
                  // Name & Price
                  const Text('NPK 19-19-19 Premium', style: TextStyle(fontFamily: 'Poppins', fontSize: 22, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  const Text('Premium Water-Soluble Fertilizer', style: TextStyle(fontFamily: 'Poppins', fontSize: 14, color: AppColors.textSecondary)),
                  const SizedBox(height: 12),
                  Row(children: [
                    const Text('₹850', style: TextStyle(fontFamily: 'Poppins', fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.primary)),
                    const SizedBox(width: 10),
                    const Text('₹999', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, color: AppColors.textHint, decoration: TextDecoration.lineThrough)),
                    const SizedBox(width: 10),
                    Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: AppColors.success.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                      child: const Text('15% OFF', style: TextStyle(fontFamily: 'Poppins', fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.success))),
                  ]),
                  const SizedBox(height: 16),
                  // Rating
                  Row(children: [
                    ...List.generate(5, (i) => Icon(i < 4 ? Icons.star_rounded : Icons.star_half_rounded, color: Colors.amber, size: 20)),
                    const SizedBox(width: 8),
                    const Text('4.5 (234 reviews)', style: TextStyle(fontFamily: 'Poppins', fontSize: 13, color: AppColors.textSecondary)),
                  ]),
                  const SizedBox(height: 20),
                  // Description
                  const Text('Description', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  const Text('High-quality NPK 19-19-19 water-soluble fertilizer provides balanced nutrition for all crops. Ideal for foliar application and fertigation. Promotes healthy growth, flowering, and fruiting.',
                    style: TextStyle(fontFamily: 'Poppins', fontSize: 13, height: 1.6, color: AppColors.textSecondary)),
                  const SizedBox(height: 20),
                  // Reviews
                  const Text('Reviews', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  _review('Farmer Raju', '4.5', 'Excellent results on my tomato crop. Highly recommend!'),
                  const SizedBox(height: 10),
                  _review('Kiran M.', '5.0', 'Best fertilizer I have used. Crop yield increased by 30%.'),
                  const SizedBox(height: 32),
                ]),
              ),
            ),
            // Bottom Buy Bar
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: AppColors.shadow.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, -4))]),
              child: SafeArea(
                top: false,
                child: Row(children: [
                  Expanded(
                    child: OutlinedButton(onPressed: () {}, child: const Text('Add to Cart')),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(onPressed: () {}, child: const Text('Buy Now', style: TextStyle(color: Colors.white))),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _review(String name, String rating, String text) {
    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          CircleAvatar(radius: 16, backgroundColor: AppColors.primarySurface, child: Text(name[0], style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 13))),
          const SizedBox(width: 10),
          Text(name, style: const TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600)),
          const Spacer(),
          const Icon(Icons.star_rounded, color: Colors.amber, size: 14),
          Text(' $rating', style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, fontWeight: FontWeight.w600)),
        ]),
        const SizedBox(height: 8),
        Text(text, style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: AppColors.textSecondary)),
      ]),
    );
  }
}
