import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'DistributionScreen.dart';
import 'package:channel_management/models.dart';


List<Product> sampleProducts = [
  Product(
    id: '1',
    name: 'Nike Air Max Pro',
    description: 'Premium running shoes with advanced cushioning technology',
    image: '👟',
    category: 'Footwear',
    collaterals: ['Product Images', 'Size Chart', 'Care Guide', 'Videos'],
    basePrice: 8999,
    primaryColor: Color(0xFF667eea),
    secondaryColor: Color(0xFF764ba2),
    sizes: ['7', '8', '9', '10', '11'],
    brand: 'Nike',
  ),
  Product(
    id: '2',
    name: 'Premium Cotton T-Shirt',
    description: 'Soft cotton blend t-shirt with modern fit and style',
    image: '👕',
    category: 'Apparel',
    collaterals: ['Color Variants', 'Size Guide', 'Fabric Details', 'Lookbook'],
    basePrice: 1999,
    primaryColor: Color(0xFF11998e),
    secondaryColor: Color(0xFF38ef7d),
    sizes: ['S', 'M', 'L', 'XL', 'XXL'],
    brand: 'CCBUL',
  ),
  Product(
    id: '3',
    name: 'Digital Marketing Masterclass',
    description: 'Complete course covering SEO, Social Media & PPC strategies',
    image: '📚',
    category: 'Services',
    collaterals: ['Course Outline', 'Video Previews', 'Certificates', 'Resources'],
    basePrice: 4999,
    primaryColor: Color(0xFFf093fb),
    secondaryColor: Color(0xFFf5576c),
    sizes: ['Basic', 'Premium', 'Enterprise'],
    brand: 'EduTech Pro',
  ),
  Product(
    id: '4',
    name: 'Business Consultation Package',
    description: 'Expert business guidance with personalized strategies',
    image: '💼',
    category: 'Services',
    collaterals: ['Service Details', 'Case Studies', 'Client Reviews', 'Portfolio'],
    basePrice: 12999,
    primaryColor: Color(0xFF4facfe),
    secondaryColor: Color(0xFF00f2fe),
    sizes: ['1 Hour', '3 Hours', '5 Hours'],
    brand: 'BizConsult',
  ),
  Product(
    id: '5',
    name: 'Adidas Running Sneakers',
    description: 'Lightweight running shoes with boost technology',
    image: '👟',
    category: 'Footwear',
    collaterals: ['Tech Specs', 'Color Options', 'Size Guide', 'Reviews'],
    basePrice: 7499,
    primaryColor: Color(0xFFa8edea),
    secondaryColor: Color(0xFFfed6e3),
    sizes: ['6', '7', '8', '9', '10', '11'],
    brand: 'Adidas',
  ),
  Product(
    id: '6',
    name: 'Designer Polo Shirt',
    description: 'Classic polo with premium fabric and contemporary cut',
    image: '👔',
    category: 'Apparel',
    collaterals: ['Style Guide', 'Color Chart', 'Fabric Care', 'Brand Story'],
    basePrice: 2999,
    primaryColor: Color(0xFFff9a9e),
    secondaryColor: Color(0xFFfecfef),
    sizes: ['S', 'M', 'L', 'XL'],
    brand: 'Elite Fashion',
  ),
];

