import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: theme.colorScheme.primary,
              child: Text(
                'AA',
                style: theme.textTheme.headlineMedium
                    ?.copyWith(color: theme.colorScheme.onPrimary),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Ayuba Adewale ASAFA',
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text('Matric No: 25/10mss110'),
            const Text('Department: Software Engineering'),
            const Text('Level: 300L'),
            const SizedBox(height: 12),
            const Text(
              'A software engineering student at Thomas Adewumi University.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
