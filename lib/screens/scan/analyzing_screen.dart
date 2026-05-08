import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app_theme.dart';
import '../../widgets/dot_grid_background.dart';
import '../../widgets/app_top_bar.dart';

class AnalyzingScreen extends StatefulWidget {
  final VoidCallback onComplete;
  const AnalyzingScreen({super.key, required this.onComplete});

  @override
  State<AnalyzingScreen> createState() => _AnalyzingScreenState();
}

class _AnalyzingScreenState extends State<AnalyzingScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _dotController;
  late AnimationController _progressController;

  int _completedSteps = 0;
  final _steps = [
    'Fast Fourier Transform (FFT)',
    'Harmonic Distortion Mapping',
    'Cylinder Mis-fire Identification',
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _dotController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..forward();

    _simulateProgress();
  }

  void _simulateProgress() async {
    await Future.delayed(const Duration(milliseconds: 1200));
    if (mounted) setState(() => _completedSteps = 1);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) setState(() => _completedSteps = 2);
    await Future.delayed(const Duration(milliseconds: 2000));
    if (mounted) {
      setState(() => _completedSteps = 3);
      await Future.delayed(const Duration(milliseconds: 600));
      widget.onComplete();
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _dotController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(),
      body: Stack(
        children: [
          // Side accent lines
          Positioned(
            left: 0, top: 0, bottom: 0,
            child: Container(
              width: 1,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x33B6C6ED), Colors.transparent, Color(0x33B6C6ED)],
                ),
              ),
            ),
          ),
          Positioned(
            right: 0, top: 0, bottom: 0,
            child: Container(
              width: 1,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x33B6C6ED), Colors.transparent, Color(0x33B6C6ED)],
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStatusHeader(),
                const SizedBox(height: 32),
                _buildVisualizationCanvas(),
                const SizedBox(height: 32),
                _buildDataGrid(),
                const SizedBox(height: 16),
                _buildHeuristicCard(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AnimatedBuilder(
              animation: _dotController,
              builder: (_, __) => Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary
                      .withOpacity(0.3 + _dotController.value * 0.7),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'SYSTEM ANALYSIS IN PROGRESS',
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 12, color: AppColors.primary, letterSpacing: 2),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Matching acoustic\nsignatures...',
          style: GoogleFonts.inter(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: AppColors.onSurface,
            letterSpacing: -0.56,
            height: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildVisualizationCanvas() {
    return AspectRatio(
      aspectRatio: 1,
      child: LineGridBackground(
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            border: Border.all(color: AppColors.outlineVariant),
            borderRadius: BorderRadius.circular(8),
          ),
          clipBehavior: Clip.hardEdge,
          child: Stack(
            children: [
              // Pulse ring
              AnimatedBuilder(
                animation: _pulseController,
                builder: (_, __) => Center(
                  child: Opacity(
                    opacity: (1 - _pulseController.value) * 0.2,
                    child: Transform.scale(
                      scale: 0.3 + _pulseController.value * 0.7,
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: AppColors.primary, width: 1),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // Center car icon
              Center(
                child: Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHighest,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.outlineVariant),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.15),
                        blurRadius: 40,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.directions_car,
                      size: 60, color: AppColors.primary),
                ),
              ),
              // Top-left HUD
              Positioned(
                top: 20,
                left: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('INPUT: ENGINE_AUDIO_L',
                        style: GoogleFonts.jetBrainsMono(
                            fontSize: 10, color: AppColors.outline, letterSpacing: 0.5)),
                    const SizedBox(height: 2),
                    Text('FREQ: 44.1kHz',
                        style: GoogleFonts.jetBrainsMono(
                            fontSize: 10, color: AppColors.onSurface, letterSpacing: 0.5)),
                  ],
                ),
              ),
              // Bottom-right HUD
              Positioned(
                bottom: 60,
                right: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('REFERENCE: V8_STD_04',
                        style: GoogleFonts.jetBrainsMono(
                            fontSize: 10, color: AppColors.outline, letterSpacing: 0.5)),
                    const SizedBox(height: 2),
                    Text('MATCH: 87.4%',
                        style: GoogleFonts.jetBrainsMono(
                            fontSize: 10, color: AppColors.onSurface, letterSpacing: 0.5)),
                  ],
                ),
              ),
              // Segmented loader
              Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: Center(
                  child: SizedBox(
                    width: 200,
                    child: AnimatedBuilder(
                      animation: _progressController,
                      builder: (_, __) {
                        final progress = _progressController.value;
                        return Row(
                          children: List.generate(8, (i) {
                            final filled = i / 8 < progress;
                            final partial = i / 8 < progress && (i + 1) / 8 >= progress;
                            return Expanded(
                              child: Container(
                                height: 6,
                                margin: const EdgeInsets.symmetric(horizontal: 1),
                                decoration: BoxDecoration(
                                  color: filled
                                      ? AppColors.primary
                                      : AppColors.primary.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            );
                          }),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDataGrid() {
    return Row(
      children: [
        Expanded(child: _buildDataCard('NEURAL CONFIDENCE', '0.942', 'SIGMA', AppColors.onSurface, AppColors.primary)),
        const SizedBox(width: 16),
        Expanded(child: _buildDataCardWithIcon('BUFFER STATUS', 'ACTIVE', AppColors.secondary)),
      ],
    );
  }

  Widget _buildDataCard(String label, String value, String unit, Color valueColor, Color unitColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 12, color: AppColors.outline, letterSpacing: 0.6)),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(value,
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 18, fontWeight: FontWeight.w500, color: valueColor)),
              const SizedBox(width: 4),
              Text(unit,
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 10, color: unitColor, letterSpacing: 0.5)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDataCardWithIcon(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 12, color: AppColors.outline, letterSpacing: 0.6)),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(value,
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 18, fontWeight: FontWeight.w500, color: color)),
              const SizedBox(width: 4),
              Icon(Icons.sync, color: color, size: 16),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeuristicCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHighest.withOpacity(0.5),
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('HEURISTIC SUB-SYSTEMS',
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 12, color: AppColors.onSurface, letterSpacing: 0.6)),
              Text('${_completedSteps} / ${_steps.length} Complete',
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 12, color: AppColors.primary, letterSpacing: 0.5)),
            ],
          ),
          const SizedBox(height: 12),
          ...List.generate(_steps.length, (i) {
            final done = i < _completedSteps;
            return _buildHeuristicStep(_steps[i], done, i < _steps.length - 1);
          }),
        ],
      ),
    );
  }

  Widget _buildHeuristicStep(String label, bool done, bool hasDivider) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              done
                  ? const Icon(Icons.check_circle, color: AppColors.primary, size: 16)
                  : Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: AppColors.primary.withOpacity(0.4), width: 2),
                      ),
                    ),
              const SizedBox(width: 12),
              Text(label,
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 12,
                      color: done ? AppColors.onSurfaceVariant : AppColors.onSurface,
                      letterSpacing: 0.3)),
            ],
          ),
        ),
        if (hasDivider)
          Divider(height: 1, color: AppColors.outlineVariant.withOpacity(0.3)),
      ],
    );
  }
}
