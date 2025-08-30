import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'ProductSelectionScreen.dart';
import 'package:channel_management/models.dart';
class ViewSelectionScreen extends StatefulWidget {
  @override
  _ViewSelectionScreenState createState() => _ViewSelectionScreenState();
}

class _ViewSelectionScreenState extends State<ViewSelectionScreen>
    with TickerProviderStateMixin {
  DistributionViewType? selectedViewType;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topCenter,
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
                  parent: _animationController,
                  curve: Curves.elasticOut,
                )),
                child: Container(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0xFF667eea).withValues(alpha: 0.3),
                              blurRadius: 15,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.view_module,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        'Choose Your View',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Select how you want to distribute products',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              // View Options
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _buildViewOption(
                        viewType: DistributionViewType.separateScreens,
                        title: 'Separate Screens',
                        description: 'Step-by-step workflow with dedicated screens',
                        icon: Icons.view_stream,
                        primaryColor: Color(0xFF667eea),
                        secondaryColor: Color(0xFF764ba2),
                        features: [
                          'Sequential process',
                          'Product filters',
                          'Clean navigation'
                        ],
                      ),
                      SizedBox(height: 16),
                      _buildViewOption(
                        viewType: DistributionViewType.verticalLayout,
                        title: 'Vertical Layout',
                        description: 'Products at top, channels below with drag & drop',
                        icon: Icons.view_agenda,
                        primaryColor: Color(0xFF11998e),
                        secondaryColor: Color(0xFF38ef7d),
                        features: [
                          'Drag & drop products',
                          'Vertical scrolling',
                          'Real-time updates'
                        ],
                      ),
                      SizedBox(height: 16),
                      _buildViewOption(
                        viewType: DistributionViewType.horizontalLayout,
                        title: 'Horizontal Layout',
                        description: 'Side-by-side products and channels view',
                        icon: Icons.view_carousel,
                        primaryColor: Color(0xFFf093fb),
                        secondaryColor: Color(0xFFf5576c),
                        features: [
                          'Split screen view',
                          'Horizontal scrolling',
                          'Compact interface'
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              // Continue Button
              if (selectedViewType != null)
                Container(
                  padding: EdgeInsets.all(20),
                  child: SafeArea(
                    child: Container(
                      width: double.infinity,
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: _getGradientColors(selectedViewType!),
                        ),
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: _getGradientColors(selectedViewType!)[0].withValues(alpha: 0.3),
                            blurRadius: 16,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              pageBuilder: (context, animation, secondaryAnimation) =>
                                  ProductSelectionScreen(viewType: selectedViewType!),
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
                            Text(
                              'Continue with Selected View',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  List<Color> _getGradientColors(DistributionViewType viewType) {
    switch (viewType) {
      case DistributionViewType.separateScreens:
        return [Color(0xFF667eea), Color(0xFF764ba2)];
      case DistributionViewType.verticalLayout:
        return [Color(0xFF11998e), Color(0xFF38ef7d)];
      case DistributionViewType.horizontalLayout:
        return [Color(0xFFf093fb), Color(0xFFf5576c)];
    }
  }

  Widget _buildViewOption({
    required DistributionViewType viewType,
    required String title,
    required String description,
    required IconData icon,
    required Color primaryColor,
    required Color secondaryColor,
    required List<String> features,
  }) {
    final isSelected = selectedViewType == viewType;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedViewType = viewType;
        });
        HapticFeedback.lightImpact();
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
            colors: [
              primaryColor.withValues(alpha: 0.3),
              secondaryColor.withValues(alpha: 0.3),
            ],
          )
              : LinearGradient(
            colors: [
              Colors.white.withValues(alpha: 0.1),
              Colors.white.withValues(alpha: 0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? primaryColor.withValues(alpha: 0.5)
                : Colors.white.withValues(alpha: 0.1),
            width: 2,
          ),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: primaryColor.withValues(alpha: 0.2),
              blurRadius: 15,
              offset: Offset(0, 8),
            ),
          ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? LinearGradient(
                      colors: [primaryColor, secondaryColor],
                    )
                        : LinearGradient(
                      colors: [
                        Colors.white.withValues(alpha: 0.2),
                        Colors.white.withValues(alpha: 0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 24,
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
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        description,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? Colors.white : Colors.white54,
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    isSelected ? Icons.check : null,
                    color: primaryColor,
                    size: 16,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            // Visual Preview
            _buildLayoutPreview(viewType, isSelected, primaryColor, secondaryColor),
            SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: features.map((feature) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? primaryColor.withValues(alpha: 0.2)
                        : Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    feature,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLayoutPreview(DistributionViewType viewType, bool isSelected, Color primaryColor, Color secondaryColor) {
    final baseColor = isSelected ? primaryColor : Colors.white;
    switch (viewType) {
      case DistributionViewType.separateScreens:
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildMiniScreen(baseColor, 0.3),
            SizedBox(width: 8),
            Icon(Icons.arrow_forward, color: Colors.white54, size: 16),
            SizedBox(width: 8),
            _buildMiniScreen(baseColor, 0.6),
            SizedBox(width: 8),
            Icon(Icons.arrow_forward, color: Colors.white54, size: 16),
            SizedBox(width: 8),
            _buildMiniScreen(baseColor, 0.9),
          ],
        );
      case DistributionViewType.verticalLayout:
        return Column(
          children: [
            Container(
              height: 20,
              width: 120,
              decoration: BoxDecoration(
                color: baseColor.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SizedBox(height: 8),
            Container(
              height: 40,
              width: 120,
              decoration: BoxDecoration(
                color: baseColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        );
      case DistributionViewType.horizontalLayout:
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 50,
              width: 40,
              decoration: BoxDecoration(
                color: baseColor.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SizedBox(width: 12),
            Container(
              height: 50,
              width: 60,
              decoration: BoxDecoration(
                color: baseColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        );
    }
  }

  Widget _buildMiniScreen(Color baseColor, double opacity) {
    return Container(
      height: 35,
      width: 25,
      decoration: BoxDecoration(
        color: baseColor.withValues(alpha: opacity),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
    );
  }
}