List<Channel> sampleChannels = [
  Channel(
    id: '1',
    name: 'Delhi Moms Community',
    type: 'WhatsApp',
    members: 250,
    demography: 'Women 25-40, Kids Focus',
    geography: 'New Delhi',
    location: 'New Delhi',
    pricePerPost: 150,
    icon: Icons.chat,
    color: Color(0xFF25D366),
    category: 'Lifestyle',
    engagement: 85.5,
    // Required fields for Channel
    platform: 'WhatsApp',
    logoUrl: 'https://i.pravatar.cc/150?img=1',
    bannerUrl: 'https://picsum.photos/800/300',
    title: 'Delhi Moms Community',
    description: 'Community for mothers in Delhi',
    totalMembers: 250,
    channelLink: 'https://wa.me/group',
    isVerified: true,
    pricingType: PricingType.paid,
    demographics: MemberDemographics(women: 200, men: 30, kids: 15, others: 5),
  ),
  Channel(
    id: '2',
    name: 'Tech Professionals Network',
    type: 'LinkedIn',
    members: 1500,
    demography: 'IT Professionals 25-45',
    geography: 'Delhi NCR',
    location: 'Delhi NCR',
    pricePerPost: 300,
    icon: Icons.work,
    color: Color(0xFF0077B5),
    category: 'Professional',
    engagement: 78.2,
    // Required fields for Channel
    platform: 'LinkedIn',
    logoUrl: 'https://i.pravatar.cc/150?img=2',
    bannerUrl: 'https://picsum.photos/800/300',
    title: 'Tech Professionals Network',
    description: 'Network for tech professionals',
    totalMembers: 1500,
    channelLink: 'https://linkedin.com/groups',
    isVerified: true,
    pricingType: PricingType.paid,
    demographics: MemberDemographics(women: 600, men: 800, kids: 50, others: 50),
  ),
  Channel(
    id: '3',
    name: 'Fitness Enthusiasts Hub',
    type: 'Facebook',
    members: 850,
    demography: 'Health Conscious 20-50',
    geography: 'North India',
    location: 'North India',
    pricePerPost: 200,
    icon: Icons.facebook,
    color: Color(0xFF1877F2),
    category: 'Health & Fitness',
    engagement: 92.1,
    // Required fields for Channel
    platform: 'Facebook',
    logoUrl: 'https://i.pravatar.cc/150?img=3',
    bannerUrl: 'https://picsum.photos/800/300',
    title: 'Fitness Enthusiasts Hub',
    description: 'Community for fitness enthusiasts',
    totalMembers: 850,
    channelLink: 'https://facebook.com/groups',
    isVerified: true,
    pricingType: PricingType.paid,
    demographics: MemberDemographics(women: 400, men: 400, kids: 30, others: 20),
  ),
  Channel(
    id: '4',
    name: 'Style & Fashion Influencers',
    type: 'Instagram',
    members: 5000,
    demography: 'Gen Z & Millennials 18-35',
    geography: 'Pan India',
    location: 'Pan India',
    pricePerPost: 500,
    icon: Icons.camera_alt,
    color: Color(0xFFE4405F),
    category: 'Fashion',
    engagement: 88.7,
    // Required fields for Channel
    platform: 'Instagram',
    logoUrl: 'https://i.pravatar.cc/150?img=4',
    bannerUrl: 'https://picsum.photos/800/300',
    title: 'Style & Fashion Influencers',
    description: 'Fashion and style influencers',
    totalMembers: 5000,
    channelLink: 'https://instagram.com/fashionhub',
    isVerified: true,
    pricingType: PricingType.paid,
    demographics: MemberDemographics(women: 3000, men: 1800, kids: 150, others: 50),
  ),
  Channel(
    id: '5',
    name: 'Business Growth Circle',
    type: 'Telegram',
    members: 1200,
    demography: 'Entrepreneurs & SMEs',
    geography: 'Mumbai',
    location: 'Mumbai',
    pricePerPost: 250,
    icon: Icons.telegram,
    color: Color(0xFF0088cc),
    category: 'Business',
    engagement: 76.8,
    // Required fields for Channel
    platform: 'Telegram',
    logoUrl: 'https://i.pravatar.cc/150?img=5',
    bannerUrl: 'https://picsum.photos/800/300',
    title: 'Business Growth Circle',
    description: 'Business growth community',
    totalMembers: 1200,
    channelLink: 'https://t.me/businessgrowth',
    isVerified: true,
    pricingType: PricingType.paid,
    demographics: MemberDemographics(women: 480, men: 600, kids: 60, others: 60),
  ),
];

class ProductSelectionScreen extends StatefulWidget {
  final DistributionViewType? viewType;
  const ProductSelectionScreen({Key? key, this.viewType}) : super(key: key);

  @override
  _ProductSelectionScreenState createState() => _ProductSelectionScreenState();
}

