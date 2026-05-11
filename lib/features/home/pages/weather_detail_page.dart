import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/common_widgets.dart';

class WeatherDetailPage extends StatelessWidget {
  const WeatherDetailPage({super.key});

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
              // Header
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
                  const Text('Weather Details', style: TextStyle(fontFamily: 'Poppins', fontSize: 20, fontWeight: FontWeight.w700)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.refresh_rounded, color: AppColors.primary, size: 20),
                  ),
                ]),
              ),

              // Main weather card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: AppColors.weatherGradient,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [BoxShadow(color: const Color(0xFF1E88E5).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8))],
                ),
                child: Column(children: [
                  Row(children: [
                    const Icon(Icons.location_on_rounded, color: Colors.white70, size: 18),
                    const SizedBox(width: 6),
                    Text('Hubli, Karnataka', style: TextStyle(fontFamily: 'Poppins', fontSize: 14, color: Colors.white.withOpacity(0.85), fontWeight: FontWeight.w500)),
                  ]),
                  const SizedBox(height: 16),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('28°C', style: TextStyle(fontFamily: 'Poppins', fontSize: 56, fontWeight: FontWeight.w700, color: Colors.white, height: 1)),
                      const SizedBox(height: 4),
                      const Text('Partly Cloudy', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, color: Colors.white, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 4),
                      Text('Feels like 31°C', style: TextStyle(fontFamily: 'Poppins', fontSize: 13, color: Colors.white.withOpacity(0.7))),
                    ]),
                    const Text('⛅', style: TextStyle(fontSize: 72)),
                  ]),
                ]),
              ),
              const SizedBox(height: 20),

              // Detailed metrics
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(children: [
                  Expanded(child: _metricCard('💧', 'Humidity', '72%', AppColors.info)),
                  const SizedBox(width: 10),
                  Expanded(child: _metricCard('💨', 'Wind', '12 km/h', AppColors.primary)),
                  const SizedBox(width: 10),
                  Expanded(child: _metricCard('🌧️', 'Rain', '30%', const Color(0xFF7B1FA2))),
                ]),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(children: [
                  Expanded(child: _metricCard('🌡️', 'Dew Point', '22°C', AppColors.warning)),
                  const SizedBox(width: 10),
                  Expanded(child: _metricCard('☀️', 'UV Index', '6 (High)', AppColors.error)),
                  const SizedBox(width: 10),
                  Expanded(child: _metricCard('👁️', 'Visibility', '10 km', AppColors.success)),
                ]),
              ),
              const SizedBox(height: 24),

              // Hourly forecast
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text('Hourly Forecast', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 110,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    _hourlyItem('Now', '28°', '⛅', true),
                    _hourlyItem('1PM', '30°', '☀️', false),
                    _hourlyItem('2PM', '31°', '☀️', false),
                    _hourlyItem('3PM', '29°', '🌤️', false),
                    _hourlyItem('4PM', '27°', '⛅', false),
                    _hourlyItem('5PM', '25°', '🌥️', false),
                    _hourlyItem('6PM', '23°', '🌧️', false),
                    _hourlyItem('7PM', '22°', '🌧️', false),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 7-day forecast
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text('7-Day Forecast', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GlassCard(
                  padding: const EdgeInsets.all(4),
                  child: Column(children: [
                    _dayRow('Today', '⛅', '28°', '22°', true),
                    _dayRow('Tue', '☀️', '31°', '24°', false),
                    _dayRow('Wed', '🌤️', '29°', '23°', false),
                    _dayRow('Thu', '🌧️', '25°', '21°', false),
                    _dayRow('Fri', '⛈️', '23°', '19°', false),
                    _dayRow('Sat', '🌤️', '27°', '21°', false),
                    _dayRow('Sun', '☀️', '30°', '23°', false),
                  ]),
                ),
              ),

              const SizedBox(height: 24),

              // Agriculture advisory
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text('🌾 Farm Advisory', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GlassCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(children: [
                    _advisoryRow('Irrigation', 'Reduce watering - rain expected Thursday', AppColors.info),
                    const SizedBox(height: 10),
                    _advisoryRow('Disease Risk', 'High humidity may cause fungal growth', AppColors.warning),
                    const SizedBox(height: 10),
                    _advisoryRow('Harvesting', 'Good conditions for next 2 days', AppColors.success),
                  ]),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _metricCard(String emoji, String label, String value, Color color) {
    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(children: [
        Text(emoji, style: const TextStyle(fontSize: 22)),
        const SizedBox(height: 6),
        Text(value, style: TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w700, color: color)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontFamily: 'Poppins', fontSize: 10, color: AppColors.textSecondary)),
      ]),
    );
  }

  Widget _hourlyItem(String time, String temp, String emoji, bool isNow) {
    return Container(
      width: 70,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isNow ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isNow ? AppColors.primary : AppColors.border),
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(time, style: TextStyle(fontFamily: 'Poppins', fontSize: 11, fontWeight: FontWeight.w600, color: isNow ? Colors.white : AppColors.textSecondary)),
        const SizedBox(height: 6),
        Text(emoji, style: const TextStyle(fontSize: 22)),
        const SizedBox(height: 6),
        Text(temp, style: TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w700, color: isNow ? Colors.white : AppColors.textPrimary)),
      ]),
    );
  }

  Widget _dayRow(String day, String emoji, String high, String low, bool isToday) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(children: [
        SizedBox(width: 50, child: Text(day, style: TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: isToday ? FontWeight.w700 : FontWeight.w500, color: isToday ? AppColors.primary : AppColors.textPrimary))),
        Text(emoji, style: const TextStyle(fontSize: 22)),
        const Spacer(),
        Text(high, style: const TextStyle(fontFamily: 'Poppins', fontSize: 15, fontWeight: FontWeight.w700)),
        const SizedBox(width: 16),
        Text(low, style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, color: AppColors.textHint)),
      ]),
    );
  }

  Widget _advisoryRow(String title, String desc, Color color) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: 6, height: 6, margin: const EdgeInsets.only(top: 7), decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600, color: color)),
        Text(desc, style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: AppColors.textSecondary)),
      ])),
    ]);
  }
}
