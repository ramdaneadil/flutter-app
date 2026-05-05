import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/colors.dart';

class DiagnosisScreen extends StatelessWidget {
  const DiagnosisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OliveColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Diagnostic IA',
              style: TextStyle(
                fontFamily: 'Work Sans',
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: OliveColors.primary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Prenez une photo d\'une feuille suspecte pour obtenir un diagnostic instantané.',
              style: TextStyle(
                fontFamily: 'Work Sans',
                fontSize: 14,
                color: OliveColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            // Primary Actions
            Row(
              children: [
                Expanded(
                  child: _ActionCard(
                    icon: Icons.camera_alt,
                    title: 'Prendre une photo',
                    color: OliveColors.primary,
                    onTap: () {
                      // Navigate to sick diagnosis for demo purposes
                      context.push('/diagnosis-result?status=sick');
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _ActionCard(
                    icon: Icons.image,
                    title: 'Galerie',
                    color: OliveColors.secondary,
                    onTap: () {
                      // Navigate to healthy diagnosis for demo purposes
                      context.push('/diagnosis-result?status=healthy');
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Calendar Section
            const Text(
              'Calendrier de suivi',
              style: TextStyle(
                fontFamily: 'Work Sans',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: OliveColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: OliveColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: OliveColors.border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Octobre 2023',
                        style: TextStyle(
                          fontFamily: 'Work Sans',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(Icons.chevron_left, color: OliveColors.textSecondary),
                          Icon(Icons.chevron_right, color: OliveColors.textSecondary),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Simple grid for demo
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _CalendarDay(day: 'Lun', date: '21', isActive: false),
                      _CalendarDay(day: 'Mar', date: '22', isActive: false),
                      _CalendarDay(day: 'Mer', date: '23', isActive: false),
                      _CalendarDay(day: 'Jeu', date: '24', isActive: true, hasSick: true),
                      _CalendarDay(day: 'Ven', date: '25', isActive: false),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 80), // Spacing for bottom nav
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.title,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontFamily: 'Work Sans',
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CalendarDay extends StatelessWidget {
  final String day;
  final String date;
  final bool isActive;
  final bool hasSick;

  const _CalendarDay({
    required this.day,
    required this.date,
    required this.isActive,
    this.hasSick = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          day,
          style: TextStyle(
            fontSize: 12,
            color: isActive ? OliveColors.primary : OliveColors.textSecondary,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isActive ? OliveColors.primary : Colors.transparent,
            shape: BoxShape.circle,
            border: hasSick ? Border.all(color: OliveColors.danger, width: 2) : null,
          ),
          child: Center(
            child: Text(
              date,
              style: TextStyle(
                color: isActive ? Colors.white : OliveColors.textPrimary,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ),
        if (hasSick) ...[
          const SizedBox(height: 4),
          Container(width: 4, height: 4, decoration: const BoxDecoration(color: OliveColors.danger, shape: BoxShape.circle)),
        ]
      ],
    );
  }
}