class _ProductSelectionScreenState extends State<ProductSelectionScreen>
    with TickerProviderStateMixin {
  List<Product> selectedProducts = [];
  List<Product> filteredProducts = sampleProducts;
  String selectedCategory = 'All';
  String searchQuery = '';
  late AnimationController _animationController;
  late AnimationController _headerController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
    _headerController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );
    _headerController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _headerController.dispose();
    super.dispose();
  }

  void _filterProducts() {
    setState(() {
      filteredProducts = sampleProducts.where((product) {
        final matchesCategory = selectedCategory == 'All' || product.category == selectedCategory;
        final matchesSearch = product.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
            product.description.toLowerCase().contains(searchQuery.toLowerCase());
        return matchesCategory && matchesSearch;
      }).toList();
    });
  }

  void _showFilterModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _buildFilterModal(),
    );
  }

  Widget _buildFilterModal() {
    return Container(
      height: MediaQuery.of(context).size.height * 0.5,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1A1B3A),
            Color(0xFF2D1B69),
          ],
        ),
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 16),
            width: 50,
            height: 5,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF667eea), Color(0xFF764ba2)],
              ),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Filter Products',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Categories',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: ['All', 'Footwear', 'Apparel', 'Services'].map((category) {
                      final isSelected = selectedCategory == category;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedCategory = category;
                          });
                          _filterProducts();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            gradient: isSelected
                                ? LinearGradient(
                              colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                            )
                                : null,
                            color: isSelected ? null : Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected ? Colors.transparent : Colors.white.withValues(alpha: 0.2),
                            ),
                          ),
                          child: Text(
                            category,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topLeft,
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
              // Header
              SlideTransition(
                position: Tween<Offset>(
                  begin: Offset(0, -1),
                  end: Offset.zero,
                ).animate(CurvedAnimation(
                  parent: _headerController,
                  curve: Curves.elasticOut,
                )),
                child: Container(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          if (widget.viewType != null)
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.white.withValues(alpha: 0.1),
                                    Colors.white.withValues(alpha: 0.05),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: IconButton(
                                icon: Icon(Icons.arrow_back, color: Colors.white),
                                onPressed: () => Navigator.pop(context),
                              ),
                            ),
                          if (widget.viewType != null) SizedBox(width: 16),
                          Container(
                            padding: EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                              ),
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0xFF667eea).withValues(alpha: 0.3),
                                  blurRadius: 12,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.shopping_bag,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Select Products',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Choose products to distribute',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: _showFilterModal,
                            child: Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(Icons.filter_list, color: Colors.white, size: 20),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      // Search Bar
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.white.withValues(alpha: 0.1),
                              Colors.white.withValues(alpha: 0.05),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextField(
                          onChanged: (value) {
                            searchQuery = value;
                            _filterProducts();
                          },
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: 'Search products...',
                            hintStyle: TextStyle(color: Colors.white54),
                            prefixIcon: Icon(Icons.search, color: Colors.white54),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      // Selected Count
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.white.withValues(alpha: 0.1),
                              Colors.white.withValues(alpha: 0.05),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: selectedProducts.isNotEmpty
                                  ? Color(0xFF38ef7d)
                                  : Colors.white54,
                              size: 18,
                            ),
                            SizedBox(width: 8),
                            Text(
                              '${selectedProducts.length} Selected',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Products Grid
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.builder(
                    physics: BouncingScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
                      childAspectRatio: MediaQuery.of(context).size.width > 600 ? 0.8 : 0.75,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                    ),
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      final isSelected = selectedProducts.contains(product);

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              selectedProducts.remove(product);
                            } else {
                              selectedProducts.add(product);
                            }
                          });
                          HapticFeedback.lightImpact();
                        },
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          decoration: BoxDecoration(
                            gradient: isSelected
                                ? LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                product.primaryColor,
                                product.secondaryColor,
                              ],
                            )
                                : LinearGradient(
                              colors: [
                                Colors.white.withValues(alpha: 0.1),
                                Colors.white.withValues(alpha: 0.05),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: isSelected
                                  ? Colors.white.withValues(alpha: 0.3)
                                  : Colors.white.withValues(alpha: 0.1),
                              width: 2,
                            ),
                            boxShadow: isSelected
                                ? [
                              BoxShadow(
                                color: product.primaryColor.withValues(alpha: 0.3),
                                blurRadius: 16,
                                spreadRadius: 1,
                                offset: Offset(0, 8),
                              ),
                            ]
                                : [],
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(18),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Top Row - Icon and Checkbox
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? Colors.white.withValues(alpha: 0.2)
                                            : Colors.white.withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Text(
                                        product.image,
                                        style: TextStyle(fontSize: 26),
                                      ),
                                    ),
                                    AnimatedContainer(
                                      duration: Duration(milliseconds: 200),
                                      padding: EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? Colors.white
                                            : Colors.transparent,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: isSelected
                                              ? Colors.white
                                              : Colors.white54,
                                          width: 2,
                                        ),
                                      ),
                                      child: Icon(
                                        isSelected ? Icons.check : Icons.add,
                                        color: isSelected
                                            ? product.primaryColor
                                            : Colors.white54,
                                        size: 14,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 16),
                                // Product Name
                                Text(
                                  product.name,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 4),
                                Text(
                                  product.brand,
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                                SizedBox(height: 8),
                                // Product Description
                                Expanded(
                                  child: Text(
                                    product.description,
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 11,
                                      height: 1.3,
                                    ),
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(height: 12),
                                // Price and Category
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '₹${product.basePrice}',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        product.category,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 9,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              // Bottom spacing to prevent overlap with button
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
      // Enhanced Continue Button - Fixed positioning
      bottomNavigationBar: selectedProducts.isNotEmpty
          ? Container(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0A0E27).withValues(alpha: 0.0),
              Color(0xFF0A0E27).withValues(alpha: 0.8),
              Color(0xFF0A0E27),
            ],
          ),
        ),
        child: SafeArea(
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF667eea), Color(0xFF764ba2)],
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF667eea).withValues(alpha: 0.3),
                  blurRadius: 16,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: () {
                final viewType = widget.viewType ?? DistributionViewType.verticalLayout;
                Widget nextScreen = DistributionScreen(
                  selectedProducts: selectedProducts,
                  viewType: viewType, // Pass the viewType here
                );
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) => nextScreen,
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: Offset(1.0, 0.0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      );
                    },
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                  SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'Continue to Distribution (${selectedProducts.length})',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      )
          : null,
    );
  }
}
