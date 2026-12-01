import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? subtitle;
  final bool showBack;
  final bool showBell;
  const CustomAppBar({super.key, required this.title, this.subtitle, this.showBack = false, this.showBell = false});

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) => AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: showBack ? 0 : 16,
        leading: showBack ? IconButton(icon: const Icon(Icons.arrow_back, size: 20), onPressed: () => Navigator.pop(context)) : null,
        title: Row(children: [
          Container(
              width: 32, height: 32,
              decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.settings_suggest, color: Colors.white, size: 18)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
              if (subtitle != null) Text(subtitle!, style: const TextStyle(fontSize: 10, color: AppColors.muted)),
            ]),
          ),
        ]),
        actions: [
          if (showBell) const Icon(Icons.notifications_none, color: AppColors.primary),
          const SizedBox(width: 10),
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(radius: 14, backgroundColor: AppColors.primary,
                child: Text('A', style: TextStyle(color: Colors.white, fontSize: 12))),
          ),
        ],
        bottom: const PreferredSize(preferredSize: Size.fromHeight(1), child: Divider(height: 1, color: AppColors.border)),
      );
}
