import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app_theme.dart';
import '../../widgets/waveform_painter.dart';
import '../../widgets/app_top_bar.dart';

class AcousticAnalysisScreen extends StatefulWidget {
  final VoidCallback onListen;
  const AcousticAnalysisScreen({super.key, required this.onListen});

  @override
  State<AcousticAnalysisScreen> createState() => _AcousticAnalysisScreenState();
}

class _AcousticAnalysisScreenState extends State<AcousticAnalysisScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _waveController;
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 32),
            _buildWaveformViewport(),
            const SizedBox(height: 16),
            _buildMetricsGrid(),
            const SizedBox(height: 32),
            _buildListenButton(),
            const SizedBox(height: 32),
            _buildInfoCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Text(
          'Acoustic Analysis',
          style: GoogleFonts.inter(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: AppColors.onSurface,
            letterSpacing: -0.56,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Keep phone near engine for optimal capture.',
          style: GoogleFonts.inter(fontSize: 16, color: AppColors.onSurfaceVariant),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildWaveformViewport() {
    return Container(
      width: double.infinity,
      height: 160,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(4),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          // Grid background
          CustomPaint(
            size: const Size(double.infinity, 160),
            painter: _WaveformGridPainter(),
          ),
          // Live waveform
          AnimatedBuilder(
            animation: _waveController,
            builder: (_, __) {
              return CustomPaint(
                size: const Size(double.infinity, 160),
                painter: AnimatedWaveformPainter(
                  phase: _waveController.value * 2 * pi,
                ),
              );
            },
          ),
          // RECORDING indicator
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerHighest.withOpacity(0.85),
                border: Border.all(color: AppColors.outlineVariant),
                borderRadius: BorderRadius.circular(2),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _BlinkingDot(color: AppColors.error),
                  const SizedBox(width: 4),
                  Text('RECORDING',
                      style: GoogleFonts.jetBrainsMono(
                          fontSize: 10, color: AppColors.onSurface, letterSpacing: 0.5)),
                ],
              ),
            ),
          ),
          // Live feed watermark
          Center(
            child: Text('Live Feed active',
                style: GoogleFonts.jetBrainsMono(
                    fontSize: 12,
                    color: AppColors.onSurface.withOpacity(0.1),
                    letterSpacing: 2)),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return Row(
      children: [
        Expanded(child: _buildMetricCard('ENGINE RPM', '2,450', AppColors.primary, 0.45)),
        const SizedBox(width: 12),
        Expanded(child: _buildMetricCard('AMPLITUDE', '84.2 dB', AppColors.secondary, 0.70)),
      ],
    );
  }

  Widget _buildMetricCard(String label, String value, Color valueColor, double progress) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 12, color: AppColors.onSurfaceVariant, letterSpacing: 0.6)),
          const SizedBox(height: 4),
          Text(value,
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 20, fontWeight: FontWeight.w600, color: valueColor)),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: AppColors.surfaceContainerHighest,
              color: valueColor.withOpacity(0.6),
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListenButton() {
    return GestureDetector(
      onTap: () {
        setState(() => _isListening = !_isListening);
        if (_isListening) {
          Future.delayed(const Duration(seconds: 3), () {
            if (mounted && _isListening) widget.onListen();
          });
        }
      },
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              // Glow
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withOpacity(_isListening ? 0.15 : 0.05),
                ),
              ),
              // Button
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryContainer,
                  border: Border.all(
                    color: AppColors.primary.withOpacity(_isListening ? 0.6 : 0.2),
                    width: 4,
                  ),
                ),
                child: Icon(
                  _isListening ? Icons.mic : Icons.mic_none,
                  size: 40,
                  color: AppColors.onPrimaryContainer,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _isListening ? 'LISTENING...' : 'LISTEN',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.info_outline, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Diagnostics Protocol',
                    style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurface)),
                const SizedBox(height: 4),
                Text(
                  'Analyzing frequency patterns for anomalies in valve timing and injector performance. Stay still for 10 seconds.',
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 12, color: AppColors.onSurfaceVariant, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WaveformGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF2C2C2E)
      ..strokeWidth = 0.5;
    const spacing = 20.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _BlinkingDot extends StatefulWidget {
  final Color color;
  const _BlinkingDot({required this.color});

  @override
  State<_BlinkingDot> createState() => _BlinkingDotState();
}

class _BlinkingDotState extends State<_BlinkingDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => Container(
        width: 6,
        height: 6,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.color.withOpacity(0.3 + _ctrl.value * 0.7),
        ),
      ),
    );
  }
}
