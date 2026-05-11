import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/common_widgets.dart';

class ForecastPage extends StatelessWidget {
  const ForecastPage({super.key});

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
                    _buildWeatherDashboard(),
                    const SizedBox(height: 20),
                    const Text('Disease Risk Forecast', style: TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    _buildRiskCards(),
                    const SizedBox(height: 20),
                    const Text('7-Day Outlook', style: TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    _buildWeekForecast(),
                    const SizedBox(height: 20),
                    const Text('Preventive Measures', style: TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    _buildPreventiveMeasures(),
                    const SizedBox(height: 20),
                    _buildUploadSection(),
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
        const Text('Disease Forecast', style: TextStyle(fontFamily: 'Poppins', fontSize: 20, fontWeight: FontWeight.w700)),
      ]),
    );
  }

  Widget _buildWeatherDashboard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(gradient: AppColors.weatherGradient, borderRadius: BorderRadius.circular(24)),
      child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          _weatherBox('🌡️', '28°C', 'Temperature'),
          _weatherBox('💧', '78%', 'Humidity'),
          _weatherBox('🌬️', '14 km/h', 'Wind'),
          _weatherBox('🌱', '62%', 'Soil Moist.'),
        ]),
      ]),
    );
  }

  Widget _weatherBox(String emoji, String value, String label) {
    return Column(children: [
      Text(emoji, style: const TextStyle(fontSize: 24)),
      const SizedBox(height: 6),
      Text(value, style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
      Text(label, style: TextStyle(fontFamily: 'Poppins', fontSize: 10, color: Colors.white.withOpacity(0.7))),
    ]);
  }

  Widget _buildRiskCards() {
    return Column(children: [
      _riskCard('Rice Blast', 'High Risk', '78%', AppColors.error, 'Next 3 days - Favorable conditions detected'),
      const SizedBox(height: 10),
      _riskCard('Bacterial Leaf Blight', 'Medium Risk', '45%', AppColors.warning, 'Next 5 days - Monitor humidity levels'),
      const SizedBox(height: 10),
      _riskCard('Brown Spot', 'Low Risk', '15%', AppColors.success, 'Next 10 days - Conditions unfavorable'),
    ]);
  }

  Widget _riskCard(String disease, String level, String prob, Color color, String desc) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(children: [
        Container(
          width: 50, height: 50,
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(14)),
          child: Center(child: Text(prob, style: TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w700, color: color))),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(disease, style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600)),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
              child: Text(level, style: TextStyle(fontFamily: 'Poppins', fontSize: 11, fontWeight: FontWeight.w600, color: color)),
            ),
          ]),
          const SizedBox(height: 4),
          Text(desc, style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: AppColors.textSecondary)),
        ])),
      ]),
    );
  }

  Widget _buildWeekForecast() {
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final temps = ['28°', '30°', '27°', '25°', '29°', '31°', '26°'];
    final icons = ['☀️', '⛅', '🌧️', '🌧️', '⛅', '☀️', '🌤️'];
    final risks = [0.3, 0.5, 0.8, 0.9, 0.6, 0.2, 0.4];

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(7, (i) => Column(children: [
          Text(days[i], style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          Text(icons[i], style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 6),
          Text(temps[i], style: const TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Container(
            width: 6, height: 40,
            decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(3)),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: 6, height: 40 * risks[i],
                decoration: BoxDecoration(
                  color: risks[i] > 0.7 ? AppColors.error : risks[i] > 0.4 ? AppColors.warning : AppColors.success,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ])),
      ),
    );
  }

  Widget _buildPreventiveMeasures() {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        _measure('💧', 'Reduce water', 'Maintain 2-3cm water level only'),
        const Divider(height: 16),
        _measure('🧪', 'Apply potassium', 'K₂O @ 20kg/acre strengthens immunity'),
        const Divider(height: 16),
        _measure('🌬️', 'Improve ventilation', 'Maintain proper spacing between plants'),
      ]),
    );
  }

  Widget _measure(String emoji, String title, String desc) {
    return Row(children: [
      Text(emoji, style: const TextStyle(fontSize: 20)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600)),
        Text(desc, style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: AppColors.textSecondary)),
      ])),
    ]);
  }

  Widget _buildUploadSection() {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Column(children: [
        const Icon(Icons.cloud_upload_rounded, color: AppColors.primary, size: 40),
        const SizedBox(height: 12),
        const Text('Upload for Custom Forecast', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w700), textAlign: TextAlign.center),
        const SizedBox(height: 6),
        const Text('Upload soil & crop images for personalized AI predictions', style: TextStyle(fontFamily: 'Poppins', fontSize: 13, color: AppColors.textSecondary), textAlign: TextAlign.center),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(child: OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.image_rounded, size: 18), label: const Text('Soil'))),
          const SizedBox(width: 10),
          Expanded(child: OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.grass_rounded, size: 18), label: const Text('Crop'))),
        ]),
      ]),
    );
  }
}
