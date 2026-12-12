import 'package:flutter/material.dart';

/// Baris informasi terstruktur untuk layar profil pengguna.
class ProfileInfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;
  final bool showEditIcon;
  final VoidCallback? onEditPressed;

  const ProfileInfoItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.iconColor,
    this.showEditIcon = false,
    this.onEditPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 120,
          child: Row(
            children: [
              Icon(icon, color: iconColor, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Text(
            ': $value',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 16),
          ),
        ),
        if (showEditIcon)
          IconButton(
            tooltip: 'Ubah $label',
            onPressed: onEditPressed,
            icon: const Icon(Icons.edit),
          ),
      ],
    );
  }
}
