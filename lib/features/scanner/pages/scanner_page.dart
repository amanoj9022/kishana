import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:typed_data';
import 'dart:convert';
import 'package:image_picker/image_picker.dart';
import 'package:camera/camera.dart';
import '../../../core/theme/app_colors.dart';
import '../providers/scanner_provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:camera/camera.dart';
import '../../../core/theme/app_colors.dart';

class ScannerPage extends ConsumerStatefulWidget {
  const ScannerPage({super.key});

  @override
  ConsumerState<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends ConsumerState<ScannerPage>
    with TickerProviderStateMixin {
  bool _isScanning = false;
  bool _imageSelected = false;
  Uint8List? _imageBytes;
  final ImagePicker _picker = ImagePicker();
  
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (image != null) {
        final bytes = await image.readAsBytes();
        setState(() {
          _imageBytes = bytes;
          _imageSelected = true;
        });
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    _initCamera();
    _pulseController = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  Future<void> _initCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras != null && _cameras!.isNotEmpty) {
        _cameraController = CameraController(_cameras![0], ResolutionPreset.medium);
        await _cameraController!.initialize();
        if (mounted) {
          setState(() {});
        }
      }
    } catch (e) {
      debugPrint('Error initializing camera: $e');
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1A0F),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(child: _buildCameraArea()),
            _buildControls(),
          ],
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
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 22),
            ),
          ),
          const Spacer(),
          const Text('AI Crop Scanner', style: TextStyle(
            fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white,
          )),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.flash_auto_rounded, color: Colors.white, size: 22),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraArea() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _pulseAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _isScanning ? _pulseAnimation.value : 1.0,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A2E1A),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: _isScanning ? AppColors.primaryLight.withOpacity(0.6) : Colors.white.withOpacity(0.1),
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: _imageSelected
                        ? (_imageBytes != null 
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(26),
                                child: Image.memory(
                                  _imageBytes!,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                ),
                              )
                            : const Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('🌿', style: TextStyle(fontSize: 72)),
                                  SizedBox(height: 12),
                                  Text('Crop Image Selected', style: TextStyle(
                                    fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white70,
                                  )),
                                ],
                              ))
                        : (_cameraController != null && _cameraController!.value.isInitialized)
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(26),
                                child: SizedBox(
                                  width: double.infinity,
                                  height: double.infinity,
                                  child: CameraPreview(_cameraController!),
                                ),
                              )
                            : const Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.camera_alt_rounded, color: Colors.white24, size: 64),
                                  SizedBox(height: 16),
                                  Text('Connecting to camera...',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(fontFamily: 'Poppins', fontSize: 15, color: Colors.white38, fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                  ),
                ),
              );
            },
          ),
          if (_isScanning)
            Positioned(
              bottom: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.9), borderRadius: BorderRadius.circular(24)),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)),
                    SizedBox(width: 10),
                    Text('Analyzing with CNN + ViT...', style: TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      child: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _chip('🦠 Disease', true), const SizedBox(width: 8),
                _chip('🐛 Pest', false), const SizedBox(width: 8),
                _chip('🧪 Nutrient', false), const SizedBox(width: 8),
                _chip('💧 Water', false),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => _pickImage(ImageSource.gallery),
                  child: Container(
                    height: 56,
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
                    child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(Icons.photo_library_rounded, color: Colors.white70, size: 22),
                      SizedBox(width: 8),
                      Text('Gallery', style: TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white70)),
                    ]),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: GestureDetector(
                  onTap: _handlePrimaryButton,
                  child: Container(
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: _isScanning ? null : AppColors.primaryGradient,
                      color: _isScanning ? AppColors.error : null,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(child: Text(
                      _isScanning ? 'Stop' : _imageSelected ? '🔬 Analyze' : '📸 Capture',
                      style: const TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                    )),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, bool sel) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: sel ? AppColors.primary : Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label, style: TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600, color: sel ? Colors.white : Colors.white70)),
    );
  }

  void _handlePrimaryButton() async {
    if (_isScanning) {
      setState(() => _isScanning = false);
      return;
    }
    if (!_imageSelected) {
      if (_cameraController != null && _cameraController!.value.isInitialized) {
        try {
          final XFile file = await _cameraController!.takePicture();
          final bytes = await file.readAsBytes();
          setState(() {
            _imageBytes = bytes;
            _imageSelected = true;
          });
        } catch (e) {
          debugPrint('Error capturing: $e');
        }
      } else {
        await _pickImage(ImageSource.camera);
      }
    } else {
      if (_imageBytes == null) return;
      setState(() { _isScanning = true; });
      final base64Image = base64Encode(_imageBytes!);
      
      final result = await ref.read(scannerProvider.notifier).startScan(base64Image);
      
      if (mounted) {
        setState(() => _isScanning = false);
        if (result != null) {
          context.push('/detection-result');
        } else {
          final error = ref.read(scannerProvider).error;
          if (error != null) {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                backgroundColor: const Color(0xFF1A2E1A),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 64),
                    const SizedBox(height: 16),
                    Text(
                      error,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () {
                          setState(() { _imageSelected = false; _imageBytes = null; });
                          Navigator.of(ctx).pop();
                        },
                        child: const Text('Try Again', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
                      ),
                    )
                  ],
                ),
              ),
            );
          }
        }
      }
    }
  }
}
