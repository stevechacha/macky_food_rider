import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/status_card.dart';
import '../../core/models/pickup_model.dart';

class PickupScreen extends StatefulWidget {
  const PickupScreen({super.key});

  @override
  State<PickupScreen> createState() => _PickupScreenState();
}

class _PickupScreenState extends State<PickupScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Pickup> pickups = [];
  PickupStatus currentTab = PickupStatus.pending;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadMockData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadMockData() {
    pickups = [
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
        status: PickupStatus.pending,
        createdAt: DateTime.now(),
      ),
    ];
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Order',
      body: Column(
        children: [
          _buildSubtitle(),
          _buildTabs(),
          Expanded(
            child: _buildContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildSubtitle() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacing16,
        vertical: AppTheme.spacing12,
      ),
      child: Text(
        'Pick up',
        style: AppTheme.headline3.copyWith(
          color: AppTheme.textSecondary,
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacing16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radius8),
        boxShadow: AppTheme.cardShadow,
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: AppTheme.primaryGreen,
          borderRadius: BorderRadius.circular(AppTheme.radius8),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: AppTheme.surface,
        unselectedLabelColor: AppTheme.textSecondary,
        labelStyle: AppTheme.body2.copyWith(fontWeight: FontWeight.w600),
        unselectedLabelStyle: AppTheme.body2,
        tabs: const [
          Tab(text: 'Pending'),
          Tab(text: 'Inprogress'),
          Tab(text: 'Completed'),
          Tab(text: 'Declined'),
        ],
        onTap: (index) {
          setState(() {
            currentTab = PickupStatus.values[index];
          });
        },
      ),
    );
  }

  Widget _buildContent() {
    final filteredPickups = pickups.where((pickup) => pickup.status == currentTab).toList();

    if (filteredPickups.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      itemCount: filteredPickups.length,
      itemBuilder: (context, index) {
        final pickup = filteredPickups[index];
        return PickupCard(
          restaurantName: pickup.restaurantName,
          address: pickup.address,
          imageUrl: pickup.restaurantImage,
          status: pickup.status.name.toUpperCase(),
          statusColor: _getStatusColor(pickup.status),
          onTap: () {
            // Navigate to pickup details
          },
        );
      },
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
            'You currently have no active pick up yet!',
            style: AppTheme.body2.copyWith(
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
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
} 