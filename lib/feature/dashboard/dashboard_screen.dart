import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/status_card.dart';
import '../../core/models/user_model.dart';
import '../../core/models/pickup_model.dart';
import '../profile/complete_profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool isOnline = false;
  User? currentUser;
  List<Pickup> activePickups = [];
  bool showProfileSetupModal = false;
  bool showAvailabilityModal = false;
  bool isAvailabilityModalForTurnOff = false;

  @override
  void initState() {
    super.initState();
    _loadMockData();
  }

  void _loadMockData() {
    // Mock user data
    currentUser = User(
      id: '1',
      name: 'Jimoh Adesina',
      phoneNumber: '123456BB',
      riderId: '123456BB',
      isProfileComplete: false,
      joinDate: DateTime(2023, 1, 1),
      walletBalance: 0.0,
      isOnline: false,
    );

    // Mock active pickups
    activePickups = [
      Pickup(
        id: '1',
        restaurantName: 'Chef Adesina palace',
        restaurantImage: 'https://via.placeholder.com/60',
        address: '123 Main street downtown, Lagos, Nigeria',
        amount: 2500.0,
        status: PickupStatus.pending,
        createdAt: DateTime.now(),
      ),
      Pickup(
        id: '2',
        restaurantName: 'Chef Malachi kitchen',
        restaurantImage: 'https://via.placeholder.com/60',
        address: '456 Second street, Lagos, Nigeria',
        amount: 1800.0,
        status: PickupStatus.inProgress,
        createdAt: DateTime.now(),
      ),
      Pickup(
        id: '3',
        restaurantName: 'Chef Mathias delicacy',
        restaurantImage: 'https://via.placeholder.com/60',
        address: '789 Third street, Lagos, Nigeria',
        amount: 3200.0,
        status: PickupStatus.pending,
        createdAt: DateTime.now(),
      ),
      Pickup(
        id: '4',
        restaurantName: 'Chef Malachi kitchen',
        restaurantImage: 'https://via.placeholder.com/60',
        address: '321 Fourth street, Lagos, Nigeria',
        amount: 1500.0,
        status: PickupStatus.inProgress,
        createdAt: DateTime.now(),
      ),
    ];

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Dashboard',
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(AppTheme.spacing16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProfileSection(),
                const SizedBox(height: AppTheme.spacing24),
                _buildStatusCards(),
                const SizedBox(height: AppTheme.spacing24),
                _buildActivePickups(),
                const SizedBox(height: AppTheme.spacing24),
                _buildAddRoutesButton(),
              ],
            ),
          ),
          if (showProfileSetupModal) _buildProfileSetupModal(),
          if (showAvailabilityModal) _buildAvailabilityModal(),
        ],
      ),
    );
  }

  Widget _buildProfileSection() {
    if (currentUser == null) return const SizedBox.shrink();

    if (!currentUser!.isProfileComplete) {
      return _buildProfileCompletionPrompt();
    }

    return _buildUserProfile();
  }

  Widget _buildProfileCompletionPrompt() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTheme.spacing16),
      decoration: BoxDecoration(
        color: AppTheme.primaryGreen.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppTheme.radius12),
        border: Border.all(color: AppTheme.primaryGreen.withOpacity(0.3)),
      ),
      child: InkWell(
        onTap: () {
          setState(() {
            showProfileSetupModal = true;
          });
        },
        child: Row(
          children: [
            const Icon(
              Icons.person_add,
              color: AppTheme.primaryGreen,
              size: 24,
            ),
            const SizedBox(width: AppTheme.spacing12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Complete your profile',
                    style: AppTheme.body1.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                  const SizedBox(height: AppTheme.spacing4),
                  Text(
                    'A few details make all the difference',
                    style: AppTheme.body2.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: AppTheme.primaryGreen,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserProfile() {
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
                  '10:15 AM - ${isOnline ? 'Open' : 'Closed'}!',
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
          const Icon(
            Icons.notifications,
            color: AppTheme.textSecondary,
            size: 24,
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCards() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: StatusCard(
                title: 'Pending pick up',
                value: '${activePickups.where((p) => p.status == PickupStatus.pending).length}',
                subtitle: 'N${activePickups.where((p) => p.status == PickupStatus.pending).fold(0.0, (sum, p) => sum + p.amount).toStringAsFixed(0)}',
                backgroundColor: AppTheme.warning.withOpacity(0.1),
                textColor: AppTheme.warning,
              ),
            ),
            const SizedBox(width: AppTheme.spacing12),
            Expanded(
              child: StatusCard(
                title: 'Pick up inj',
                value: '${activePickups.where((p) => p.status == PickupStatus.inProgress).length}',
                subtitle: 'N${activePickups.where((p) => p.status == PickupStatus.inProgress).fold(0.0, (sum, p) => sum + p.amount).toStringAsFixed(0)}',
                backgroundColor: AppTheme.info.withOpacity(0.1),
                textColor: AppTheme.info,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppTheme.spacing16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppTheme.spacing16),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(AppTheme.radius12),
            boxShadow: AppTheme.cardShadow,
          ),
          child: Row(
            children: [
              const Icon(
                Icons.toggle_on,
                color: AppTheme.primaryGreen,
                size: 24,
              ),
              const SizedBox(width: AppTheme.spacing12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pilot status',
                      style: AppTheme.body2.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacing4),
                    Text(
                      isOnline ? 'Open' : 'Close',
                      style: AppTheme.body1.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isOnline ? AppTheme.success : AppTheme.error,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: isOnline,
                onChanged: (value) {
                  setState(() {
                    isAvailabilityModalForTurnOff = isOnline;
                    showAvailabilityModal = true;
                  });
                },
                activeColor: AppTheme.primaryGreen,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActivePickups() {
    if (activePickups.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Active pick up',
              style: AppTheme.headline4,
            ),
            TextButton(
              onPressed: () {
                // Navigate to all pickups
              },
              child: Text(
                'View all',
                style: AppTheme.body2.copyWith(
                  color: AppTheme.primaryGreen,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppTheme.spacing16),
        ...activePickups.map((pickup) => PickupCard(
          restaurantName: pickup.restaurantName,
          address: pickup.address,
          imageUrl: pickup.restaurantImage,
          status: pickup.status.name.toUpperCase(),
          statusColor: _getStatusColor(pickup.status),
          onTap: () {
            // Navigate to pickup details
          },
        )),
      ],
    );
  }

  Widget _buildAddRoutesButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing16),
      child: ElevatedButton.icon(
        onPressed: () {
          // Navigate to add routes
        },
        icon: const Icon(Icons.add),
        label: const Text('Add routes'),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.primaryGreen,
          foregroundColor: AppTheme.surface,
          padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing16),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTheme.spacing40),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppTheme.primaryGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppTheme.radius20),
            ),
            child: const Icon(
              Icons.shopping_bag,
              color: AppTheme.primaryGreen,
              size: 40,
            ),
          ),
          const SizedBox(height: AppTheme.spacing16),
          Text(
            'No pick up',
            style: AppTheme.headline3,
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            'You currently have no pick up yet!',
            style: AppTheme.body2.copyWith(
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSetupModal() {
    return Container(
      color: Colors.black54,
      child: Center(
        child: Container(
          margin: const EdgeInsets.all(AppTheme.spacing24),
          padding: const EdgeInsets.all(AppTheme.spacing24),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(AppTheme.radius16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppTheme.primaryGreen,
                  borderRadius: BorderRadius.circular(AppTheme.radius20),
                ),
                child: const Icon(
                  Icons.shopping_bag,
                  color: AppTheme.surface,
                  size: 40,
                ),
              ),
              const SizedBox(height: AppTheme.spacing16),
              Text(
                'Let\'s set up your pilot profile',
                style: AppTheme.headline4,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppTheme.spacing8),
              Text(
                'so you can start receiving pick ups!',
                style: AppTheme.body2.copyWith(
                  color: AppTheme.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppTheme.spacing24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          showProfileSetupModal = false;
                        });
                      },
                      child: const Text('Maybe, later'),
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacing12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          showProfileSetupModal = false;
                        });
                        _navigateToCompleteProfile();
                      },
                      child: const Text('Set up now'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvailabilityModal() {
    final isTurnOff = isAvailabilityModalForTurnOff;
    final title = isTurnOff ? 'Take a break?' : 'Ready to pick up?';
    final description = isTurnOff 
        ? 'Turning off your availability will temporarily stop new pick up. You can reopen anytime when you\'re ready for new pick up again'
        : 'Turn on your availability to receive pick up. Make sure your ride is in good condition before going live!';
    final buttonText = isTurnOff ? 'Turn off availability' : 'Turn on availability';

    return Container(
      color: Colors.black54,
      child: Center(
        child: Container(
          margin: const EdgeInsets.all(AppTheme.spacing24),
          padding: const EdgeInsets.all(AppTheme.spacing24),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(AppTheme.radius16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppTheme.primaryGreen,
                  borderRadius: BorderRadius.circular(AppTheme.radius20),
                ),
                child: const Icon(
                  Icons.shopping_bag,
                  color: AppTheme.surface,
                  size: 40,
                ),
              ),
              const SizedBox(height: AppTheme.spacing16),
              Text(
                title,
                style: AppTheme.headline4,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppTheme.spacing8),
              Text(
                description,
                style: AppTheme.body2.copyWith(
                  color: AppTheme.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppTheme.spacing24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          showAvailabilityModal = false;
                        });
                      },
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacing12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          isOnline = !isOnline;
                          showAvailabilityModal = false;
                        });
                      },
                      child: Text(buttonText),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(PickupStatus status) {
    switch (status) {
      case PickupStatus.pending:
        return AppTheme.warning;
      case PickupStatus.inProgress:
        return AppTheme.info;
      case PickupStatus.completed:
        return AppTheme.success;
      case PickupStatus.declined:
        return AppTheme.error;
    }
  }

  void _navigateToCompleteProfile() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const CompleteProfileScreen(),
      ),
    );
  }
} 