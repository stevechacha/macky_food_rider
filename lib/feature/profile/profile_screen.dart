import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/models/user_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  User? currentUser;

  @override
  void initState() {
    super.initState();
    _loadMockData();
  }

  void _loadMockData() {
    currentUser = User(
      id: '1',
      name: 'Jimoh Adesina',
      phoneNumber: '123456BB',
      riderId: '123456BB',
      isProfileComplete: true,
      joinDate: DateTime(2023, 1, 1),
      walletBalance: 0.0,
      isOnline: false,
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'More',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.spacing16),
        child: Column(
          children: [
            _buildProfileSection(),
            const SizedBox(height: AppTheme.spacing24),
            _buildMenuSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection() {
    if (currentUser == null) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTheme.spacing16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radius12),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: AppTheme.primaryGreen,
            child: Text(
              currentUser!.name.split(' ').map((e) => e[0]).join(''),
              style: AppTheme.body1.copyWith(
                color: AppTheme.surface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: AppTheme.spacing16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentUser!.name,
                  style: AppTheme.body1.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppTheme.spacing4),
                Text(
                  '${DateTime.now().year - currentUser!.joinDate.year} year on Macky\'s Food',
                  style: AppTheme.body2.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: AppTheme.spacing8),
                Row(
                  children: [
                    Text(
                      currentUser!.riderId,
                      style: AppTheme.body2.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: AppTheme.spacing8),
                    GestureDetector(
                      onTap: () {
                        // Copy to clipboard
                      },
                      child: const Icon(
                        Icons.copy,
                        size: 16,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuSection() {
    return Column(
      children: [
        _buildMenuGroup(
          'Pilot',
          [
            _buildMenuItem(
              icon: Icons.person,
              title: 'Pilot details',
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.schedule,
              title: 'Pilot availability',
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.account_balance_wallet,
              title: 'Wallet',
              subtitle: 'N${currentUser?.walletBalance.toStringAsFixed(2) ?? '0.00'}',
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.analytics,
              title: 'Insight',
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.star,
              title: 'Review',
              onTap: () {},
            ),
          ],
        ),
        const SizedBox(height: AppTheme.spacing16),
        _buildMenuGroup(
          'Account',
          [
            _buildMenuItem(
              icon: Icons.person_outline,
              title: 'Profile details',
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.lock,
              title: 'Change password',
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.share,
              title: 'Referral',
              onTap: () {},
            ),
          ],
        ),
        const SizedBox(height: AppTheme.spacing16),
        _buildMenuGroup(
          'Others',
          [
            _buildMenuItem(
              icon: Icons.help,
              title: 'Frequently asked question',
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.thumb_up,
              title: 'Rate us',
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.report,
              title: 'Report',
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.description,
              title: 'Legals',
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.logout,
              title: 'Logout',
              onTap: () {},
              textColor: AppTheme.error,
            ),
          ],
        ),
        const SizedBox(height: AppTheme.spacing24),
        Text(
          'Version 1.00',
          style: AppTheme.caption.copyWith(
            color: AppTheme.textTertiary,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuGroup(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTheme.body2.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.textSecondary,
          ),
        ),
        const SizedBox(height: AppTheme.spacing8),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(AppTheme.radius12),
            boxShadow: AppTheme.cardShadow,
          ),
          child: Column(
            children: items,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
    Color? textColor,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppTheme.radius12),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.spacing16,
          vertical: AppTheme.spacing12,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: textColor ?? AppTheme.textSecondary,
              size: 20,
            ),
            const SizedBox(width: AppTheme.spacing12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.body2.copyWith(
                      color: textColor ?? AppTheme.textPrimary,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: AppTheme.spacing4),
                    Text(
                      subtitle,
                      style: AppTheme.caption.copyWith(
                        color: AppTheme.textTertiary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: textColor ?? AppTheme.textTertiary,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
} 