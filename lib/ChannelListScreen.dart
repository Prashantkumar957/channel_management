import 'package:flutter/material.dart';
import 'collateral_service.dart';
import 'models.dart';

class ChannelListScreen extends StatelessWidget {
  final List<Channel> channels = [
    Channel(
      id: '1',
      name: 'Tech Channel',
      logoUrl: 'https://images.unsplash.com/photo-1518709268805-4e9042af2176?w=100&h=100&fit=crop&crop=face',
      bannerUrl: 'https://www.shutterstock.com/image-vector/futuristic-red-black-abstract-gaming-600nw-1835542783.jpg',
      title: 'Technology Updates',
      category: 'Technology',
      description: 'Latest technology news and updates for tech enthusiasts.',
      totalMembers: 15000,
      members: 15000,
      demographics: MemberDemographics(women: 6000, men: 7500, kids: 1000, others: 500),
      demography: 'Mixed audience',
      geography: 'India',
      location: 'India',
      channelLink: 'https://t.me/techchannel',
      platform: 'Telegram',
      pricePerPost: 5000,
      icon: Icons.computer,
      color: Colors.blue,
      isVerified: true,
      pricingType: PricingType.paid,
      engagement: 85.5,
      type: 'Telegram',
      productId: 'prod_001',
      packages: [
        Package(
          id: '1',
          name: 'Product Showcase',
          type: PackageType.productPost,
          cost: 5000,
          description: 'Showcase your product to tech audience',
        ),
        Package(
          id: '2',
          name: 'Job Posting',
          type: PackageType.jobPost,
          cost: 3000,
          description: 'Post job opportunities',
        ),
      ],
    ),
    Channel(
      id: '2',
      name: 'Lifestyle Channel',
      logoUrl: 'https://images.unsplash.com/photo-1494790108755-2616b73e0e88?w=100&h=100&fit=crop&crop=face',
      bannerUrl: 'https://i.pinimg.com/736x/5b/21/92/5b21921be2b508be1dad2da3ccfa6609.jpg',
      title: 'Lifestyle & Fashion',
      category: 'Lifestyle',
      description: 'Fashion trends, lifestyle tips, and beauty advice.',
      totalMembers: 25000,
      members: 25000,
      demographics: MemberDemographics(women: 18000, men: 5000, kids: 1500, others: 500),
      demography: 'Women focused',
      geography: 'India',
      location: 'India',
      channelLink: 'https://t.me/lifestylechannel',
      platform: 'Telegram',
      pricePerPost: 8000,
      icon: Icons.style,
      color: Colors.pink,
      isVerified: true,
      pricingType: PricingType.paid,
      engagement: 92.1,
      type: 'Telegram',
      productId: 'prod_002',
      packages: [
        Package(
          id: '4',
          name: 'Fashion Post',
          type: PackageType.productPost,
          cost: 8000,
          description: 'Promote fashion products',
        ),
      ],
    ),
    Channel(
      id: '3',
      name: 'Business Channel',
      logoUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&h=100&fit=crop&crop=face',
      bannerUrl: 'https://images.unsplash.com/photo-1560472354-b33ff0c44a43?w=800&h=300&fit=crop',
      title: 'Business Growth Hub',
      category: 'Business',
      description: 'Business tips, entrepreneurship, and growth strategies.',
      totalMembers: 12000,
      members: 12000,
      demographics: MemberDemographics(women: 4000, men: 7000, kids: 500, others: 500),
      demography: 'Business professionals',
      geography: 'Global',
      location: 'Global',
      channelLink: 'https://linkedin.com/company/business',
      platform: 'LinkedIn',
      pricePerPost: 6000,
      icon: Icons.business,
      color: Colors.green,
      isVerified: true,
      pricingType: PricingType.paid,
      engagement: 78.3,
      type: 'LinkedIn',
      productId: 'prod_003',
      packages: [
        Package(
          id: '5',
          name: 'Business Post',
          type: PackageType.productPost,
          cost: 6000,
          description: 'Promote business services',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Channels', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        actions: [
          IconButton(
            icon: Icon(Icons.schedule),
            tooltip: 'Campaign Scheduler',
            onPressed: () => Navigator.pushNamed(context, '/campaign-scheduler'),
          ),
          IconButton(
            icon: Icon(Icons.folder),
            tooltip: 'Manage Collateral',
            onPressed: () => _showCollateralOptions(context),
          ),
          SizedBox(width: 8),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.grey.shade100, Colors.white],
          ),
        ),
        child: Column(
          children: [
            // Dashboard Header
            Container(
              margin: EdgeInsets.all(8),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.black87,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.dashboard, color: Colors.white, size: 18),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Channel Dashboard',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            Text(
                              '${channels.length} Active Channels',
                              style: TextStyle(color: Colors.grey[600], fontSize: 10),
                            ),
                            Text(
                              'Total Members: ${channels.fold(0, (sum, channel) => sum + channel.totalMembers)}',
                              style: TextStyle(
                                color: Colors.black87,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatusCard(
                        icon: Icons.check_circle,
                        label: 'Ready',
                        count: '12',
                        color: Colors.green,
                        onTap: () => _showProductStatus(context, 'ready'),
                      ),
                      _buildStatusCard(
                        icon: Icons.warning,
                        label: 'Missing',
                        count: '5',
                        color: Colors.orange,
                        onTap: () => _showProductStatus(context, 'missing'),
                      ),
                      _buildStatusCard(
                        icon: Icons.add_circle,
                        label: 'Create',
                        count: '+',
                        color: Colors.blue,
                        onTap: () => _showCollateralOptions(context),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Channels List
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 8),
                itemCount: channels.length,
                itemBuilder: (context, index) {
                  final channel = channels[index];
                  final bool hasCollateral = _getCollateralStatus(channel.productId);
                  final Color statusColor = hasCollateral ? Colors.green.shade700 : Colors.orange.shade700;
                  final Color statusBgColor = hasCollateral ? Colors.green.shade100 : Colors.orange.shade100;
                  final String statusText = hasCollateral ? 'Ready' : 'Missing';
                  final IconData statusIcon = hasCollateral ? Icons.check : Icons.warning;

                  return Container(
                    margin: EdgeInsets.only(bottom: 8),
                    child: Card(
                      elevation: 6,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, '/channel-detail', arguments: channel);
                        },
                        child: Container(
                          padding: EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Hero(
                                    tag: 'channel_${channel.id}',
                                    child: CircleAvatar(
                                      radius: 22,
                                      backgroundImage: NetworkImage(channel.logoUrl),
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          channel.title,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Row(
                                          children: [
                                            Container(
                                              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: Colors.black87,
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child: Text(
                                                channel.category,
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 8,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: 6),
                                            Container(
                                              padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: statusBgColor,
                                                borderRadius: BorderRadius.circular(6),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(statusIcon, size: 8, color: statusColor),
                                                  SizedBox(width: 2),
                                                  Text(
                                                    statusText,
                                                    style: TextStyle(
                                                      fontSize: 7,
                                                      color: statusColor,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          '${channel.totalMembers} members • ${channel.geography}',
                                          style: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 9,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  PopupMenuButton<String>(
                                    onSelected: (value) => _handleChannelAction(context, value, channel),
                                    itemBuilder: (context) => [
                                      PopupMenuItem(
                                        value: 'view',
                                        child: Text('View Channel', style: TextStyle(fontSize: 12)),
                                      ),
                                      PopupMenuItem(
                                        value: 'campaign',
                                        child: Text('Start Campaign', style: TextStyle(fontSize: 12)),
                                      ),
                                      PopupMenuItem(
                                        value: 'collateral',
                                        child: Text('Manage Collateral', style: TextStyle(fontSize: 12)),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Text(
                                channel.description,
                                style: TextStyle(color: Colors.grey[700], fontSize: 10),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${channel.packages.length} Packages',
                                    style: TextStyle(
                                      color: Colors.black87,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      channel.platform,
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 8,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Add new channel feature coming soon!')),
          );
        },
        label: Text('Add Channel'),
        icon: Icon(Icons.add),
        backgroundColor: Colors.black,
      ),
    );
  }

  Widget _buildStatusCard({
    required IconData icon,
    required String label,
    required String count,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 16),
            SizedBox(height: 2),
            Text(
              count,
              style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold),
            ),
            Text(
              label,
              style: TextStyle(color: color, fontSize: 8, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  bool _getCollateralStatus(String? productId) {
    if (productId == null) return false;
    final product = CollateralService.getProductSync(productId);
    return product?.hasRequiredCollateral ?? false;
  }

  void _handleChannelAction(BuildContext context, String action, Channel channel) {
    switch (action) {
      case 'view':
        Navigator.pushNamed(context, '/channel-detail', arguments: channel);
        break;
      case 'campaign':
        Navigator.pushNamed(context, '/campaign-scheduler');
        break;
      case 'collateral':
        _showCollateralOptions(context);
        break;
    }
  }

  void _showProductStatus(BuildContext context, String status) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              status == 'ready' ? 'Products Ready for Campaign' : 'Products Missing Collateral',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            if (status == 'ready') ...[
              ListTile(
                leading: Icon(Icons.check_circle, color: Colors.green),
                title: Text('Product A'),
                subtitle: Text('Complete collateral available'),
              ),
            ] else ...[
              ListTile(
                leading: Icon(Icons.warning, color: Colors.orange),
                title: Text('Product B'),
                subtitle: Text('Missing: Images, Video'),
              ),
            ],
            if (status != 'ready')
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _showCollateralOptions(context);
                },
                child: Text('Add Missing Collateral'),
              ),
          ],
        ),
      ),
    );
  }

  void _showCollateralOptions(BuildContext context) {
    CollateralService.showCollateralOptions(context, 'General');
  }
}
