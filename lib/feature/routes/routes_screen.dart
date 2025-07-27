import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_scaffold.dart';

class RoutesScreen extends StatefulWidget {
  const RoutesScreen({super.key});

  @override
  State<RoutesScreen> createState() => _RoutesScreenState();
}

class _RoutesScreenState extends State<RoutesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Map<String, dynamic>> routes = [];
  String currentTab = 'Draft';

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
    routes = [
      {
        'id': '1',
        'name': 'Suruka',
        'address': 'P.O.W Mafemi Crescent, Abuja, Nigeria',
        'amount': 5640.0,
        'status': 'Draft',
        'createdAt': DateTime.now(),
      },
      {
        'id': '2',
        'name': 'Gwagwalada',
        'address': 'Gwagwalada Area, Abuja, Nigeria',
        'amount': 3200.0,
        'status': 'Draft',
        'createdAt': DateTime.now(),
      },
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
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new route
        },
        backgroundColor: AppTheme.primaryGreen,
        child: const Icon(
          Icons.add,
          color: AppTheme.surface,
        ),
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
        'Routes',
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
          Tab(text: 'Draft'),
          Tab(text: 'Reviewing'),
          Tab(text: 'Approved'),
          Tab(text: 'Rejected'),
        ],
        onTap: (index) {
          setState(() {
            currentTab = ['Draft', 'Reviewing', 'Approved', 'Rejected'][index];
          });
        },
      ),
    );
  }

  Widget _buildContent() {
    final filteredRoutes = routes.where((route) => route['status'] == currentTab).toList();

    if (filteredRoutes.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      itemCount: filteredRoutes.length,
      itemBuilder: (context, index) {
        final route = filteredRoutes[index];
        return _buildRouteCard(route);
      },
    );
  }

  Widget _buildRouteCard(Map<String, dynamic> route) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppTheme.spacing12),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppTheme.radius8),
                  ),
                  child: const Icon(
                    Icons.route,
                    color: AppTheme.primaryGreen,
                    size: 20,
                  ),
                ),
                const SizedBox(width: AppTheme.spacing12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        route['name'],
                        style: AppTheme.body1.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppTheme.spacing4),
                      Text(
                        route['address'],
                        style: AppTheme.body2.copyWith(
                          color: AppTheme.textSecondary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Text(
                  'N${route['amount'].toStringAsFixed(0)}',
                  style: AppTheme.body1.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primaryGreen,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // Edit route
                    },
                    child: const Text('Edit routes'),
                  ),
                ),
                const SizedBox(width: AppTheme.spacing12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // Delete route
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.error,
                      side: const BorderSide(color: AppTheme.error),
                    ),
                    child: const Text('Delete routes'),
                  ),
                ),
              ],
            ),
          ],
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
              Icons.location_on,
              color: AppTheme.primaryGreen,
              size: 40,
            ),
          ),
          const SizedBox(height: AppTheme.spacing16),
          Text(
            'No routes',
            style: AppTheme.headline3,
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            'You currently have no routes yet!',
            style: AppTheme.body2.copyWith(
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
} 