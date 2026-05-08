import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app_theme.dart';
import '../../widgets/dot_grid_background.dart';
import '../../widgets/app_top_bar.dart';

class SelectVehicleScreen extends StatefulWidget {
  final VoidCallback onInitialize;
  const SelectVehicleScreen({super.key, required this.onInitialize});

  @override
  State<SelectVehicleScreen> createState() => _SelectVehicleScreenState();
}

class _SelectVehicleScreenState extends State<SelectVehicleScreen> {
  int _selectedBrand = 1;
  String _selectedModel = 'TAYCAN_TURBO_S';
  String _selectedYear = '2024_REVISION';

  final _brands = [
    {'name': 'TESLA', 'icon': Icons.electric_car},
    {'name': 'PORSCHE', 'icon': Icons.directions_car},
    {'name': 'AUDI', 'icon': Icons.directions_car_filled},
    {'name': 'BMW', 'icon': Icons.car_repair},
  ];

  final _models = ['TAYCAN_TURBO_S', '911_GT3', 'CAYENNE_E_HYBRID', 'PANAMERA_4'];
  final _years = ['2024_REVISION', '2023_REVISION', '2022_REVISION'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(),
      body: DotGridBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProgressIndicator(),
              const SizedBox(height: 32),
              _buildHeroSection(),
              const SizedBox(height: 32),
              _buildSearchField(),
              const SizedBox(height: 32),
              _buildBrandGrid(),
              const SizedBox(height: 32),
              _buildModelYearSection(),
              const SizedBox(height: 32),
              _buildHardwareProfileCard(),
              const SizedBox(height: 32),
              _buildPrimaryButton(),
              const SizedBox(height: 12),
              _buildSecondaryButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(3, (i) {
            return Expanded(
              child: Container(
                height: 4,
                margin: EdgeInsets.only(right: i < 2 ? 2 : 0),
                color: i == 0 ? AppColors.primary : AppColors.surfaceContainerHighest,
              ),
            );
          }),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('01_VEHICLE_ID',
                style: GoogleFonts.jetBrainsMono(
                    fontSize: 12, color: AppColors.primary, letterSpacing: 0.6)),
            Text('STEP_01/03',
                style: GoogleFonts.jetBrainsMono(
                    fontSize: 12, color: AppColors.onSurfaceVariant, letterSpacing: 0.6)),
          ],
        ),
      ],
    );
  }

  Widget _buildHeroSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Select Vehicle',
            style: GoogleFonts.inter(
                fontSize: 28, fontWeight: FontWeight.w700,
                color: AppColors.onSurface, letterSpacing: -0.56)),
        const SizedBox(height: 4),
        Text(
          'Initialize diagnostic interface by identifying the target machine.',
          style: GoogleFonts.inter(fontSize: 16, color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildSearchField() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border(bottom: BorderSide(color: AppColors.outline)),
      ),
      child: Row(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Icon(Icons.search, color: AppColors.outline, size: 20),
          ),
          Expanded(
            child: TextField(
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 18, color: AppColors.onSurface),
              decoration: InputDecoration(
                hintText: 'SEARCH BRAND / VIN',
                hintStyle: GoogleFonts.jetBrainsMono(
                    fontSize: 14, color: AppColors.outlineVariant),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBrandGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 4,
      crossAxisSpacing: 4,
      childAspectRatio: 1,
      children: List.generate(_brands.length, (i) => _buildBrandCard(i)),
    );
  }

  Widget _buildBrandCard(int index) {
    final isSelected = _selectedBrand == index;
    final brand = _brands[index];
    return GestureDetector(
      onTap: () => setState(() => _selectedBrand = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryContainer : AppColors.surfaceContainer,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.outlineVariant,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              brand['icon'] as IconData,
              size: 40,
              color: isSelected ? AppColors.onPrimaryContainer : AppColors.onSurfaceVariant,
            ),
            const SizedBox(height: 8),
            Text(
              brand['name'] as String,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                color: isSelected ? AppColors.onPrimaryContainer : AppColors.onSurfaceVariant,
                letterSpacing: 0.6,
              ),
            ),
            if (isSelected) ...[
              const SizedBox(height: 4),
              const Icon(Icons.check_circle, size: 14, color: AppColors.primary),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildModelYearSection() {
    return Column(
      children: [
        _buildDropdown('FIELD_02: MODEL', _models, _selectedModel,
            (v) => setState(() => _selectedModel = v!)),
        const SizedBox(height: 16),
        _buildDropdown('FIELD_03: YEAR', _years, _selectedYear,
            (v) => setState(() => _selectedYear = v!)),
      ],
    );
  }

  Widget _buildDropdown(String label, List<String> items, String value,
      ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 4),
          child: Text(label,
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 12, color: AppColors.outline, letterSpacing: 0.6)),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            border: Border.all(color: AppColors.outlineVariant),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: AppColors.surfaceContainerHigh,
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 18, color: AppColors.onSurface),
              icon: const Icon(Icons.expand_more, color: AppColors.outline),
              items: items
                  .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHardwareProfileCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border.all(color: AppColors.outlineVariant),
      ),
      padding: const EdgeInsets.all(16),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('SELECTED_HARDWARE_PROFILE',
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 12, color: AppColors.primary, letterSpacing: 0.6)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildSpecBox('ENGINE_TYPE', 'BEV_DUAL_MOTOR')),
                  const SizedBox(width: 8),
                  Expanded(child: _buildSpecBox('ECU_PROTOCOL', 'CAN_FD_64')),
                ],
              ),
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.tertiaryContainer.withOpacity(0.15),
                border: Border.all(color: AppColors.tertiary.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text('READY',
                  style: GoogleFonts.jetBrainsMono(
                      fontSize: 12, color: AppColors.tertiary, letterSpacing: 0.6)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecBox(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 12, color: AppColors.outline, letterSpacing: 0.6)),
          const SizedBox(height: 2),
          Text(value,
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 14, color: AppColors.onSurface)),
        ],
      ),
    );
  }

  Widget _buildPrimaryButton() {
    return GestureDetector(
      onTap: widget.onInitialize,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'INITIALIZE DIAGNOSTIC LINK',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.onPrimary,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.sensors, color: AppColors.onPrimary, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSecondaryButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(color: AppColors.outline),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Center(
        child: Text(
          'MANUAL VIN ENTRY',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.onSurfaceVariant,
            letterSpacing: 0.28,
          ),
        ),
      ),
    );
  }
}
