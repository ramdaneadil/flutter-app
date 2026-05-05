import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/colors.dart';
import '../../widgets/buttons/olive_button.dart';

class EmailVerificationScreen extends StatelessWidget {
  const EmailVerificationScreen({super.key});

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
          'Vérification',
          style: TextStyle(
            color: OliveColors.primary,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            fontFamily: 'Work Sans',
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.mark_email_read, size: 80, color: OliveColors.accent),
              const SizedBox(height: 24),
              const Text(
                'Vérifiez votre boîte mail',
                style: TextStyle(
                  fontFamily: 'Work Sans',
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: OliveColors.primary,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Nous vous avons envoyé un lien de confirmation. Veuillez vérifier votre boîte de réception pour activer votre compte.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Work Sans',
                  fontSize: 16,
                  color: OliveColors.textSecondary,
                ),
              ),
              const SizedBox(height: 32),
              OliveButton(
                text: 'Retour à la connexion',
                onPressed: () => context.go('/login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
