import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_theme.dart';
import 'screens/scan/select_vehicle_screen.dart';
import 'screens/scan/acoustic_analysis_screen.dart';
import 'screens/scan/analyzing_screen.dart';
import 'screens/garage_screen.dart';
import 'screens/diagnostic_report_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const DiagProApp());
}

class DiagProApp extends StatelessWidget {
  const DiagProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DIAG_PRO_V1',
      theme: buildAppTheme(),
      debugShowCheckedModeBanner: false,
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedTab = 0;
  int _scanStep = 0; // 0=select, 1=acoustic, 2=analyzing, 3=report

  void _goToAcoustic() => setState(() => _scanStep = 1);
  void _goToAnalyzing() => setState(() => _scanStep = 2);
  void _goToReport() => setState(() {
        _scanStep = 3;
        _selectedTab = 2;
      });

  Widget _buildScanFlow() {
    switch (_scanStep) {
      case 0:
        return SelectVehicleScreen(onInitialize: _goToAcoustic);
      case 1:
        return AcousticAnalysisScreen(onListen: _goToAnalyzing);
      case 2:
        return AnalyzingScreen(onComplete: _goToReport);
      case 3:
        return const DiagnosticReportScreen(isFromScan: true);
      default:
        return SelectVehicleScreen(onInitialize: _goToAcoustic);
    }
  }

  Widget _buildBody() {
    switch (_selectedTab) {
      case 0:
        return _buildScanFlow();
      case 1:
        return const GarageScreen();
      case 2:
        return const DiagnosticReportScreen();
      case 3:
        return const ProfileScreen();
      default:
        return _buildScanFlow();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          _buildBody(),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomNav(),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    final tabs = [
      {'icon': Icons.radar, 'label': 'SCAN'},
      {'icon': Icons.garage_outlined, 'label': 'GARAGE'},
      {'icon': Icons.analytics_outlined, 'label': 'METRICS'},
      {'icon': Icons.account_circle_outlined, 'label': 'PROFILE'},
    ];

    return Container(
      height: 70,
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: tabs.asMap().entries.map((e) {
            final i = e.key;
            final tab = e.value;
            final isActive = _selectedTab == i;
            return Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  setState(() {
                    _selectedTab = i;
                    if (i == 0) _scanStep = 0;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  decoration: isActive
                      ? BoxDecoration(
                          color: AppColors.primaryContainer,
                          borderRadius: BorderRadius.circular(4),
                        )
                      : null,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        tab['icon'] as IconData,
                        size: 22,
                        color: isActive
                            ? AppColors.onPrimaryContainer
                            : AppColors.onSurfaceVariant,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        tab['label'] as String,
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 10,
                          letterSpacing: 0.5,
                          color: isActive
                              ? AppColors.onPrimaryContainer
                              : AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
