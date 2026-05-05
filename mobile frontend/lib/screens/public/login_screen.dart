import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/colors.dart';
import '../../widgets/buttons/olive_button.dart';
import '../../widgets/forms/olive_text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F0),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 48),
              // Logo
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: OliveColors.primary,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(Icons.energy_savings_leaf, color: Colors.white, size: 40),
              ),
              const SizedBox(height: 24),
              const Text(
                'Bon retour 👋',
                style: TextStyle(
                  fontFamily: 'Work Sans',
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: OliveColors.primary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Connectez-vous pour gérer vos vergers',
                style: TextStyle(
                  fontFamily: 'Work Sans',
                  fontSize: 14,
                  color: OliveColors.textSecondary,
                ),
              ),
              const SizedBox(height: 32),
              // Form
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
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => context.push('/forgot-password'),
                          child: const Text(
                            'Mot de passe oublié ?',
                            style: TextStyle(
                              fontFamily: 'Work Sans',
                              fontSize: 12,
                              color: OliveColors.info,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const OliveTextField(
                      label: 'Mot de passe',
                      hintText: '••••••••',
                      prefixIcon: Icons.lock_outline,
                      isPassword: true,
                    ),
                    const SizedBox(height: 24),
                    OliveButton(
                      text: 'Se connecter',
                      icon: Icons.login,
                      onPressed: () {
                        // Simulated Auth
                        context.go('/dashboard');
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Nouveau sur OliveCare ? ',
                    style: TextStyle(
                      fontFamily: 'Work Sans',
                      fontSize: 14,
                      color: OliveColors.textSecondary,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => context.push('/register'),
                    child: const Text(
                      'Créer un compte',
                      style: TextStyle(
                        fontFamily: 'Work Sans',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: OliveColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
