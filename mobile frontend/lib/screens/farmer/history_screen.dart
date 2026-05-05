import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/colors.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String _activeFilter = 'Tous';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OliveColors.background,
      body: Column(
        children: [
          // Filter Chips
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            color: OliveColors.background,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(
                    label: 'Tous',
                    isActive: _activeFilter == 'Tous',
                    onTap: () => setState(() => _activeFilter = 'Tous'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Sains',
                    isActive: _activeFilter == 'Sains',
                    onTap: () => setState(() => _activeFilter = 'Sains'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Malades',
                    isActive: _activeFilter == 'Malades',
                    onTap: () => setState(() => _activeFilter = 'Malades'),
                  ),
                ],
              ),
            ),
          ),
          // List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 80), // padding bottom for nav bar
              children: [
                if (_activeFilter == 'Tous' || _activeFilter == 'Malades')
                  _HistoryCard(
                    id: '1',
                    title: 'Olea europaea - Nord',
                    date: '24 Oct 2023 • 14:30',
                    diagnosis: 'Oeil de Paon',
                    isSick: true,
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAKkoANK6x8UbyHO3G-2Cynx9A56hFsHbFyA3cmsesdwG3BX8cwcEiHjOcDFZqHYwSU2OxE6sRFGTUbMGocGGoOoXCO3ybwYm4gDcuVgYyqLAAim0ky2gR00qTaoYQwNbiou0GaA8M0y9ySRyaHkiIzy76cVPx-Zph9w4Re-mq1hKn6XB48MLlPDyoUWFl_18P3BsD0LziGCma5Eo6zSWGuLpMQWCPzPFTVSZz7svuaxFXU1NVPA0eY_8IzhJoNsX8zWCxpXFPAbfE',
                  ),
                const SizedBox(height: 12),
                if (_activeFilter == 'Tous' || _activeFilter == 'Sains')
                  _HistoryCard(
                    id: '2',
                    title: 'Parcelle Est - T42',
                    date: '21 Oct 2023 • 09:15',
                    diagnosis: 'Aucun problème',
                    isSick: false,
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuB1EvDPfywCJBMP1zvwupoCPpQw7vZ-U7it9Z4A0S1E8g01uwkZhaS_BFBH7tzJrIMCA_JmSB9bczsNVayl0_X4XXtif-bvFS2rIYkwU5gNWBspvFxMNVp5bpEia-NQQXl4DA5IebmWmgkIMR8UYUChs0Xt_rNd5Q3gVaGtLFohAsVArgR6tbkj2hSdIRJO-nf9e9NxBaUC2exTzNOmB7AaOn5XRUjU4aVt57zxbWsqHi9lQyER7PajdyOO4Fn5OjyyI8NLod_VR-A',
                  ),
                const SizedBox(height: 12),
                if (_activeFilter == 'Tous' || _activeFilter == 'Malades')
                  _HistoryCard(
                    id: '3',
                    title: 'Tronc Arbre 08',
                    date: '18 Oct 2023 • 16:45',
                    diagnosis: 'Scolytes',
                    isSick: true,
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAvGjERCpotOBrj_ZJf7ciwlSrEx_tHQ4C-MzyYWmVW_oVaFB08evcxWeeufCfAAR0wsOvlS0z6td7LY0HgTc-LCEMramjEAxb3IBaO44uhn4XQXZfSAR-Jbf6RRVuvOyBNHdJF-AG6S43B98uIJ-Whx4Bqp56aT9XK4jEDwTln5YksYAhn17RTYofsX5Q4dY2doQyvt6xOCwguGmBlY4Yu-OXyNRPXaLNAkknFDSyyPRt3Ku-AP9E-Fhcg5N3vq6nv4f7leszFyOs',
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? OliveColors.primary : OliveColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isActive ? OliveColors.primary : OliveColors.border,
          ),
          boxShadow: isActive
              ? [BoxShadow(color: OliveColors.primary.withOpacity(0.2), blurRadius: 4, offset: const Offset(0, 2))]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Work Sans',
            fontWeight: FontWeight.w600,
            color: isActive ? Colors.white : OliveColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final String id;
  final String title;
  final String date;
  final String diagnosis;
  final bool isSick;
  final String imageUrl;

  const _HistoryCard({
    required this.id,
    required this.title,
    required this.date,
    required this.diagnosis,
    required this.isSick,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/diagnosis-detail/$id'),
      child: Container(
        height: 120,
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
        child: Row(
          children: [
            // Status Strip
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: isSick ? OliveColors.danger : OliveColors.accent,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
            ),
            // Image
            SizedBox(
              width: 100,
              height: 120,
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey[200]),
              ),
            ),
            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: const TextStyle(
                              fontFamily: 'Work Sans',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: OliveColors.textPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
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
                      ],
                    ),
                    Text(
                      'Diagnostic : $diagnosis',
                      style: const TextStyle(
                        fontFamily: 'Work Sans',
                        fontSize: 12,
                        color: OliveColors.textSecondary,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 14, color: OliveColors.outline),
                        const SizedBox(width: 4),
                        Text(
                          date,
                          style: const TextStyle(
                            fontFamily: 'Work Sans',
                            fontSize: 12,
                            color: OliveColors.outline,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
