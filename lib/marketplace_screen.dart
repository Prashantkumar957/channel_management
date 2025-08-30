import 'package:flutter/material.dart';
import 'models.dart';
import 'collateral_service.dart';
import 'channel_selection_screen.dart';
import 'MarketPlace/ViewSelectionScreen.dart';
import 'MarketPlace/ProductSelectionScreen.dart';
import 'MarketPlace/DistributionScreen.dart';
import 'ChannelListScreen.dart';
import 'ChannelDetailApp.dart';
import 'admin_dashboard_screen.dart';

class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  List<Offering> _offerings = mockOfferings;
  final List<Offering> _selectedOfferings = [];

  void _onOfferingSelected(Offering offering) {
    setState(() {
      if (_selectedOfferings.contains(offering)) {
        _selectedOfferings.remove(offering);
      } else {
        _selectedOfferings.add(offering);
      }
    });
  }

  void _updateCollateralStatus(Offering offering) {
    setState(() {
      offering.hasRequiredCollateral = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Marketplace'),
        backgroundColor: const Color(0xFF1A1B3A),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {},
            tooltip: 'Filter Offerings',
          ),
          // Quick access to marketplace components
          PopupMenuButton<String>(
            onSelected: (value) => _handleQuickAction(context, value),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'view_selection',
                child: ListTile(
                  leading: Icon(Icons.view_module),
                  title: Text('View Selection'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuItem(
                value: 'product_selection',
                child: ListTile(
                  leading: Icon(Icons.shopping_bag),
                  title: Text('Product Selection'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuItem(
                value: 'distribution',
                child: ListTile(
                  leading: Icon(Icons.share),
                  title: Text('Distribution'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ],
      ),
      drawer: _buildNavigationDrawer(context),
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topRight,
            radius: 2.0,
            colors: [
              Color(0xFF1A1B3A),
              Color(0xFF0A0E27),
            ],
          ),
        ),
        child: Column(
          children: [
            // Quick Stats Header
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withValues(alpha: 0.1),
                    Colors.white.withValues(alpha: 0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.2),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem('Total Products', '${_offerings.length}', Icons.inventory),
                  _buildStatItem('Selected', '${_selectedOfferings.length}', Icons.check_circle),
                  _buildStatItem('Ready', '${_offerings.where((o) => o.hasRequiredCollateral).length}', Icons.verified),
                ],
              ),
            ),

            // Products List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _offerings.length,
                itemBuilder: (context, index) {
                  final offering = _offerings[index];
                  final isSelected = _selectedOfferings.contains(offering);
                  return OfferingCard(
                    offering: offering,
                    isSelected: isSelected,
                    onTap: () => _onOfferingSelected(offering),
                    onCollateralAdded: () => _updateCollateralStatus(offering),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _selectedOfferings.isNotEmpty
          ? FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChannelSelectionScreen(
                selectedOfferings: _selectedOfferings,
              ),
            ),
          );
        },
        backgroundColor: const Color(0xFF667eea),
        label: Text('Continue (${_selectedOfferings.length})'),
        icon: const Icon(Icons.arrow_forward_ios),
      )
          : FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ViewSelectionScreen(),
            ),
          );
        },
        backgroundColor: const Color(0xFF11998e),
        label: const Text('Start Distribution'),
        icon: const Icon(Icons.play_arrow),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildNavigationDrawer(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1A1B3A),
              Color(0xFF0A0E27),
            ],
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 35, color: Color(0xFF667eea)),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'CCBUL Marketplace',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Channel Management System',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Marketplace Section
            _buildDrawerSection('MARKETPLACE'),
            _buildDrawerTile(
              context,
              icon: Icons.home,
              title: 'Home',
              subtitle: 'Main marketplace view',
              onTap: () {
                Navigator.pop(context);
              },
            ),
            _buildDrawerTile(
              context,
              icon: Icons.view_module,
              title: 'View Selection',
              subtitle: 'Choose distribution layout',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ViewSelectionScreen()),
                );
              },
            ),
            _buildDrawerTile(
              context,
              icon: Icons.shopping_bag,
              title: 'Product Selection',
              subtitle: 'Select products to distribute',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProductSelectionScreen(),
                  ),
                );
              },
            ),
            _buildDrawerTile(
              context,
              icon: Icons.share,
              title: 'Distribution',
              subtitle: 'Distribute to channels',
              onTap: () {
                Navigator.pop(context);
                if (_selectedOfferings.isNotEmpty) {
                  // Convert Offering to Product for DistributionScreen
                  final products = _selectedOfferings.map((offering) => Product(
                    id: offering.id,
                    name: offering.name,
                    description: offering.description,
                    image: '🛍️', // Default emoji
                    category: offering.category,
                    collaterals: ['Images', 'Videos'],
                    basePrice: offering.price,
                    primaryColor: Colors.blue,
                    secondaryColor: Colors.lightBlue,
                    sizes: ['Standard'],
                    brand: 'CCBUL',
                  )).toList();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DistributionScreen(
                        selectedProducts: products,
                        viewType: DistributionViewType.verticalLayout,
                      ),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please select products first'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                }
              },
            ),

            const Divider(color: Colors.white24),

            // Channel Management Section
            _buildDrawerSection('CHANNEL MANAGEMENT'),
            _buildDrawerTile(
              context,
              icon: Icons.list,
              title: 'Channel List',
              subtitle: 'Manage all channels',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChannelListScreen()),
                );
              },
            ),
            _buildDrawerTile(
              context,
              icon: Icons.campaign,
              title: 'Campaign Setup',
              subtitle: 'Create marketing campaigns',
              onTap: () {
                Navigator.pop(context);
                if (_selectedOfferings.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChannelSelectionScreen(
                        selectedOfferings: _selectedOfferings,
                      ),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please select offerings first'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                }
              },
            ),
            _buildDrawerTile(
              context,
              icon: Icons.admin_panel_settings,
              title: 'Admin Dashboard',
              subtitle: 'Administrative controls',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AdminDashboardScreen()),
                );
              },
            ),

            const Divider(color: Colors.white24),

            // Tools Section
            _buildDrawerSection('TOOLS & SERVICES'),
            _buildDrawerTile(
              context,
              icon: Icons.folder,
              title: 'Collateral Manager',
              subtitle: 'Manage marketing materials',
              onTap: () {
                Navigator.pop(context);
                CollateralService.showCollateralOptions(context, 'General');
              },
            ),
            _buildDrawerTile(
              context,
              icon: Icons.analytics,
              title: 'Analytics',
              subtitle: 'View performance metrics',
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Analytics feature coming soon!')),
                );
              },
            ),
            _buildDrawerTile(
              context,
              icon: Icons.settings,
              title: 'Settings',
              subtitle: 'App preferences',
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Settings feature coming soon!')),
                );
              },
            ),

            const SizedBox(height: 20),

            // Footer
            Container(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Version 1.0.0\nCCBUL Marketplace',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.5),
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerSection(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white.withValues(alpha: 0.6),
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.0,
        ),
      ),
    );
  }

  Widget _buildDrawerTile(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String subtitle,
        required VoidCallback onTap,
      }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white.withValues(alpha: 0.1),
              Colors.white.withValues(alpha: 0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: Colors.white.withValues(alpha: 0.7),
          fontSize: 12,
        ),
      ),
      onTap: onTap,
      hoverColor: Colors.white.withValues(alpha: 0.1),
    );
  }

  void _handleQuickAction(BuildContext context, String action) {
    switch (action) {
      case 'view_selection':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ViewSelectionScreen()),
        );
        break;
      case 'product_selection':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ProductSelectionScreen()),
        );
        break;
      case 'distribution':
        if (_selectedOfferings.isNotEmpty) {
          final products = _selectedOfferings.map((offering) => Product(
            id: offering.id,
            name: offering.name,
            description: offering.description,
            image: '🛍️',
            category: offering.category,
            collaterals: ['Images', 'Videos'],
            basePrice: offering.price,
            primaryColor: Colors.blue,
            secondaryColor: Colors.lightBlue,
            sizes: ['Standard'],
            brand: 'CCBUL',
          )).toList();

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DistributionScreen(
                selectedProducts: products,
                viewType: DistributionViewType.verticalLayout,
              ),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Please select products first'),
              backgroundColor: Colors.orange,
            ),
          );
        }
        break;
    }
  }
}

