import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Avatar
              Container(
                width: 88, height: 88,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.primary.withOpacity(0.15),
                  border: Border.all(color: AppTheme.primary.withOpacity(0.4), width: 2),
                ),
                child: Center(
                  child: Text(
                    auth.displayName.isNotEmpty ? auth.displayName[0].toUpperCase() : 'U',
                    style: const TextStyle(color: AppTheme.primary, fontSize: 36, fontWeight: FontWeight.w800),
                  ),
                ),
              ).animate().scale(delay: 50.ms),
              const SizedBox(height: 16),
              Text(auth.displayName,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
              ).animate().fadeIn(delay: 100.ms),
              const SizedBox(height: 4),
              Text(
                auth.isGuest ? 'Browsing as Guest' : (auth.user?.email ?? ''),
                style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
              ).animate().fadeIn(delay: 130.ms),
              if (auth.isGuest) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
                  child: const Text('Guest Mode', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w600, fontSize: 12)),
                ).animate().fadeIn(delay: 160.ms),
              ],
              const SizedBox(height: 40),
              // Info tiles
              _InfoTile(icon: Icons.restaurant_menu, label: 'App Version', value: '1.0.0'),
              const SizedBox(height: 10),
              _InfoTile(icon: Icons.storage, label: 'Database', value: 'Supabase'),
              const SizedBox(height: 40),
              // Sign out
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.withOpacity(0.15),
                  foregroundColor: Colors.redAccent,
                  side: const BorderSide(color: Colors.redAccent, width: 1),
                ),
                onPressed: () async {
                  await auth.signOut();
                  if (!context.mounted) return;
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (_) => false,
                  );
                },
                icon: const Icon(Icons.logout, size: 18),
                label: Text(auth.isGuest ? 'Exit Guest Mode' : 'Sign Out'),
              ).animate().fadeIn(delay: 200.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoTile({required this.icon, required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border.withOpacity(0.5)),
      ),
      child: Row(children: [
        Icon(icon, color: AppTheme.primary, size: 20),
        const SizedBox(width: 12),
        Text(label, style: const TextStyle(color: AppTheme.textSecondary)),
        const Spacer(),
        Text(value, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w600)),
      ]),
    );
  }
}
