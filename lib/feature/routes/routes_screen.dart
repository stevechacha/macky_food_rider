import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/map_widget.dart';

class RoutesScreen extends StatefulWidget {
  const RoutesScreen({super.key});

  @override
  State<RoutesScreen> createState() => _RoutesScreenState();
}

class _RoutesScreenState extends State<RoutesScreen> {
  bool _hasRoutes = false;
  List<Map<String, dynamic>> _routes = [];
  bool _showAddRouteModal = false;

  @override
  void initState() {
    super.initState();
    _loadMockRoutes();
  }

  void _loadMockRoutes() {
    _routes = [
      {
        'id': '1',
        'name': 'Central Business District',
        'address': 'Victoria Island, Lagos',
        'status': 'active',
        'earnings': '₦15,000',
        'latitude': 6.5244,
        'longitude': 3.3792,
      },
      {
        'id': '2',
        'name': 'Ikeja Route',
        'address': 'Ikeja, Lagos',
        'status': 'inactive',
        'earnings': '₦12,500',
        'latitude': 6.6018,
        'longitude': 3.3515,
      },
      {
        'id': '3',
        'name': 'Lekki Peninsula',
        'address': 'Lekki, Lagos',
        'status': 'active',
        'earnings': '₦18,000',
        'latitude': 6.4369,
        'longitude': 3.4567,
      },
    ];
    _hasRoutes = _routes.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Routes',
      actions: [
        IconButton(
          onPressed: () {
            setState(() {
              _showAddRouteModal = true;
            });
          },
          icon: const Icon(Icons.add),
        ),
      ],
      body: _hasRoutes ? _buildRoutesList() : _buildEmptyState(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: AppTheme.primaryGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(60),
            ),
            child: Icon(
              Icons.route,
              size: 60,
              color: AppTheme.primaryGreen,
            ),
          ),
          const SizedBox(height: AppTheme.spacing24),
          Text(
            'No routes yet',
            style: AppTheme.headline4.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            'Add your first route to start earning',
            style: AppTheme.body1.copyWith(
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppTheme.spacing32),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _showAddRouteModal = true;
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryGreen,
              foregroundColor: AppTheme.surface,
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacing24,
                vertical: AppTheme.spacing12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radius8),
              ),
            ),
            child: Text(
              'Add Route',
              style: AppTheme.body2.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoutesList() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      itemCount: _routes.length,
      itemBuilder: (context, index) {
        return _buildRouteCard(_routes[index]);
      },
    );
  }

  Widget _buildRouteCard(Map<String, dynamic> route) {
    final isActive = route['status'] == 'active';
    
    return Container(
      margin: const EdgeInsets.only(bottom: AppTheme.spacing16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Map Widget
          MapWidget(
            height: 150,
            latitude: route['latitude'],
            longitude: route['longitude'],
            routeName: route['name'],
          ),
          
          // Route Details
          Padding(
            padding: const EdgeInsets.all(AppTheme.spacing16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            route['name'],
                            style: AppTheme.headline4.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (route['address'] != null) ...[
                            const SizedBox(height: AppTheme.spacing4),
                            Text(
                              route['address'],
                              style: AppTheme.body2.copyWith(
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Switch(
                      value: isActive,
                      onChanged: (value) {
                        setState(() {
                          route['status'] = value ? 'active' : 'inactive';
                        });
                      },
                      activeColor: AppTheme.primaryGreen,
                    ),
                  ],
                ),
                
                const SizedBox(height: AppTheme.spacing12),
                
                // Status and Earnings
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.spacing8,
                        vertical: AppTheme.spacing4,
                      ),
                      decoration: BoxDecoration(
                        color: isActive 
                            ? AppTheme.primaryGreen.withOpacity(0.1)
                            : AppTheme.textSecondary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppTheme.radius4),
                      ),
                      child: Text(
                        isActive ? 'Active' : 'Inactive',
                        style: AppTheme.body2.copyWith(
                          color: isActive 
                              ? AppTheme.primaryGreen
                              : AppTheme.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      route['earnings'],
                      style: AppTheme.body1.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: AppTheme.spacing12),
                
                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          // Edit route functionality
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.textPrimary,
                          side: BorderSide(color: AppTheme.divider),
                          padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppTheme.radius8),
                          ),
                        ),
                        child: Text(
                          'Edit',
                          style: AppTheme.body2.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppTheme.spacing12),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          _showDeleteConfirmation(route);
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: BorderSide(color: Colors.red),
                          padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppTheme.radius8),
                          ),
                        ),
                        child: Text(
                          'Delete',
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
        ],
      ),
    );
  }

  void _showDeleteConfirmation(Map<String, dynamic> route) {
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
                Icons.location_on,
                size: 40,
                color: AppTheme.primaryGreen,
              ),
            ),
            const SizedBox(height: AppTheme.spacing16),
            Text(
              'Delete route',
              style: AppTheme.headline4.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppTheme.spacing8),
            Text(
              'Are you sure you want to permanently delete this route? This action cannot be undone.',
              style: AppTheme.body1.copyWith(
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
                      setState(() {
                        _routes.remove(route);
                        _hasRoutes = _routes.isNotEmpty;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Route deleted successfully!'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: AppTheme.surface,
                      padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius8),
                      ),
                    ),
                    child: Text(
                      'Delete',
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

  Widget _buildAddRoutesModal() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Add Route',
            style: AppTheme.headline3.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppTheme.spacing16),
          Text(
            'Create a new delivery route to start earning',
            style: AppTheme.body1.copyWith(
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppTheme.spacing24),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Navigate to add route screen
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryGreen,
              foregroundColor: AppTheme.surface,
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacing24,
                vertical: AppTheme.spacing12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radius8),
              ),
            ),
            child: Text(
              'Create Route',
              style: AppTheme.body2.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
} 