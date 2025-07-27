import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_scaffold.dart';
import 'pickup_details_screen.dart';

class PickupScreen extends StatefulWidget {
  const PickupScreen({super.key});

  @override
  State<PickupScreen> createState() => _PickupScreenState();
}

class _PickupScreenState extends State<PickupScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  String _currentTab = 'pending';

  // Mock pickup data
  final List<Map<String, dynamic>> _pendingPickups = [
    {
      'id': '1',
      'chefName': 'Chef Adesina palace',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null, // Use null to trigger fallback icon
      'status': 'pending',
    },
    {
      'id': '2',
      'chefName': 'Chef Malachi kitchen',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null,
      'status': 'pending',
    },
    {
      'id': '3',
      'chefName': 'Chef Mathias delicacy',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null,
      'status': 'pending',
    },
  ];

  final List<Map<String, dynamic>> _inProgressPickups = [
    {
      'id': '4',
      'chefName': 'Chef Adesina palace',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null,
      'status': 'picked_up',
    },
    {
      'id': '5',
      'chefName': 'Chef Malachi kitchen',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null,
      'status': 'in_progress',
    },
    {
      'id': '6',
      'chefName': 'Chef Mathias delicacy',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null,
      'status': 'in_progress',
    },
    {
      'id': '7',
      'chefName': 'Chef Malachi kitchen',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null,
      'status': 'in_progress',
    },
  ];

  final List<Map<String, dynamic>> _completedPickups = [
    {
      'id': '8',
      'chefName': 'Chef Adesina palace',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null,
      'status': 'picked_up',
    },
    {
      'id': '9',
      'chefName': 'Chef Malachi kitchen',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null,
      'status': 'completed',
    },
    {
      'id': '10',
      'chefName': 'Chef Mathias delicacy',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null,
      'status': 'accepted',
    },
    {
      'id': '11',
      'chefName': 'Chef Malachi kitchen',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null,
      'status': 'completed',
    },
  ];

  final List<Map<String, dynamic>> _declinedPickups = [
    {
      'id': '12',
      'chefName': 'Chef Adesina palace',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null,
      'status': 'declined',
    },
    {
      'id': '13',
      'chefName': 'Chef Malachi kitchen',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null,
      'status': 'declined',
    },
    {
      'id': '14',
      'chefName': 'Chef Mathias delicacy',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null,
      'status': 'declined',
    },
    {
      'id': '15',
      'chefName': 'Chef Malachi kitchen',
      'address': '123 Main street downtown',
      'fullAddress': '123 main Lagos, Nigeria',
      'image': null,
      'status': 'declined',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      setState(() {
        switch (_tabController.index) {
          case 0:
            _currentTab = 'pending';
            break;
          case 1:
            _currentTab = 'in_progress';
            break;
          case 2:
            _currentTab = 'completed';
            break;
          case 3:
            _currentTab = 'declined';
            break;
        }
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Pick up',
      body: Column(
        children: [
          // Tab Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacing16),
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              indicatorColor: AppTheme.primaryGreen,
              indicatorWeight: 3,
              labelColor: AppTheme.primaryGreen,
              unselectedLabelColor: AppTheme.textSecondary,
              labelStyle: AppTheme.body2.copyWith(
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: AppTheme.body2.copyWith(
                fontWeight: FontWeight.w500,
              ),
              tabs: [
                _buildTab('Pending', Icons.schedule, _pendingPickups.isNotEmpty),
                _buildTab('In progress', Icons.sync, _inProgressPickups.isNotEmpty),
                _buildTab('Completed', Icons.check_circle, _completedPickups.isNotEmpty),
                _buildTab('Declined', Icons.cancel, _declinedPickups.isNotEmpty),
              ],
            ),
          ),
          
          // Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildPickupList(_pendingPickups, 'pending'),
                _buildPickupList(_inProgressPickups, 'in_progress'),
                _buildPickupList(_completedPickups, 'completed'),
                _buildPickupList(_declinedPickups, 'declined'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String title, IconData icon, bool hasItems) {
    return Tab(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: hasItems ? AppTheme.primaryGreen : AppTheme.textSecondary,
          ),
          const SizedBox(width: AppTheme.spacing4),
          Text(title),
        ],
      ),
    );
  }

  Widget _buildPickupList(List<Map<String, dynamic>> pickups, String status) {
    if (pickups.isEmpty) {
      return _buildEmptyState(status);
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      itemCount: pickups.length,
      itemBuilder: (context, index) {
        final pickup = pickups[index];
        return _buildPickupCard(pickup);
      },
    );
  }

  Widget _buildEmptyState(String status) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(60),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.divider.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Icon(
              Icons.local_shipping,
              size: 60,
              color: AppTheme.primaryGreen,
            ),
          ),
          const SizedBox(height: AppTheme.spacing24),
          Text(
            'No pick up',
            style: AppTheme.headline3.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            'You currently have no active pick up yet!',
            style: AppTheme.body1.copyWith(
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPickupCard(Map<String, dynamic> pickup) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppTheme.spacing16),
      padding: const EdgeInsets.all(AppTheme.spacing16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radius12),
        boxShadow: [
          BoxShadow(
            color: AppTheme.divider.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Chef Image
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: AppTheme.divider,
            ),
            child: pickup['image'] != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Image.network(
                      pickup['image'],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return _buildChefIcon();
                      },
                    ),
                  )
                : _buildChefIcon(),
          ),
          
          const SizedBox(width: AppTheme.spacing16),
          
          // Pickup Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pickup['chefName'],
                  style: AppTheme.body1.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppTheme.spacing4),
                Text(
                  pickup['address'],
                  style: AppTheme.body2.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
                                 if (pickup['fullAddress'] != null) ...[
                   const SizedBox(height: AppTheme.spacing4),
                   Text(
                    pickup['fullAddress'],
                    style: AppTheme.body2.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
                
                // Status Badge
                if (pickup['status'] != 'pending') ...[
                  const SizedBox(height: AppTheme.spacing8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.spacing8,
                      vertical: AppTheme.spacing4,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(pickup['status']).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppTheme.radius4),
                    ),
                    child: Text(
                      _getStatusText(pickup['status']),
                      style: AppTheme.body2.copyWith(
                        color: _getStatusColor(pickup['status']),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          // Action Button
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => PickupDetailsScreen(pickupData: pickup),
                ),
              );
            },
            icon: Icon(
              Icons.arrow_forward_ios,
              color: AppTheme.textSecondary,
              size: 16,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'picked_up':
      case 'accepted':
        return AppTheme.primaryGreen;
      case 'in_progress':
        return Colors.orange;
      case 'completed':
        return Colors.blue;
      case 'declined':
        return Colors.red;
      default:
        return AppTheme.textSecondary;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'picked_up':
        return 'Picked Up';
      case 'in_progress':
        return 'In Progress';
      case 'accepted':
        return 'Accepted';
      case 'completed':
        return 'Completed';
      case 'declined':
        return 'Declined';
      default:
        return 'Pending';
    }
  }

  Widget _buildChefIcon() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.primaryGreen.withOpacity(0.1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Icon(
        Icons.restaurant,
        color: AppTheme.primaryGreen,
        size: 30,
      ),
    );
  }

  void _showPickupDetails(Map<String, dynamic> pickup) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Icon(
                Icons.restaurant,
                size: 40,
                color: AppTheme.primaryGreen,
              ),
            ),
            const SizedBox(height: AppTheme.spacing16),
            Text(
              pickup['chefName'],
              style: AppTheme.headline4.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppTheme.spacing8),
            Text(
              pickup['address'],
              style: AppTheme.body1.copyWith(
                color: AppTheme.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            if (pickup['fullAddress'] != null) ...[
              const SizedBox(height: AppTheme.spacing4),
              Text(
                pickup['fullAddress'],
                style: AppTheme.body1.copyWith(
                  color: AppTheme.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: AppTheme.spacing24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.textPrimary,
                      side: BorderSide(color: AppTheme.divider),
                      padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius8),
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: AppTheme.body2.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppTheme.spacing12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      // Handle pickup action
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Pickup action completed!'),
                          backgroundColor: AppTheme.primaryGreen,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryGreen,
                      foregroundColor: AppTheme.surface,
                      padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius8),
                      ),
                    ),
                    child: Text(
                      'Accept',
                      style: AppTheme.body2.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
} 