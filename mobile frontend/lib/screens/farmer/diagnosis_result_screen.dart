import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/colors.dart';
import '../../widgets/buttons/olive_button.dart';

class DiagnosisResultScreen extends StatelessWidget {
  final bool isSick;

  const DiagnosisResultScreen({
    super.key,
    required this.isSick,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OliveColors.background,
      appBar: AppBar(
        backgroundColor: const Color(0xFFF1F5F0),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: OliveColors.primary),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Résultat du Diagnostic',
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
            // Status Header
            Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: (isSick ? OliveColors.danger : OliveColors.accent).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isSick ? Icons.warning : Icons.check_circle,
                    color: isSick ? OliveColors.danger : OliveColors.accent,
                    size: 48,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Analyse terminée',
                  style: TextStyle(
                    fontFamily: 'Work Sans',
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: OliveColors.primary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  isSick 
                      ? 'Des symptômes de maladie ont été détectés.'
                      : 'Votre olivier a été examiné avec succès par notre IA.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Work Sans',
                    fontSize: 14,
                    color: OliveColors.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            
            // Main Card
            Container(
              decoration: BoxDecoration(
                color: OliveColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border(
                  left: BorderSide(
                    color: isSick ? OliveColors.danger : OliveColors.accent,
                    width: 4,
                  ),
                ),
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
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isSick ? OliveColors.danger : OliveColors.accent,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  isSick ? 'MALADE' : 'SAIN',
                                  style: const TextStyle(
                                    fontFamily: 'Work Sans',
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                isSick ? 'Oeil de paon détecté' : 'Olivier en bonne santé',
                                style: const TextStyle(
                                  fontFamily: 'Work Sans',
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: OliveColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              isSick ? '92%' : '97%',
                              style: TextStyle(
                                fontFamily: 'Work Sans',
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: isSick ? OliveColors.danger : OliveColors.accent,
                              ),
                            ),
                            const Text(
                              'Précision',
                              style: TextStyle(
                                fontFamily: 'Work Sans',
                                fontSize: 12,
                                color: OliveColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  // Score Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: OliveColors.surfaceDim,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: isSick ? 0.92 : 0.97,
                        child: Container(
                          decoration: BoxDecoration(
                            color: isSick ? OliveColors.danger : OliveColors.accent,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Image
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          isSick 
                            ? 'https://lh3.googleusercontent.com/aida-public/AB6AXuDcp_bARUSBXi_wQXV7NYba5-2Q3tJrUpGubyUJoXfdCKjidybhBRAnw7XEtMetz1k38l7aQbD6oHRTGe2u2T8pXfFcaBToThM-zQhsaUsVlLmxTixD7XcTN6b6aZVxo6ALfGO8Djcx_7Ok4JQi9L1y_6SzlsdnT8RfFV3RzZJPrUlvSyEUKrX3D3gVK7-Q0A0uOkcXooitIJV9fYwJ_B5xuNX7qw_m7M3rjlEk4xu0MWMoiC0t0Ck1iNjworRctvZjep9syaoRXZM'
                            : 'https://lh3.googleusercontent.com/aida-public/AB6AXuALHj7FhwyDHRUBpLZO06pv4P71SZLWo2d5MKX7WdpKhRehFkcbvy25IcqdGj4ufx8Q9KDRxbK28mMt4mOfUqJAXJICWYvOnw7bIvGuvcb4wLHEYY_7T3FHSFQR5cu1W3Xkt3FD08G0hfLrM1x6tvwp_WIOBaUPpvZ4JQxZedRRV7P0Oae6eIB7sobwTFY6EO8SVs8OksJ4aakHZbvcDvkhtnxDjm0fwFz2vp6Isy0ghHE4PwxvuR6CBSROSoV28wjbXoBzkjGrt1g',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey[300]),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Description
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      isSick 
                        ? 'Le champignon Venturia oleaginea a été formellement identifié sur vos feuilles d\'olivier. Cette maladie réduit la photosynthèse et peut entraîner une défoliation précoce de l\'arbre si elle n\'est pas traitée.'
                        : 'Aucune trace de pathogènes ou de carences nutritionnelles n\'a été détectée. Les feuilles présentent une coloration optimale et une structure vigoureuse. Votre arbre bénéficie d\'un excellent environnement de croissance.',
                      style: const TextStyle(
                        fontFamily: 'Work Sans',
                        fontSize: 14,
                        color: OliveColors.textPrimary,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Advice Box
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isSick ? const Color(0xFFFFF3F3) : const Color(0xFFF1F5F0),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSick ? OliveColors.danger.withOpacity(0.3) : OliveColors.border,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        isSick ? Icons.medical_services : Icons.lightbulb,
                        color: isSick ? OliveColors.danger : OliveColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        isSick ? 'Protocole de Traitement' : 'Conseils d\'entretien',
                        style: TextStyle(
                          fontFamily: 'Work Sans',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isSick ? OliveColors.danger : OliveColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (isSick) ...[
                    _AdviceItem(icon: Icons.check_circle, text: 'Appliquer un traitement cuprique (bouillie bordelaise) immédiatement.', isDanger: true),
                    _AdviceItem(icon: Icons.check_circle, text: 'Tailler les branches les plus denses pour améliorer l\'aération de l\'arbre.', isDanger: true),
                    _AdviceItem(icon: Icons.check_circle, text: 'Éviter les arrosages par aspersion qui favorisent l\'humidité du feuillage.', isDanger: true),
                  ] else ...[
                    _AdviceItem(icon: Icons.water_drop, text: 'Maintenez l\'irrigation actuelle, le sol semble parfaitement drainé.', isDanger: false),
                    _AdviceItem(icon: Icons.content_cut, text: 'Une légère taille d\'éclaircie peut être envisagée le mois prochain pour optimiser l\'ensoleillement.', isDanger: false),
                    _AdviceItem(icon: Icons.monitoring, text: 'Effectuez un nouveau diagnostic dans 30 jours pour le suivi saisonnier.', isDanger: false),
                  ]
                ],
              ),
            ),
            const SizedBox(height: 32),
            
            // Actions
            Row(
              children: [
                Expanded(
                  child: OliveButton(
                    text: 'Partager',
                    icon: Icons.share,
                    style: OliveButtonStyle.outline,
                    onPressed: () {},
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OliveButton(
                    text: 'Historique',
                    icon: Icons.history,
                    onPressed: () {
                      context.go('/history');
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}

class _AdviceItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isDanger;

  const _AdviceItem({
    required this.icon,
    required this.text,
    required this.isDanger,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: isDanger ? OliveColors.danger : OliveColors.secondary),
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
