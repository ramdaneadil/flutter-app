import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/colors.dart';
import '../../widgets/buttons/olive_button.dart';

class MarketingScreen extends StatelessWidget {
  const MarketingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OliveColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top Nav
            Container(
              height: 64,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: const BoxDecoration(
                color: Color(0xFFF1F5F0),
                border: Border(bottom: BorderSide(color: OliveColors.border)),
              ),
              child: SafeArea(
                bottom: false,
                child: Row(
                  children: [
                    const Icon(Icons.energy_savings_leaf, color: OliveColors.primary),
                    const SizedBox(width: 8),
                    const Text(
                      'OliveCare',
                      style: TextStyle(
                        fontFamily: 'Work Sans',
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: OliveColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Hero Section
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 48),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [OliveColors.primary, OliveColors.secondary],
                ),
              ),
              child: Column(
                children: [
                  const Text(
                    "Protégez vos oliviers avec l'Intelligence Artificielle",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Work Sans',
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Utilisez notre technologie de pointe pour détecter les maladies, optimiser vos récoltes et assurer la santé durable de votre oliveraie.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Work Sans',
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                  const SizedBox(height: 32),
                  OliveButton(
                    text: 'Créer un compte',
                    style: OliveButtonStyle.secondary,
                    onPressed: () => context.push('/register'),
                  ),
                  const SizedBox(height: 16),
                  OliveButton(
                    text: 'Se connecter',
                    style: OliveButtonStyle.outline,
                    onPressed: () => context.push('/login'),
                  ),
                ],
              ),
            ),
            // Feature Cards
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _FeatureCard(
                    icon: Icons.camera_alt,
                    title: 'Diagnosis',
                    description: 'Analyse instantanée de vos feuilles par IA pour détecter Xylella et autres pathologies.',
                    color: OliveColors.accent,
                  ),
                  const SizedBox(height: 16),
                  _FeatureCard(
                    icon: Icons.dashboard,
                    title: 'Dashboard',
                    description: 'Suivi complet de votre parcelle avec statistiques de croissance et alertes santé.',
                    color: OliveColors.info,
                  ),
                  const SizedBox(height: 16),
                  _FeatureCard(
                    icon: Icons.cloud,
                    title: 'Weather',
                    description: "Prévisions agrométéorologiques locales pour planifier vos traitements et l'irrigation.",
                    color: OliveColors.warning,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: OliveColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: color, width: 4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F0),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: OliveColors.primary),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Work Sans',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: OliveColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontFamily: 'Work Sans',
              fontSize: 14,
              color: OliveColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
