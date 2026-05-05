import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/colors.dart';
import '../../widgets/buttons/olive_button.dart';
import '../../widgets/forms/olive_text_field.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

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
          'Créer un compte',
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
                    label: 'Nom complet',
                    hintText: 'Ex: Jean Dupont',
                    prefixIcon: Icons.person_outline,
                  ),
                  const SizedBox(height: 16),
                  const OliveTextField(
                    label: 'Email',
                    hintText: 'jean.dupont@email.com',
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  const OliveTextField(
                    label: 'Mot de passe',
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
                    text: "S'inscrire",
                    icon: Icons.arrow_forward,
                    onPressed: () {
                      context.push('/email-verification');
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
