import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/common_widgets.dart';

class MarketplacePage extends StatefulWidget {
  const MarketplacePage({super.key});

  @override
  State<MarketplacePage> createState() => _MarketplacePageState();
}

class _MarketplacePageState extends State<MarketplacePage> {
  int _selectedCategory = 0;
  final _categories = ['All', 'Fertilizers', 'Pesticides', 'Seeds', 'Bio', 'Equipment'];

  final _products = [
    _Product('NPK 19-19-19', 'Premium Fertilizer', '₹850', '₹999', '4.5', 'fertilizer', 'assets/images/products/npk.png'),
    _Product('Neem Oil 100%', 'Organic Pesticide', '₹420', '₹550', '4.7', 'pesticide', 'assets/images/products/neem.png'),
    _Product('Hybrid Tomato Seeds', 'High Yield Variety', '₹320', '₹400', '4.3', 'seeds', 'assets/images/products/seeds.png'),
    _Product('Trichoderma Viride', 'Bio-Fungicide', '₹280', '₹350', '4.6', 'bio', 'assets/images/products/bio.png'),
    _Product('Urea 46-0-0', 'Nitrogen Fertilizer', '₹650', '₹750', '4.2', 'fertilizer', 'assets/images/products/urea.png'),
    _Product('DAP 18-46-0', 'Phosphorus Rich', '₹1,200', '₹1,400', '4.4', 'fertilizer', 'assets/images/products/dap.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildSearchBar(),
            _buildCategories(),
            Expanded(child: _buildProductGrid()),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/cart'),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.shopping_cart_rounded, color: Colors.white),
        label: const Text('Cart (3)', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, color: Colors.white)),
      ),
    );
  }

  Widget _buildHeader() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(children: [
        Text('🛒', style: TextStyle(fontSize: 26)),
        SizedBox(width: 10),
        Text('Agri Marketplace', style: TextStyle(fontFamily: 'Poppins', fontSize: 22, fontWeight: FontWeight.w700)),
      ]),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: TextField(
        style: const TextStyle(fontFamily: 'Poppins', fontSize: 14),
        decoration: InputDecoration(
          hintText: 'Search fertilizers, seeds, pesticides...',
          prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textHint),
          filled: true, fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: AppColors.border)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: AppColors.border)),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final sel = index == _selectedCategory;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = index),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                color: sel ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: sel ? AppColors.primary : AppColors.border),
              ),
              child: Center(child: Text(_categories[index], style: TextStyle(
                fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600,
                color: sel ? Colors.white : AppColors.textSecondary,
              ))),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, crossAxisSpacing: 14, mainAxisSpacing: 14, childAspectRatio: 0.72,
      ),
      itemCount: _products.length,
      itemBuilder: (context, index) {
        final p = _products[index];
        return GestureDetector(
          onTap: () => context.push('/product/${index}'),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border.withOpacity(0.5)),
              boxShadow: [BoxShadow(color: AppColors.shadow.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Image
                Container(
                  height: 110,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    p.imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(p.name, style: const TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 2),
                    Text(p.desc, style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 8),
                    Row(children: [
                      Text(p.price, style: const TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.primary)),
                      const SizedBox(width: 6),
                      Text(p.originalPrice, style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, color: AppColors.textHint, decoration: TextDecoration.lineThrough)),
                    ]),
                    const SizedBox(height: 6),
                    Row(children: [
                      const Icon(Icons.star_rounded, color: Colors.amber, size: 14),
                      Text(' ${p.rating}', style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, fontWeight: FontWeight.w600)),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(8)),
                        child: const Icon(Icons.add_rounded, color: AppColors.primary, size: 16),
                      ),
                    ]),
                  ]),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _getEmoji(String type) {
    switch (type) {
      case 'fertilizer': return '🧪';
      case 'pesticide': return '🌿';
      case 'seeds': return '🌱';
      case 'bio': return '🦠';
      case 'equipment': return '🔧';
      default: return '📦';
    }
  }
}

class _Product {
  final String name, desc, price, originalPrice, rating, type, imageUrl;
  _Product(this.name, this.desc, this.price, this.originalPrice, this.rating, this.type, this.imageUrl);
}
