import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../app_theme.dart';
import '../widgets/dot_grid_background.dart';
import '../widgets/waveform_painter.dart';
import '../widgets/app_top_bar.dart';

class GarageScreen extends StatelessWidget {
  const GarageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(),
      body: DotGridBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildFeaturedGrid(),
              const SizedBox(height: 32),
              _buildDiagnosticLogSection(),
              const SizedBox(height: 16),
              _buildWaveformFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Fleet Inventory',
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurface,
                  letterSpacing: -0.56,
                )),
            const SizedBox(height: 2),
            Text('SYSTEM_ROOT / GARAGE_MODULE',
                style: GoogleFonts.jetBrainsMono(
                    fontSize: 12,
                    color: AppColors.onSurfaceVariant.withOpacity(0.7),
                    letterSpacing: 0.6)),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.add, color: AppColors.onPrimary, size: 18),
              const SizedBox(width: 4),
              Text('ADD VEHICLE',
                  style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onPrimary)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedGrid() {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 3, child: _buildActiveVehicleCard()),
            const SizedBox(width: 12),
            Expanded(child: _buildHealthGauge()),
          ],
        ),
      ],
    );
  }

  Widget _buildActiveVehicleCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                color: AppColors.primaryContainer,
                child: Text('ACTIVE_UNIT',
                    style: GoogleFonts.jetBrainsMono(
                        fontSize: 10,
                        color: AppColors.onPrimaryContainer,
                        letterSpacing: 0.5)),
              ),
              const SizedBox(width: 8),
              Text('ID: 992-GT3-RS',
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 10,
                      color: AppColors.onSurfaceVariant,
                      letterSpacing: 0.5)),
            ],
          ),
          const SizedBox(height: 8),
          Text('2023 Porsche\n911 GT3 RS',
              style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurface,
                  height: 1.2)),
          const SizedBox(height: 8),
          Text(
            'Last scan completed 4 hours ago. All telemetry systems operating within nominal peak performance parameters.',
            style: GoogleFonts.inter(
                fontSize: 13, color: AppColors.onSurfaceVariant, height: 1.4),
          ),
          const SizedBox(height: 12),
          // Car visual representation
          Container(
            height: 80,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHighest,
              border: Border.all(color: AppColors.outlineVariant),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Center(
              child: Icon(Icons.directions_car,
                  size: 50, color: AppColors.outline),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildStatBox('MIL_STATUS', 'OK', AppColors.primary)),
              const SizedBox(width: 8),
              Expanded(child: _buildStatBox('DTC_COUNT', '00', AppColors.onSurface)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatBox(String label, String value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.background.withOpacity(0.5),
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 10,
                  color: AppColors.onSurfaceVariant,
                  letterSpacing: 0.5)),
          const SizedBox(height: 2),
          Text(value,
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 18, fontWeight: FontWeight.w500, color: valueColor)),
        ],
      ),
    );
  }

  Widget _buildHealthGauge() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          Text('FLEET_INTEGRITY',
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 10,
                  color: AppColors.onSurfaceVariant,
                  letterSpacing: 0.5),
              textAlign: TextAlign.center),
          const SizedBox(height: 16),
          SizedBox(
            width: 90,
            height: 90,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(90, 90),
                  painter: const CircularGaugePainter(percentage: 94),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('94%',
                        style: GoogleFonts.jetBrainsMono(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: AppColors.onSurface)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text('OPERATIONAL',
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 10,
                  color: AppColors.onSurface.withOpacity(0.5),
                  letterSpacing: 0.5),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildDiagnosticLogSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.history, color: AppColors.secondary, size: 20),
            const SizedBox(width: 8),
            Text('Diagnostic Log',
                style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurface)),
          ],
        ),
        const SizedBox(height: 16),
        _buildLogEntry(
          icon: Icons.directions_car,
          name: 'Audi RS6 Avant',
          date: 'OCT 24, 2023 · VIN: 2441-XJ',
          statusLabel: 'CRITICAL ERROR',
          statusColor: AppColors.error,
          description: 'P0300: Random or Multiple Cylinder Misfire Detected',
          badgeText: 'FAIL',
          badgeBg: AppColors.errorContainer,
          badgeFg: AppColors.onErrorContainer,
        ),
        const SizedBox(height: 8),
        _buildLogEntry(
          icon: Icons.electric_car,
          name: 'Tesla Model S Plaid',
          date: 'OCT 20, 2023 · VIN: 0092-EL',
          statusLabel: 'ROUTINE SERVICE',
          statusColor: AppColors.primary,
          description: 'Thermal management system firmware update successful.',
          badgeText: 'OK',
          badgeBg: AppColors.primaryContainer,
          badgeFg: AppColors.onPrimaryContainer,
        ),
        const SizedBox(height: 8),
        Opacity(
          opacity: 0.6,
          child: _buildLogEntry(
            icon: Icons.local_shipping,
            name: 'Ford F-150 Raptor',
            date: 'OCT 15, 2023 · VIN: 8812-TR',
            statusLabel: 'MAINTENANCE DUE',
            statusColor: AppColors.secondary,
            description: 'Oil life at 12%. Differential fluid inspection recommended.',
            badgeText: 'WARN',
            badgeBg: AppColors.secondaryContainer,
            badgeFg: AppColors.onSecondaryContainer,
          ),
        ),
      ],
    );
  }

  Widget _buildLogEntry({
    required IconData icon,
    required String name,
    required String date,
    required String statusLabel,
    required Color statusColor,
    required String description,
    required String badgeText,
    required Color badgeBg,
    required Color badgeFg,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.background,
              border: Border.all(color: AppColors.outlineVariant),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Icon(icon, color: AppColors.onSurfaceVariant, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.onSurface)),
                Text(date,
                    style: GoogleFonts.jetBrainsMono(
                        fontSize: 10,
                        color: AppColors.onSurfaceVariant,
                        letterSpacing: 0.5)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle, color: statusColor),
                    ),
                    const SizedBox(width: 4),
                    Text(statusLabel,
                        style: GoogleFonts.jetBrainsMono(
                            fontSize: 10,
                            color: statusColor,
                            letterSpacing: 0.5)),
                  ],
                ),
                const SizedBox(height: 2),
                Text(description,
                    style: GoogleFonts.inter(
                        fontSize: 13, color: AppColors.onSurfaceVariant),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Text(badgeText,
                    style: GoogleFonts.jetBrainsMono(
                        fontSize: 11,
                        color: badgeFg,
                        letterSpacing: 0.5)),
              ),
              const SizedBox(height: 8),
              const Icon(Icons.chevron_right,
                  color: AppColors.onSurfaceVariant, size: 20),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWaveformFooter() {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(4),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          Opacity(
            opacity: 0.2,
            child: CustomPaint(
              size: const Size(double.infinity, 100),
              painter: _StaticWaveformPainter(),
            ),
          ),
          Positioned(
            bottom: 8,
            left: 20,
            child: Row(
              children: [
                Text('SYNCING_CORE...',
                    style: GoogleFonts.jetBrainsMono(
                        fontSize: 11,
                        color: AppColors.primary,
                        letterSpacing: 0.5)),
                const SizedBox(width: 16),
                Text('LATENCY: 12ms',
                    style: GoogleFonts.jetBrainsMono(
                        fontSize: 11,
                        color: AppColors.onSurfaceVariant,
                        letterSpacing: 0.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StaticWaveformPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..color = const Color(0xFFADC6FF)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final paint2 = Paint()
      ..color = const Color(0xFFFFBC7C)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final path1 = Path();
    final path2 = Path();

    for (double x = 0; x <= size.width; x++) {
      final t = x / size.width;
      final y1 = size.height / 2 + sin(t * 4 * pi) * (size.height * 0.4);
      final y2 = size.height * 0.6 + sin(t * 6 * pi) * (size.height * 0.25);
      if (x == 0) {
        path1.moveTo(x, y1);
        path2.moveTo(x, y2);
      } else {
        path1.lineTo(x, y1);
        path2.lineTo(x, y2);
      }
    }
    canvas.drawPath(path1, paint1);
    canvas.drawPath(path2, paint2..color = paint2.color.withOpacity(0.5));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
