import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'collateral_service.dart';
import 'models.dart';

class ChannelDetailScreen extends StatefulWidget {
  final Channel channel;
  const ChannelDetailScreen({Key? key, required this.channel}) : super(key: key);

  @override
  _ChannelDetailScreenState createState() => _ChannelDetailScreenState();
}

class _ChannelDetailScreenState extends State<ChannelDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            backgroundColor: Colors.black,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                widget.channel.name,
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
              ),
              background: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(widget.channel.bannerUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withValues(alpha: 0.7)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.campaign, color: Colors.white),
                onPressed: () => Navigator.pushNamed(context, '/campaign-scheduler'),
              ),
              PopupMenuButton<String>(
                icon: Icon(Icons.more_vert, color: Colors.white),
                onSelected: (value) => _handleMenuAction(value),
                itemBuilder: (context) => [
                  PopupMenuItem(value: 'edit', child: Text('Edit Channel')),
                  PopupMenuItem(value: 'analytics', child: Text('View Analytics')),
                  PopupMenuItem(value: 'share', child: Text('Share Channel')),
                ],
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                children: [
                  _buildChannelHeader(),
                  SizedBox(height: 12),
                  _buildQuickActions(),
                  SizedBox(height: 12),
                  _buildMemberAnalytics(),
                  SizedBox(height: 12),
                  _buildEngagementStats(),
                  SizedBox(height: 12),
                  _buildChannelInfo(),
                  SizedBox(height: 12),
                  _buildPackages(),
                  SizedBox(height: 12),
                  _buildCollateralSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChannelHeader() {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.1), spreadRadius: 1, blurRadius: 6)],
      ),
      child: Row(
        children: [
          Hero(
            tag: 'channel_${widget.channel.id}',
            child: CircleAvatar(
              radius: 28,
              backgroundImage: NetworkImage(widget.channel.logoUrl),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.channel.title,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                SizedBox(height: 4),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    widget.channel.category,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 10),
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  '${widget.channel.totalMembers} Members • ${widget.channel.geography}',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.verified, color: Colors.blue.shade700, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.1), spreadRadius: 1, blurRadius: 6)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildQuickActionButton(
            icon: Icons.campaign,
            label: 'Campaign',
            color: Colors.blue,
            onTap: () => Navigator.pushNamed(context, '/campaign-scheduler'),
          ),
          _buildQuickActionButton(
            icon: Icons.folder,
            label: 'Collateral',
            color: Colors.green,
            onTap: () => _showCollateralOptions(),
          ),
          _buildQuickActionButton(
            icon: Icons.analytics,
            label: 'Analytics',
            color: Colors.orange,
            onTap: () => _showAnalytics(),
          ),
          _buildQuickActionButton(
            icon: Icons.link,
            label: 'Visit',
            color: Colors.purple,
            onTap: () => _visitChannel(),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMemberAnalytics() {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.1), spreadRadius: 1, blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.analytics, color: Colors.black87, size: 18),
              SizedBox(width: 8),
              Text(
                'Member Demographics',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              Spacer(),
              Text('Last updated: Today', style: TextStyle(fontSize: 9, color: Colors.grey[500])),
            ],
          ),
          SizedBox(height: 16),
          Container(
            height: 160,
            child: PieChart(
              PieChartData(
                sections: _buildPieChartSections(),
                centerSpaceRadius: 50,
                sectionsSpace: 2,
                pieTouchData: PieTouchData(enabled: true),
              ),
            ),
          ),
          SizedBox(height: 16),
          _buildLegend(),
        ],
      ),
    );
  }

  List<PieChartSectionData> _buildPieChartSections() {
    final demographics = widget.channel.demographics;
    final total = demographics.women + demographics.men + demographics.kids + demographics.others;

    return [
      PieChartSectionData(
        value: demographics.women.toDouble(),
        title: '${(demographics.women / total * 100).toInt()}%',
        color: Colors.black,
        radius: 55,
        titleStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white),
      ),
      PieChartSectionData(
        value: demographics.men.toDouble(),
        title: '${(demographics.men / total * 100).toInt()}%',
        color: Colors.grey.shade700,
        radius: 55,
        titleStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white),
      ),
      PieChartSectionData(
        value: demographics.kids.toDouble(),
        title: '${(demographics.kids / total * 100).toInt()}%',
        color: Colors.grey.shade500,
        radius: 55,
        titleStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white),
      ),
      PieChartSectionData(
        value: demographics.others.toDouble(),
        title: '${(demographics.others / total * 100).toInt()}%',
        color: Colors.grey.shade300,
        radius: 55,
        titleStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black87),
      ),
    ];
  }

  Widget _buildLegend() {
    final demographics = widget.channel.demographics;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildLegendItem('Women', demographics.women, Colors.black),
        _buildLegendItem('Men', demographics.men, Colors.grey.shade700),
        _buildLegendItem('Kids', demographics.kids, Colors.grey.shade500),
        _buildLegendItem('Others', demographics.others, Colors.grey.shade300),
      ],
    );
  }

  Widget _buildLegendItem(String label, int count, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(7)),
          ),
          SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.black87)),
          Text(count.toString(), style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey[700])),
        ],
      ),
    );
  }

  Widget _buildEngagementStats() {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.1), spreadRadius: 1, blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.trending_up, color: Colors.blue.shade700, size: 18),
              SizedBox(width: 8),
              Text('Engagement Statistics', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildStatCard('Daily Views', '12.5K', Icons.visibility, Colors.blue)),
              SizedBox(width: 8),
              Expanded(child: _buildStatCard('Engagement', '8.3%', Icons.favorite, Colors.red)),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Expanded(child: _buildStatCard('Growth Rate', '+2.1%', Icons.trending_up, Colors.green)),
              SizedBox(width: 8),
              Expanded(child: _buildStatCard('Active Users', '85%', Icons.person, Colors.orange)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          SizedBox(height: 4),
          Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color)),
          Text(title, style: TextStyle(fontSize: 9, color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildChannelInfo() {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.1), spreadRadius: 1, blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, color: Colors.black87, size: 18),
              SizedBox(width: 8),
              Text('Channel Information', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
            ],
          ),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(8)),
            child: Text(widget.channel.description, style: TextStyle(color: Colors.grey[700], fontSize: 12, height: 1.4)),
          ),
          SizedBox(height: 12),
          _buildInfoRow(Icons.desktop_windows, 'Platform', widget.channel.platform),
          _buildInfoRow(Icons.location_on, 'Geography', widget.channel.geography),
          _buildInfoRow(Icons.link, 'Channel Link', widget.channel.channelLink),
          _buildInfoRow(Icons.calendar_today, 'Created', '6 months ago'),
          _buildInfoRow(Icons.update, 'Last Updated', '2 hours ago'),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          Icon(icon, color: Colors.black87, size: 16),
          SizedBox(width: 8),
          Text('$label:', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Colors.black87)),
          SizedBox(width: 8),
          Expanded(child: Text(value, style: TextStyle(color: Colors.grey[700], fontSize: 12))),
        ],
      ),
    );
  }

  Widget _buildPackages() {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.1), spreadRadius: 1, blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.shopping_bag, color: Colors.green.shade700, size: 18),
              SizedBox(width: 8),
              Text('Available Packages', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
              Spacer(),
              Text('${widget.channel.packages.length} packages', style: TextStyle(fontSize: 10, color: Colors.grey[500])),
            ],
          ),
          SizedBox(height: 12),
          ...widget.channel.packages.map((package) => _buildPackageCard(package)),
        ],
      ),
    );
  }

  Widget _buildPackageCard(Package package) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.grey.shade50, Colors.white], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _getPackageColor(package.type).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(_getPackageIcon(package.type), color: _getPackageColor(package.type), size: 20),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(package.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87)),
                SizedBox(height: 4),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: _getPackageColor(package.type).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _getPackageTypeText(package.type),
                    style: TextStyle(color: _getPackageColor(package.type), fontSize: 9, fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(height: 6),
                Text(package.description, style: TextStyle(color: Colors.grey[600], fontSize: 11), maxLines: 2, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          Column(
            children: [
              Text('₹${package.cost.toInt()}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87)),
              SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => _buyPackage(package),
                child: Text('Buy Now', style: TextStyle(fontSize: 10)),
                style: ElevatedButton.styleFrom(minimumSize: Size(70, 32), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCollateralSection() {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.1), spreadRadius: 1, blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.folder, color: Colors.orange.shade700, size: 18),
              SizedBox(width: 8),
              Text('Collateral Library', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
              Spacer(),
              TextButton(onPressed: () => _showCollateralOptions(), child: Text('Manage', style: TextStyle(fontSize: 10))),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildCollateralItem('Images', '12', Icons.image, Colors.blue)),
              SizedBox(width: 8),
              Expanded(child: _buildCollateralItem('Videos', '5', Icons.video_library, Colors.red)),
              SizedBox(width: 8),
              Expanded(child: _buildCollateralItem('Documents', '8', Icons.description, Colors.green)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCollateralItem(String title, String count, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          SizedBox(height: 4),
          Text(count, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
          Text(title, style: TextStyle(fontSize: 10, color: Colors.grey[600])),
        ],
      ),
    );
  }

  IconData _getPackageIcon(PackageType type) {
    switch (type) {
      case PackageType.productPost:
        return Icons.shopping_cart;
      case PackageType.jobPost:
        return Icons.work;
      case PackageType.combo:
        return Icons.local_offer;
    }
  }

  Color _getPackageColor(PackageType type) {
    switch (type) {
      case PackageType.productPost:
        return Colors.blue;
      case PackageType.jobPost:
        return Colors.green;
      case PackageType.combo:
        return Colors.orange;
    }
  }

  String _getPackageTypeText(PackageType type) {
    switch (type) {
      case PackageType.productPost:
        return 'Product Post';
      case PackageType.jobPost:
        return 'Job Post';
      case PackageType.combo:
        return 'Combo Package';
    }
  }

  void _handleMenuAction(String action) {
    switch (action) {
      case 'edit':
        _editChannel();
        break;
      case 'analytics':
        _showAnalytics();
        break;
      case 'share':
        _shareChannel();
        break;
    }
  }

  void _editChannel() {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Edit channel feature coming soon!')));
  }

  void _showAnalytics() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Advanced Analytics', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Text('Detailed analytics view will be implemented here.'),
          ],
        ),
      ),
    );
  }

  void _shareChannel() {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Channel link copied to clipboard!')));
  }

  void _showCollateralOptions() {
    CollateralService.showCollateralOptions(context, widget.channel.title);
  }

  void _visitChannel() {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening ${widget.channel.channelLink}')));
  }

  void _buyPackage(Package package) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Purchase Package'),
        content: Text('Do you want to purchase ${package.name} for ₹${package.cost.toInt()}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Package purchased successfully!')));
            },
            child: Text('Confirm'),
          ),
        ],
      ),
    );
  }
}
