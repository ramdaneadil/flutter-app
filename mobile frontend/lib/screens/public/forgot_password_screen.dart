import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/colors.dart';
import '../../widgets/buttons/olive_button.dart';
import '../../widgets/forms/olive_text_field.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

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
          'Mot de passe oublié',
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
            const Icon(Icons.lock_reset, size: 64, color: OliveColors.primary),
            const SizedBox(height: 16),
            const Text(
              'Entrez votre adresse email pour recevoir un lien de réinitialisation de mot de passe.',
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
                    label: 'Email',
                    hintText: 'agriculteur@olivecare.com',
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 24),
                  OliveButton(
                    text: 'Envoyer le lien',
                    icon: Icons.send,
                    onPressed: () {
                      context.push('/reset-password');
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
