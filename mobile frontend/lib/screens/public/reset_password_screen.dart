import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/colors.dart';
import '../../widgets/buttons/olive_button.dart';
import '../../widgets/forms/olive_text_field.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OliveColors.background,
      appBar: AppBar(
        backgroundColor: const Color(0xFFF1F5F0),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: OliveColors.primary),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Nouveau mot de passe',
          style: TextStyle(
            color: OliveColors.primary,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            fontFamily: 'Work Sans',
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 24),
            const Icon(Icons.password, size: 64, color: OliveColors.primary),
            const SizedBox(height: 16),
            const Text(
              'Veuillez entrer votre nouveau mot de passe ci-dessous.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Work Sans',
                fontSize: 14,
                color: OliveColors.textSecondary,
              ),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: OliveColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: OliveColors.border),
              ),
              child: Column(
                children: [
                  const OliveTextField(
                    label: 'Nouveau mot de passe',
                    hintText: '••••••••',
                    prefixIcon: Icons.lock_outline,
                    isPassword: true,
                  ),
                  const SizedBox(height: 16),
                  const OliveTextField(
                    label: 'Confirmer le mot de passe',
                    hintText: '••••••••',
                    prefixIcon: Icons.lock_outline,
                    isPassword: true,
                  ),
                  const SizedBox(height: 24),
                  OliveButton(
                    text: 'Réinitialiser',
                    icon: Icons.check,
                    onPressed: () {
                      context.go('/login');
                    },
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
