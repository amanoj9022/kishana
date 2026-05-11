import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class CommunityReportPage extends StatefulWidget {
  const CommunityReportPage({super.key});

  @override
  State<CommunityReportPage> createState() => _CommunityReportPageState();
}

class _CommunityReportPageState extends State<CommunityReportPage> {
  final _descController = TextEditingController();
  String _selectedDisease = 'Rice Blast';
  String _selectedSeverity = 'Medium';
  bool _isSubmitting = false;

  final _diseases = ['Rice Blast', 'Bacterial Blight', 'Brown Spot', 'Fall Armyworm', 'Leaf Curl', 'Aphids', 'Root Rot', 'Other'];
  final _severities = ['Low', 'Medium', 'High', 'Critical'];

  @override
  void dispose() {
    _descController.dispose();
    super.dispose();
  }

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
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                    child: const Icon(Icons.arrow_back_rounded, size: 20),
                  ),
                ),
                const SizedBox(width: 14),
                const Text('Report Disease', style: TextStyle(fontFamily: 'Poppins', fontSize: 20, fontWeight: FontWeight.w700)),
              ]),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Info card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.info.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.info.withOpacity(0.2)),
                      ),
                      child: Row(children: [
                        const Icon(Icons.info_outline_rounded, color: AppColors.info, size: 22),
                        const SizedBox(width: 12),
                        const Expanded(child: Text(
                          'Your report helps nearby farmers protect their crops. Location will be shared anonymously.',
                          style: TextStyle(fontFamily: 'Poppins', fontSize: 12, color: AppColors.info, height: 1.5),
                        )),
                      ]),
                    ),
                    const SizedBox(height: 24),

                    // Upload photo
                    const Text('Add Photo', style: TextStyle(fontFamily: 'Poppins', fontSize: 15, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: 160, width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.border, style: BorderStyle.solid),
                        ),
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(color: AppColors.primarySurface, shape: BoxShape.circle),
                            child: const Icon(Icons.camera_alt_rounded, color: AppColors.primary, size: 28),
                          ),
                          const SizedBox(height: 12),
                          const Text('Tap to add crop photo', style: TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
                        ]),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Disease dropdown
                    const Text('Disease / Pest Observed', style: TextStyle(fontFamily: 'Poppins', fontSize: 15, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      value: _selectedDisease,
                      onChanged: (v) => setState(() => _selectedDisease = v!),
                      style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, color: AppColors.textPrimary),
                      decoration: InputDecoration(
                        filled: true, fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: AppColors.border)),
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: AppColors.border)),
                      ),
                      items: _diseases.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
                    ),
                    const SizedBox(height: 20),

                    // Severity
                    const Text('Severity Level', style: TextStyle(fontFamily: 'Poppins', fontSize: 15, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 10),
                    Row(children: _severities.map((s) {
                      final sel = s == _selectedSeverity;
                      final color = _getSeverityColor(s);
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedSeverity = s),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: sel ? color.withOpacity(0.15) : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: sel ? color : AppColors.border),
                            ),
                            child: Center(child: Text(s, style: TextStyle(fontFamily: 'Poppins', fontSize: 12, fontWeight: FontWeight.w600, color: sel ? color : AppColors.textSecondary))),
                          ),
                        ),
                      );
                    }).toList()),
                    const SizedBox(height: 20),

                    // Description
                    const Text('Description', style: TextStyle(fontFamily: 'Poppins', fontSize: 15, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _descController,
                      maxLines: 4,
                      style: const TextStyle(fontFamily: 'Poppins', fontSize: 14),
                      decoration: InputDecoration(
                        hintText: 'Describe what you observed on your crops...',
                        filled: true, fillColor: Colors.white,
                        contentPadding: const EdgeInsets.all(16),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: AppColors.border)),
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: AppColors.border)),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Location
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
                      child: Row(children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.my_location_rounded, color: AppColors.primary, size: 20),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Location Detected', style: TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600)),
                          Text('Hubli, Karnataka (15.36, 75.12)', style: TextStyle(fontFamily: 'Poppins', fontSize: 12, color: AppColors.textSecondary)),
                        ])),
                        const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 22),
                      ]),
                    ),
                    const SizedBox(height: 32),

                    // Submit
                    SizedBox(
                      width: double.infinity, height: 56,
                      child: ElevatedButton(
                        onPressed: _isSubmitting ? null : _submitReport,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.error,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        child: _isSubmitting
                            ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                            : const Text('🚨 Submit Report', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                      ),
                    ),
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

  Color _getSeverityColor(String severity) {
    switch (severity) {
      case 'Low': return AppColors.success;
      case 'Medium': return AppColors.warning;
      case 'High': return AppColors.error;
      case 'Critical': return const Color(0xFFB71C1C);
      default: return AppColors.textSecondary;
    }
  }

  void _submitReport() async {
    setState(() => _isSubmitting = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _isSubmitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Disease report submitted! Nearby farmers will be alerted. 🚨', style: TextStyle(fontFamily: 'Poppins')),
          backgroundColor: AppColors.success,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      context.pop();
    }
  }
}
