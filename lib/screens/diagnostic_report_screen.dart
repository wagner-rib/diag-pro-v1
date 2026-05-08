import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../app_theme.dart';
import '../widgets/waveform_painter.dart';
import '../widgets/app_top_bar.dart';

class DiagnosticReportScreen extends StatelessWidget {
  final bool isFromScan;
  const DiagnosticReportScreen({super.key, this.isFromScan = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAlertHero(),
            const SizedBox(height: 16),
            _buildBreakdownGrid(),
            const SizedBox(height: 16),
            _buildProtocolsSection(),
            const SizedBox(height: 16),
            _buildImageReference(),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertHero() {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          // Warning badge
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.tertiaryContainer.withOpacity(0.15),
                border: Border.all(
                    color: AppColors.tertiaryContainer.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'WARNING ORANGE',
                style: GoogleFonts.jetBrainsMono(
                    fontSize: 10,
                    color: AppColors.tertiaryFixedDim,
                    letterSpacing: 0.5),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ACTIVE DIAGNOSTIC CODE',
                    style: GoogleFonts.jetBrainsMono(
                        fontSize: 12,
                        color: AppColors.outline,
                        letterSpacing: 0.6)),
                const SizedBox(height: 8),
                Text('SPARK PLUG MISFIRE',
                    style: GoogleFonts.inter(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: AppColors.onSurface,
                      letterSpacing: -0.5,
                    )),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text('92%',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 28,
                          fontWeight: FontWeight.w500,
                          color: AppColors.tertiaryContainer,
                        )),
                    const SizedBox(width: 8),
                    Text('MATCH CONFIDENCE',
                        style: GoogleFonts.jetBrainsMono(
                            fontSize: 12,
                            color: AppColors.onSurfaceVariant,
                            letterSpacing: 0.5)),
                  ],
                ),
                const SizedBox(height: 12),
                // Orange waveform
                Container(
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest,
                    border: Border.all(color: AppColors.outlineVariant),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Stack(
                    children: [
                      CustomPaint(
                        size: const Size(double.infinity, 80),
                        painter: _SmallDotGridPainter(),
                      ),
                      CustomPaint(
                        size: const Size(double.infinity, 80),
                        painter: OrangeWaveformPainter(),
                      ),
                      Positioned(
                        left: 8,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: Text('CYLINDER 3',
                              style: GoogleFonts.jetBrainsMono(
                                  fontSize: 9,
                                  color: AppColors.outline,
                                  letterSpacing: 0.5)),
                        ),
                      ),
                      Positioned(
                        right: 8,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: Text('INTERMITTENT SIGNAL LOSS',
                              style: GoogleFonts.jetBrainsMono(
                                  fontSize: 9,
                                  color: AppColors.tertiaryContainer,
                                  letterSpacing: 0.3)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownGrid() {
    return Column(
      children: [
        _buildProbableCauseCard(),
        const SizedBox(height: 12),
        _buildEfficiencyImpactCard(),
      ],
    );
  }

  Widget _buildProbableCauseCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.error, color: AppColors.tertiaryContainer, size: 18),
              const SizedBox(width: 8),
              Text('PROBABLE CAUSE',
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 12,
                      color: AppColors.onSurface,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Electrode erosion or heavy carbon fouling detected in cylinder bank 1. Resistance levels exceed operational threshold (15.4kΩ).',
            style: GoogleFonts.inter(
                fontSize: 16, color: AppColors.onSurfaceVariant, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildEfficiencyImpactCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.analytics, color: AppColors.primary, size: 18),
              const SizedBox(width: 8),
              Text('EFFICIENCY IMPACT',
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 12,
                      color: AppColors.onSurface,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('FUEL ECONOMY',
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 12,
                      color: AppColors.onSurfaceVariant,
                      letterSpacing: 0.5)),
              Text('-12.4%',
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 12, color: AppColors.error, letterSpacing: 0.5)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: 0.124,
              backgroundColor: AppColors.surfaceContainerHighest,
              color: AppColors.error,
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProtocolsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text('PROTOCOLS & ACTIONS',
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 12,
                  color: AppColors.outline,
                  letterSpacing: 2)),
        ),
        _buildActionCard(
          icon: Icons.build,
          iconColor: AppColors.primary,
          title: 'Replace Plugs',
          subtitle: 'PRIMARY RESOLUTION PATHWAY',
        ),
        const SizedBox(height: 12),
        _buildActionCard(
          icon: Icons.location_on,
          iconColor: AppColors.secondary,
          title: 'Locate Service Center',
          subtitle: '3 AUTHORIZED LOCATIONS NEARBY',
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              border: Border.all(color: iconColor.withOpacity(0.3)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurface)),
                Text(subtitle,
                    style: GoogleFonts.jetBrainsMono(
                        fontSize: 12,
                        color: AppColors.onSurfaceVariant,
                        letterSpacing: 0.5)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.outline),
        ],
      ),
    );
  }

  Widget _buildImageReference() {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          // Simulated spark plug image with gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF1A1A1A),
                  Color(0xFF2D2A24),
                  Color(0xFF1A1A1A),
                ],
              ),
            ),
            child: Center(
              child: Icon(Icons.electrical_services,
                  size: 80, color: AppColors.outline.withOpacity(0.3)),
            ),
          ),
          // Gradient overlay
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0xCC0C0E12)],
              ),
            ),
          ),
          // Label
          Positioned(
            bottom: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              color: AppColors.background.withOpacity(0.8),
              child: Text('FIG 4.2: COMPONENT ORIENTATION',
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 10,
                      color: AppColors.onSurface,
                      letterSpacing: 0.5)),
            ),
          ),
        ],
      ),
    );
  }
}

class _SmallDotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF2C2C2E).withOpacity(0.8)
      ..strokeCap = StrokeCap.round;
    const spacing = 16.0;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 0.5, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
