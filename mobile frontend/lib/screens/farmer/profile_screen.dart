import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OliveColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Profile Header
            Center(
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: OliveColors.surface, width: 4),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.network(
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuD2VzI5H_9Ijl0T5cJExI8NWfCcMsKBdHgts05r7OG6j6cXaifN4UYuHcoHpy6O8FVTFMu4XCAfxC8GVktWC1zOItbqV6G9vyE2THOq-wQvvJ8_0954TuyHEPQS14Hnq7WbOHSgqK5N77kgmvex5cMwRTfUimi5phwOY53qgPA5XpvYzS62Lz0x4n81erKsRP4-8MhUeadSoCkXaknlIOfQO33P4JJgitsyIM5YxFi2Op_AvMIU-e4ZNwRzv-yPKO89aAu7NEEES9s',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              color: OliveColors.border,
                              child: const Icon(Icons.person, size: 60, color: OliveColors.outline),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: OliveColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.edit, color: Colors.white, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Jean-Marc Olive',
                    style: TextStyle(
                      fontFamily: 'Work Sans',
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: OliveColors.textPrimary,
                    ),
                  ),
                  const Text(
                    'jeanmarc.olive@agri-tech.com',
                    style: TextStyle(
                      fontFamily: 'Work Sans',
                      fontSize: 14,
                      color: OliveColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            
            // Personal Info
            _ProfileSection(
              title: 'Informations personnelles',
              icon: Icons.person,
              children: [
                _InfoRow(label: 'Nom', value: 'Jean-Marc Olive'),
                const Divider(height: 1),
                _InfoRow(label: 'Téléphone', value: '+216 22 456 789'),
                const Divider(height: 1),
                _InfoRow(label: 'Région', value: 'Sfax, Tunisie'),
              ],
            ),
            const SizedBox(height: 16),
            
            // Security
            _ProfileSection(
              title: 'Sécurité',
              icon: Icons.security,
              children: [
                _ActionRow(label: 'Changer le mot de passe', icon: Icons.chevron_right),
              ],
            ),
            const SizedBox(height: 16),
            
            // Preferences
            _ProfileSection(
              title: 'Préférences',
              icon: Icons.settings,
              children: [
                _ActionRow(label: 'Langue', subtitle: 'Français (France)', icon: Icons.language),
                const Divider(height: 1),
                _ToggleRow(label: 'Notifications', value: true),
              ],
            ),
            const SizedBox(height: 32),
            
            // Logout
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton.icon(
                onPressed: () {
                  // Simulate logout
                  context.go('/marketing');
                },
                icon: const Icon(Icons.logout, color: OliveColors.danger),
                label: const Text(
                  'Déconnexion',
                  style: TextStyle(
                    fontFamily: 'Work Sans',
                    color: OliveColors.danger,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: OliveColors.danger, width: 2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Version 2.4.0 • OliveCare AI',
              style: TextStyle(
                fontFamily: 'Work Sans',
                fontSize: 12,
                color: OliveColors.outline,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _ProfileSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _ProfileSection({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: OliveColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: OliveColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Icon(icon, color: OliveColors.primary, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Work Sans',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: OliveColors.primary,
                  ),
                ),
              ],
            ),
          ),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Work Sans',
              fontSize: 14,
              color: OliveColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Work Sans',
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: OliveColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  final String label;
  final String? subtitle;
  final IconData icon;

  const _ActionRow({required this.label, this.subtitle, required this.icon});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontFamily: 'Work Sans',
                    fontSize: 14,
                    color: OliveColors.textPrimary,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: const TextStyle(
                      fontFamily: 'Work Sans',
                      fontSize: 12,
                      color: OliveColors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
            Icon(icon, color: OliveColors.outline, size: 20),
          ],
        ),
      ),
    );
  }
}

class _ToggleRow extends StatefulWidget {
  final String label;
  final bool value;

  const _ToggleRow({required this.label, required this.value});

  @override
  State<_ToggleRow> createState() => _ToggleRowState();
}

class _ToggleRowState extends State<_ToggleRow> {
  late bool _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            widget.label,
            style: const TextStyle(
              fontFamily: 'Work Sans',
              fontSize: 14,
              color: OliveColors.textPrimary,
            ),
          ),
          Switch(
            value: _currentValue,
            onChanged: (val) {
              setState(() {
                _currentValue = val;
              });
            },
            activeColor: OliveColors.accent,
          ),
        ],
      ),
    );
  }
}
