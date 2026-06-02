import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProfileCard extends StatelessWidget {
  final String title;
  final String iconUrl;
  final VoidCallback onTap;
  final Widget? child;
  final String actionIconUrl;

  const ProfileCard({
    super.key,
    required this.title,
    required this.iconUrl,
    required this.onTap,
    this.child,
    this.actionIconUrl = 'assets/icons/add.svg', // default trailing icon
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            onTap: onTap,
            leading: SvgPicture.asset(
              iconUrl,
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(Color(0xFFFF9228), BlendMode.srcIn),
            ),
            title: Text(
              title,
              style: const TextStyle(
                color: Color(0xFF130160),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            trailing: SvgPicture.asset(
              actionIconUrl,
              width: 24,
              height: 24,
            ),
          ),
          if (child != null)
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              child: child!,
            ),
        ],
      ),
    );
  }
}
