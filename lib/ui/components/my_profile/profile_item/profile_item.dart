import 'package:flutter/material.dart';

class ProfileItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? navigateTo; // optional
  final VoidCallback? onTap; // optional custom action

  const ProfileItem({
    super.key,
    required this.icon,
    required this.title,
    this.navigateTo,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(icon, color: Colors.orange),
          ),
          title: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
          onTap:
              onTap ??
              () {
                if (navigateTo != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => navigateTo!),
                  );
                }
              },
        ),
        const Divider(color: Colors.white54),
      ],
    );
  }
}
