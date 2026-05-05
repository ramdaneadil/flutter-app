import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/colors.dart';
import '../../widgets/buttons/olive_button.dart';

class DiagnosisDetailScreen extends StatelessWidget {
  final String diagnosisId;

  const DiagnosisDetailScreen({
    super.key,
    required this.diagnosisId,
  });

  @override
  Widget build(BuildContext context) {
    // In a real app, you would fetch details based on diagnosisId
    // Here we use mock data for "Oeil de paon"
    
    return Scaffold(
      backgroundColor: OliveColors.background,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.black.withOpacity(0.3),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Image
            Stack(
              children: [
                SizedBox(
                  height: 300,
                  width: double.infinity,
                  child: Image.network(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuBOfeiL0kSdiBwurpPcBQmre4LhsUwsGRBL0Isn94xIoCZIashyK9YfSYTfl2kT5wHtBL4Hmoc3zy2_EO7A7a4vkrMAp3j87zKADD25gCtGv5d9FTTNAKRNkJtocwQnYum2jKxjODu7dfLVN6krWkrv3J8aMPr8m2Ld7L5YPlRqKmdabqGotQ8ReFFh8DO0bPNkpCA1syOtA2A3Nk2KXKcAX4ZgjnveLX0oubq_KSF9R-lLqoHKtpIVR8sEhk5H1Ju0icJVCKBtRG4',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey[400]),
                  ),
                ),
                Positioned(
                  bottom: 16,
                  left: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: OliveColors.danger,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.circle, color: Colors.white, size: 8),
                            SizedBox(width: 8),
                            Text(
                              'MALADE',
                              style: TextStyle(
                                fontFamily: 'Work Sans',
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          '24 Octobre 2023 • 14:30',
                          style: TextStyle(
                            fontFamily: 'Work Sans',
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            // Content
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Oeil de paon détecté',
                    style: TextStyle(
                      fontFamily: 'Work Sans',
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: OliveColors.primary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Confidence Score
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: OliveColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: OliveColors.border),
                    ),
                    child: Column(
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Indice de confiance',
                              style: TextStyle(
                                fontFamily: 'Work Sans',
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: OliveColors.textPrimary,
                              ),
                            ),
                            Text(
                              '92%',
                              style: TextStyle(
                                fontFamily: 'Work Sans',
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: OliveColors.danger,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 12,
                          decoration: BoxDecoration(
                            color: OliveColors.surfaceDim,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: 0.92,
                            child: Container(
                              decoration: BoxDecoration(
                                color: OliveColors.danger,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'L\'IA a identifié avec une haute précision les symptômes caractéristiques du Peacock Spot sur cet échantillon.',
                          style: TextStyle(
                            fontFamily: 'Work Sans',
                            fontSize: 12,
                            color: OliveColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Description
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontFamily: 'Work Sans',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: OliveColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'L\'Oeil de paon (Spilocaea oleagina) est une maladie fongique courante de l\'olivier. Elle se manifeste par des taches circulaires foncées entourées d\'un halo clair sur la face supérieure des feuilles, évoquant les ocelles des plumes de paon. Sans traitement, elle peut entraîner une défoliation importante et une baisse de rendement.',
                    style: TextStyle(
                      fontFamily: 'Work Sans',
                      fontSize: 14,
                      color: OliveColors.textPrimary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Treatment Advice
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF3F3),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: OliveColors.danger.withOpacity(0.3)),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.lightbulb, color: OliveColors.danger),
                            SizedBox(width: 8),
                            Text(
                              'Conseils de traitement',
                              style: TextStyle(
                                fontFamily: 'Work Sans',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: OliveColors.danger,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        _TreatmentStep(text: 'Traitez immédiatement avec un fongicide à base de cuivre pour stopper la propagation.'),
                        _TreatmentStep(text: 'Taillez les branches pour améliorer l\'aération à l\'intérieur de la canopée.'),
                        _TreatmentStep(text: 'Ramassez et brûlez les feuilles infectées tombées au sol.'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  // Actions
                  OliveButton(
                    text: 'Localiser sur la carte',
                    icon: Icons.map,
                    onPressed: () {},
                  ),
                  const SizedBox(height: 16),
                  OliveButton(
                    text: 'Télécharger le rapport complet',
                    icon: Icons.picture_as_pdf,
                    style: OliveButtonStyle.outline,
                    onPressed: () {},
                  ),
                  const SizedBox(height: 48),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TreatmentStep extends StatelessWidget {
  final String text;

  const _TreatmentStep({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, size: 20, color: OliveColors.danger),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontFamily: 'Work Sans',
                fontSize: 14,
                color: OliveColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
