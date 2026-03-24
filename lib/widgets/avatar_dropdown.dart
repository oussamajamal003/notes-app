import 'package:flutter/material.dart';
import 'package:notes_application/services/auth_service.dart';
import 'package:provider/provider.dart';

class AvatarDropdown extends StatelessWidget {
  const AvatarDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = context.watch<AuthService>();
    final user = authService.currentUser;

    if (user == null) return const SizedBox.shrink();

    String initial =
        user.username.isNotEmpty ? user.username[0].toUpperCase() : '?';

    return PopupMenuButton(
      offset: const Offset(0, 50),
      color: Theme.of(context).colorScheme.surface,
      icon: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        child: Text(
          initial,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onBackground,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      itemBuilder:
          (context) => <PopupMenuEntry<String>>[
            PopupMenuItem<String>(
              enabled: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.username,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    user.email,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const PopupMenuDivider(),
            PopupMenuItem<String>(
              value: 'logout',
              child: const Row(
                children: [
                  Icon(Icons.logout, color: Colors.red),
                  SizedBox(width: 8),
                  Text('Logout', style: TextStyle(color: Colors.red)),
                ],
              ),
              onTap: () {
                context.read<AuthService>().logoutUser();
              },
            ),
          ],
    );
  }
}
