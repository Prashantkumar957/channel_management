import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models.dart';
import 'MarketplaceApp.dart';
import 'ProductSelectionScreen.dart';

class DistributionScreen extends StatefulWidget {
  final List<Product> selectedProducts;
  final DistributionViewType viewType;

  const DistributionScreen({
    Key? key,
    required this.selectedProducts,
    required this.viewType,
  }) : super(key: key);

  @override
  _DistributionScreenState createState() => _DistributionScreenState();
}

class _DistributionScreenState extends State<DistributionScreen>
    with TickerProviderStateMixin {
  Map<String, List<String>> channelProducts = {};
  late AnimationController _floatingButtonController;
  late AnimationController _slideController;
  bool showPaymentButton = false;

  @override
  void initState() {
    super.initState();
    _floatingButtonController = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController.forward();
  }

  @override
  void dispose() {
    _floatingButtonController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  double get totalAmount {
    double total = 0;
    channelProducts.forEach((channelId, productIds) {
      final channel = sampleChannels.firstWhere((c) => c.id == channelId);
      total += channel.pricePerPost * productIds.length;
    });
    return total;
  }

  void _addProductToChannel(String productId, String channelId) {
    setState(() {
      if (!channelProducts.containsKey(channelId)) {
        channelProducts[channelId] = [];
      }

      if (!channelProducts[channelId]!.contains(productId)) {
        channelProducts[channelId]!.add(productId);
        if (!showPaymentButton) {
          showPaymentButton = true;
          _floatingButtonController.forward();
        }
      }
    });
    HapticFeedback.mediumImpact();
  }

  @override
  Widget build(BuildContext context) {
    switch (widget.viewType) {
      case DistributionViewType.separateScreens:
        return _buildSeparateScreensView();
      case DistributionViewType.verticalLayout:
        return _buildVerticalLayoutView();
      case DistributionViewType.horizontalLayout:
        return _buildHorizontalLayoutView();
    }
  }

  Widget _buildSeparateScreensView() {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topRight,
            radius: 2.0,
            colors: [
              Color(0xFF1A1B3A),
              Color(0xFF0A0E27),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader('Select Channels', 'Choose channels for your products'),
              SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  itemCount: sampleChannels.length,
                  itemBuilder: (context, index) {
                    final channel = sampleChannels[index];
                    final hasProducts = channelProducts.containsKey(channel.id);
                    final productCount = hasProducts
                        ? channelProducts[channel.id]!.length
                        : 0;

                    return Container(
                      margin: EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: hasProducts
                              ? [channel.color.withOpacity(0.3), channel.color.withOpacity(0.1)]
                              : [Colors.white.withOpacity(0.1), Colors.white.withOpacity(0.05)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: hasProducts
                              ? channel.color.withOpacity(0.5)
                              : Colors.white.withOpacity(0.2),
                          width: hasProducts ? 2 : 1,
                        ),
                      ),
                      child: ListTile(
                        contentPadding: EdgeInsets.all(20),
                        leading: Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: channel.color.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(channel.icon, color: channel.color, size: 28),
                        ),
                        title: Text(
                          channel.name,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        subtitle: Text(
                          '${channel.members} members • ₹${channel.pricePerPost}/post',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        trailing: hasProducts
                            ? Container(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: channel.color,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '$productCount',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        )
                            : Icon(Icons.add, color: Colors.white54),
                        onTap: () {
                          if (widget.selectedProducts.isNotEmpty) {
                            _addProductToChannel(widget.selectedProducts[0].id, channel.id);
                            _showChannelDetails(channel, widget.selectedProducts[0].id);
                          }
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  Widget _buildVerticalLayoutView() {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topRight,
            radius: 2.0,
            colors: [
              Color(0xFF1A1B3A),
              Color(0xFF0A0E27),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader('Distribute Products', 'Drag products to channels'),
              _buildProductSlider(),
              _buildChannelsList(),
            ],
          ),
        ),
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  Widget _buildHorizontalLayoutView() {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topRight,
            radius: 2.0,
            colors: [
              Color(0xFF1A1B3A),
              Color(0xFF0A0E27),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader('Distribute Products', 'Products & channels side by side'),
              Expanded(
                child: Row(
                  children: [
                    // Products Section
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(16),
                            child: Text(
                              'Products',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListView.builder(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              itemCount: widget.selectedProducts.length,
                              itemBuilder: (context, index) {
                                final product = widget.selectedProducts[index];
                                return _buildHorizontalProductCard(product);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 1,
                      color: Colors.white.withOpacity(0.2),
                    ),
                    // Channels Section
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(16),
                            child: Text(
                              'Channels',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListView.builder(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              itemCount: sampleChannels.length,
                              itemBuilder: (context, index) {
                                final channel = sampleChannels[index];
                                return _buildHorizontalChannelCard(channel);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  Widget _buildHeader(String title, String subtitle) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: Offset(0, -1),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _slideController,
        curve: Curves.elasticOut,
      )),
      child: Container(
        padding: EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.1),
                    Colors.white.withOpacity(0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            if (channelProducts.isNotEmpty)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF11998e), Color(0xFF38ef7d)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${channelProducts.length} Active',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductSlider() {
    return Container(
      height: 120,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(
              children: [
                Icon(Icons.inventory, color: Colors.white70, size: 20),
                SizedBox(width: 8),
                Text(
                  'Selected Products',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 20),
              itemCount: widget.selectedProducts.length,
              itemBuilder: (context, index) {
                final product = widget.selectedProducts[index];
                return _buildDraggableProduct(product);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChannelsList() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(Icons.share, color: Colors.white70, size: 20),
                SizedBox(width: 8),
                Text(
                  'Available Channels',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 20),
              itemCount: sampleChannels.length,
              itemBuilder: (context, index) {
                final channel = sampleChannels[index];
                return _buildDragTargetChannel(channel);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDraggableProduct(Product product) {
    return Draggable<String>(
      data: product.id,
      feedback: Material(
        color: Colors.transparent,
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [product.primaryColor, product.secondaryColor],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: product.primaryColor.withOpacity(0.4),
                blurRadius: 12,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(product.image, style: TextStyle(fontSize: 28)),
              SizedBox(height: 2),
              Flexible(
                child: Text(
                  product.name.split(' ').first,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
      ),
      childWhenDragging: Container(
        width: 80,
        height: 80,
        margin: EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.white.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(product.image, style: TextStyle(fontSize: 24)),
            SizedBox(height: 2),
            Flexible(
              child: Text(
                product.name.split(' ').first,
                style: TextStyle(color: Colors.white54, fontSize: 8),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),
      ),
      child: Container(
        width: 80,
        height: 80,
        margin: EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white.withOpacity(0.15),
              Colors.white.withOpacity(0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(product.image, style: TextStyle(fontSize: 24)),
            SizedBox(height: 2),
            Flexible(
              child: Text(
                product.name.split(' ').first,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 8,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDragTargetChannel(Channel channel) {
    final hasProducts = channelProducts.containsKey(channel.id);
    final productCount = hasProducts ? channelProducts[channel.id]!.length : 0;

    return DragTarget<String>(
      onAccept: (productId) {
        _addProductToChannel(productId, channel.id);
        _showChannelDetails(channel, productId);
      },
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;

        return AnimatedContainer(
          duration: Duration(milliseconds: 300),
          margin: EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            gradient: hasProducts
                ? LinearGradient(colors: [channel.color.withOpacity(0.8), channel.color])
                : isHovering
                ? LinearGradient(colors: [Colors.white.withOpacity(0.2), Colors.white.withOpacity(0.1)])
                : LinearGradient(colors: [Colors.white.withOpacity(0.1), Colors.white.withOpacity(0.05)]),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isHovering ? Colors.white.withOpacity(0.5) : Colors.white.withOpacity(0.2),
              width: isHovering ? 3 : 1,
            ),
            boxShadow: hasProducts || isHovering
                ? [
              BoxShadow(
                color: (hasProducts ? channel.color : Colors.white).withOpacity(0.2),
                blurRadius: 15,
                spreadRadius: 2,
                offset: Offset(0, 8),
              ),
            ]
                : [],
          ),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: hasProducts
                        ? Colors.white.withOpacity(0.2)
                        : channel.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    channel.icon,
                    color: hasProducts ? Colors.white : channel.color,
                    size: 28,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              channel.name,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                          if (productCount > 0)
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '$productCount',
                                style: TextStyle(
                                  color: channel.color,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Text(
                        '${channel.members} members • ${channel.demographics}',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      Text(
                        '${channel.location} • ₹${channel.pricePerPost}/post',
                        style: TextStyle(color: Colors.white60, fontSize: 11),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
                if (isHovering)
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.add, color: Colors.white, size: 24),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHorizontalProductCard(Product product) {
    return GestureDetector(
      onTap: () {
        // Add the first available product to first channel for demo
        if (sampleChannels.isNotEmpty) {
          _addProductToChannel(product.id, sampleChannels[0].id);
          _showChannelDetails(sampleChannels[0], product.id);
        }
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white.withOpacity(0.1),
              Colors.white.withOpacity(0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Text(product.image, style: TextStyle(fontSize: 24)),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name.split(' ').take(2).join(' '),
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  Text(
                    '₹${product.basePrice}',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHorizontalChannelCard(Channel channel) {
    final hasProducts = channelProducts.containsKey(channel.id);
    final productCount = hasProducts ? channelProducts[channel.id]!.length : 0;

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: hasProducts
              ? [channel.color.withOpacity(0.3), channel.color.withOpacity(0.1)]
              : [Colors.white.withOpacity(0.1), Colors.white.withOpacity(0.05)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.all(12),
        leading: Icon(channel.icon, color: channel.color, size: 24),
        title: Text(
          channel.name,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        subtitle: Text(
          '₹${channel.pricePerPost}/post',
          style: TextStyle(color: Colors.white70, fontSize: 10),
        ),
        trailing: hasProducts
            ? Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: channel.color,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            '$productCount',
            style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
          ),
        )
            : null,
        onTap: () {
          if (widget.selectedProducts.isNotEmpty) {
            _addProductToChannel(widget.selectedProducts[0].id, channel.id);
            _showChannelDetails(channel, widget.selectedProducts[0].id);
          }
        },
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    if (!showPaymentButton) return const SizedBox.shrink();

    return ScaleTransition(
      scale: CurvedAnimation(
        parent: _floatingButtonController,
        curve: Curves.elasticOut,
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          ),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Color(0xFF667eea).withValues(alpha: 0.4), // Fixed deprecated method
              blurRadius: 20,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: FloatingActionButton.extended(
          onPressed: _showPaymentModal,
          backgroundColor: Colors.transparent,
          elevation: 0,
          icon: Icon(Icons.payment, color: Colors.white),
          label: Text(
            '₹${totalAmount.toStringAsFixed(0)}',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  void _showChannelDetails(Channel channel, String productId) {
    final product = widget.selectedProducts.firstWhere((p) => p.id == productId);

    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.8),
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1A1B3A), Color(0xFF2D1B69)],
            ),
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: channel.color.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(channel.icon, color: channel.color, size: 32),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            channel.name,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                          Text(
                            channel.type,
                            style: TextStyle(
                              color: channel.color,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24),
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [product.primaryColor, product.secondaryColor],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Text(product.image, style: TextStyle(fontSize: 32)),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                            Text(
                              'Added successfully! 🎉',
                              style: TextStyle(color: Colors.white70, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.check_circle, color: Colors.white, size: 28),
                    ],
                  ),
                ),
                SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      'Continue',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showPaymentModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => PaymentModal(
        channelProducts: channelProducts,
        totalAmount: totalAmount,
      ),
    );
  }
}
