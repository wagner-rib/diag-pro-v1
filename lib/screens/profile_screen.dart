import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../app_theme.dart';
import '../widgets/app_top_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 32, 20, 100),
        child: Column(
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 32),
            _buildSettingsList(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: AppColors.primaryContainer,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primary, width: 2),
          ),
          child: const Icon(Icons.person, size: 40, color: AppColors.onPrimaryContainer),
        ),
        const SizedBox(height: 16),
        Text('TECHNICIAN_01',
            style: GoogleFonts.jetBrainsMono(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AppColors.onSurface,
                letterSpacing: 0.5)),
        const SizedBox(height: 4),
        Text('CERT_LEVEL: MASTER_TECH · BADGE_ID: MT-4891',
            style: GoogleFonts.jetBrainsMono(
                fontSize: 11,
                color: AppColors.onSurfaceVariant,
                letterSpacing: 0.5),
            textAlign: TextAlign.center),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.primaryContainer.withOpacity(0.3),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text('STATUS: ACTIVE SESSION',
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 12,
                  color: AppColors.primary,
                  letterSpacing: 0.6)),
        ),
      ],
    );
  }

  Widget _buildSettingsList() {
    final sections = [
      {
        'label': 'DIAGNOSTIC PREFERENCES',
        'items': [
          {'icon': Icons.sensors, 'title': 'Scan Protocol', 'value': 'OBD2_FULL'},
          {'icon': Icons.tune, 'title': 'Sensitivity', 'value': 'HIGH'},
          {'icon': Icons.mic, 'title': 'Audio Sample Rate', 'value': '44.1 kHz'},
        ],
      },
      {
        'label': 'ACCOUNT',
        'items': [
          {'icon': Icons.cloud_sync, 'title': 'Cloud Sync', 'value': 'ENABLED'},
          {'icon': Icons.storage, 'title': 'Local Storage', 'value': '2.4 GB'},
          {'icon': Icons.security, 'title': 'Security Level', 'value': 'AES-256'},
        ],
      },
      {
        'label': 'SYSTEM',
        'items': [
          {'icon': Icons.info_outline, 'title': 'App Version', 'value': 'v1.4.2'},
          {'icon': Icons.bug_report, 'title': 'Diagnostic Mode', 'value': 'VERBOSE'},
          {'icon': Icons.logout, 'title': 'Sign Out', 'value': ''},
        ],
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: sections.map((section) {
        final items = section['items'] as List<Map<String, dynamic>>;
        return Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 8),
                child: Text(section['label'] as String,
                    style: GoogleFonts.jetBrainsMono(
                        fontSize: 11,
                        color: AppColors.outline,
                        letterSpacing: 1.5)),
              ),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  border: Border.all(color: AppColors.outlineVariant),
                ),
                child: Column(
                  children: items.asMap().entries.map((e) {
                    final item = e.value;
                    final isLast = e.key == items.length - 1;
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          child: Row(
                            children: [
                              Icon(item['icon'] as IconData,
                                  size: 18, color: AppColors.primary),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(item['title'] as String,
                                    style: GoogleFonts.inter(
                                        fontSize: 15,
                                        color: AppColors.onSurface)),
                              ),
                              if ((item['value'] as String).isNotEmpty)
                                Text(item['value'] as String,
                                    style: GoogleFonts.jetBrainsMono(
                                        fontSize: 12,
                                        color: AppColors.onSurfaceVariant,
                                        letterSpacing: 0.5)),
                              const SizedBox(width: 4),
                              const Icon(Icons.chevron_right,
                                  size: 16, color: AppColors.outlineVariant),
                            ],
                          ),
                        ),
                        if (!isLast)
                          Container(
                              height: 1, color: AppColors.outlineVariant.withOpacity(0.5)),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
