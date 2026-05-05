import 'package:flutter/material.dart';
import '../../config/colors.dart';

class FarmerTopAppBar extends StatelessWidget implements PreferredSizeWidget {
  const FarmerTopAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFF1F5F0),
      elevation: 0,
      scrolledUnderElevation: 0,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1.0),
        child: Container(
          color: OliveColors.border,
          height: 1.0,
        ),
      ),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.energy_savings_leaf_outlined, color: OliveColors.primary, size: 24),
          const SizedBox(width: 8),
          Text(
            'OliveCare',
            style: TextStyle(
              color: OliveColors.primary,
              fontWeight: FontWeight.bold,
              fontSize: 20,
              fontFamily: 'Work Sans',
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Icon(Icons.notifications_none, color: OliveColors.primary),
          onPressed: () {},
        ),
        Padding(
          padding: const EdgeInsets.only(right: 16.0, left: 8.0),
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: OliveColors.border, width: 2),
            ),
            child: ClipOval(
              child: Image.network(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuAZu_31aU4YSrHQI1om-He-P6Xnew-r2uu3nK0AWmtlj6RG9HSSVlYkZRKWhTwghq7JmjaMqUBvl_VdR6Nmoh4c7E5RSSex53qM5BEnCo4SfMlZcpN9WQtWCdbiPgmouO-EYo5opC444G6BPYwdOXXXCCimQG_8ceAo0wyLmGovZtP733l-i5pp-bshZfTFVtjkqXcaPbcuMsvWKdCJIio2-qmvMh1EjqzRDVccxHugB7NVT1XZEzcE7c3rI3RqfEGv25sFRZYskKY',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Icon(Icons.person, size: 20, color: OliveColors.textSecondary),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