class OfferingCard extends StatelessWidget {
  final Offering offering;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onCollateralAdded;

  const OfferingCard({
    super.key,
    required this.offering,
    required this.isSelected,
    required this.onTap,
    required this.onCollateralAdded,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isSelected ? Colors.deepPurpleAccent : Colors.transparent,
          width: 2,
        ),
      ),
      color: const Color(0xFF1A1B3A),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      offering.imageUrl,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.image,
                            color: Colors.white,
                            size: 40,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          offering.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${offering.category} > ${offering.subCategory}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white.withValues(alpha: 0.7),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '₹${offering.price.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurpleAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                offering.description,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const Divider(height: 24, color: Colors.white24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (offering.hasRequiredCollateral)
                    const StatusChip(
                      label: 'Collateral Ready',
                      icon: Icons.check_circle,
                      color: Colors.green,
                    )
                  else
                    const StatusChip(
                      label: 'Collateral Missing',
                      icon: Icons.warning,
                      color: Colors.orange,
                    ),
                  if (!offering.hasRequiredCollateral)
                    TextButton.icon(
                      onPressed: () {
                        CollateralService.showCollateralOptions(
                          context,
                          offering.name,
                          onCollateralAdded: onCollateralAdded,
                        );
                      },
                      icon: const Icon(Icons.add_circle_outline, size: 18),
                      label: const Text('Add Now'),
                    ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;

  const StatusChip({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
