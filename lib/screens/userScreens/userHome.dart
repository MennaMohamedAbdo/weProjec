import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../widgets/customBottomNavBar.dart';
import '../../widgets/glowSafePallete.dart';
import '../adminScreens/adminProductsPage.dart';
import 'productsPage.dart';
import 'wishlist.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  int _currentIndex = 0;
  bool _isSearchVisible = false; // Track search bar visibility

  final List<Map<String, dynamic>> items = [
    {
      "category": "Moisturiser",
      "image": "assets/images/glowSafe/moist.jpg",
      "description": "رطب وغذي بشرتك",
      "icon": Icons.water_drop,
    },
    {
      "category": "Cleanser",
      "image": "assets/images/glowSafe/cleanser.jpg",
      "description": "تنظيف عميق للبشرة",
      "icon": Icons.soap,
    },
    {
      "category": "Serum",
      "image": "assets/images/glowSafe/serum.jpg",
      "description": "محاليل علاجية مركزة",
      "icon": Icons.science,
    },
    {
      "category": "Masks",
      "image": "assets/images/glowSafe/mask.jpg",
      "description": "علاجات عناية مكثفة",
      "icon": Icons.face,
    },
    {
      "category": "Toner",
      "image": "assets/images/glowSafe/toner.jpg",
      "description": "توازن وتحضير البشرة",
      "icon": Icons.water,
    },
    {
      "category": "Eye Cream",
      "image": "assets/images/glowSafe/eye.jpg",
      "description": "عناية للمناطق الحساسة",
      "icon": Icons.remove_red_eye,
    },
    {
      "category": "Lip Balm",
      "image": "assets/images/glowSafe/lip.jpg",
      "description": "شفاه ناعمة ونعمة",
      "icon": Icons.favorite,
    },
    {
      "category": "Whitening",
      "image": "assets/images/glowSafe/cre.jpg",
      "description": "توحيد لون البشرة",
      "icon": Icons.wb_sunny,
    },
    {
      "category": "Exfoliating Scrub",
      "image": "assets/images/glowSafe/scrub.jpg",
      "description": "إزالة خلايا الجلد الميتة",
      "icon": Icons.cleaning_services,
    },
    {
      "category": "Sunblock",
      "image": "assets/images/glowSafe/sun.jpg",
      "description": " ",
      "icon": Icons.wb_sunny_outlined,
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get filteredItems {
    if (_searchQuery.isEmpty) return items;
    return items.where((item) {
      return item['category']
          .toLowerCase()
          .contains(_searchQuery.toLowerCase()) ||
          item['description']
              .toLowerCase()
              .contains(_searchQuery.toLowerCase());
    }).toList();
  }

  void _onNavBarTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _onSearchTap() {
    // Toggle search bar visibility
    setState(() {
      _isSearchVisible = !_isSearchVisible;
      _currentIndex = 1;
      if (!_isSearchVisible) {
        _searchController.clear();
        _searchQuery = '';
      }
    });

    // Focus on search bar when showing it
    if (_isSearchVisible) {
      Future.delayed(const Duration(milliseconds: 100), () {
        FocusScope.of(context).requestFocus(FocusNode());
      });
    }
  }

  void _onFavoritesTap() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Wishlist()),
    );
  }
  // void _onAdminTap(){
  //   Navigator.push(context, MaterialPageRoute(builder: (context) => Adminproductspage(userId: null,, userEmail: '',),));
  // }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isTablet = screenSize.width > 600;

    return Scaffold(
      backgroundColor: GlowSafeColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Fixed Brand Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    GlowSafeColors.primary.withOpacity(0.15),
                    GlowSafeColors.background,
                  ],
                ),
              ),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: GlowSafeColors.primary.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Icon(
                            Icons.auto_awesome,
                            color: GlowSafeColors.primary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          "Glow Safe",
                          style: TextStyle(
                            color: GlowSafeColors.textDark,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Tajawal',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "اكتشفي روتين العناية بالبشرة المثالي",
                      style: TextStyle(
                        color: GlowSafeColors.textLight,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Tajawal',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Animated Search Bar
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: _isSearchVisible ? 80 : 0,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: _isSearchVisible ? 1.0 : 0.0,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: GlowSafeColors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: GlowSafeColors.primary.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                    style: const TextStyle(
                      color: GlowSafeColors.textDark,
                      fontSize: 16,
                      fontFamily: 'Tajawal',
                    ),
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(
                      hintText: "ابحثي عن منتجات العناية بالبشرة...",
                      prefixIcon: Container(
                        margin: const EdgeInsets.all(12),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: GlowSafeColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.search,
                          color: GlowSafeColors.primary,
                          size: 20,
                        ),
                      ),
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_searchQuery.isNotEmpty)
                            IconButton(
                              icon: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: GlowSafeColors.textLight.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.close,
                                  size: 18,
                                  color: GlowSafeColors.textLight,
                                ),
                              ),
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _searchQuery = '';
                                });
                              },
                            ),
                          IconButton(
                            icon: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.keyboard_arrow_up,
                                size: 18,
                                color: Colors.red,
                              ),
                            ),
                            onPressed: () {
                              setState(() {
                                _isSearchVisible = false;
                                _searchController.clear();
                                _searchQuery = '';
                                _currentIndex = 0;
                              });
                            },
                          ),
                        ],
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 18,
                      ),
                      hintStyle: const TextStyle(
                        color: GlowSafeColors.textLight,
                        fontSize: 15,
                        fontFamily: 'Tajawal',
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Scrollable Content
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                physics: const BouncingScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isTablet ? 3 : 2,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  childAspectRatio: isTablet ? 0.9 : 0.85,
                ),
                itemCount: filteredItems.length,
                itemBuilder: (context, index) {
                  final item = filteredItems[index];
                  return _buildCategoryCard(context, item, index);
                },
              ),
            ),
          ],
        ),
      ),

      // Use the custom bottom navigation bar
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onNavBarTap,
        onSearchTap: _onSearchTap,
        onFavoritesTap: _onFavoritesTap,
        // onAdminTap: _onAdminTap,

      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, Map<String, dynamic> item, int index) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.3),
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: _animationController,
          curve: Interval(
            (index * 0.1).clamp(0.0, 1.0),
            ((index * 0.1) + 0.3).clamp(0.0, 1.0),
            curve: Curves.easeOutCubic,
          ),
        )),
        child: GestureDetector(
          onTap: () => _navigateToProducts(context, item),
          child: Container(
            decoration: BoxDecoration(
              color: GlowSafeColors.white,
              borderRadius: BorderRadius.circular(25), // Rounded frame
              boxShadow: [
                BoxShadow(
                  color: GlowSafeColors.primary.withOpacity(0.1),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(25), // Matching rounded corners
                splashColor: GlowSafeColors.primary.withOpacity(0.1),
                highlightColor: GlowSafeColors.primary.withOpacity(0.05),
                onTap: () => _navigateToProducts(context, item),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Fully rounded image container with better styling
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle, // Perfectly rounded
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              GlowSafeColors.card,
                              GlowSafeColors.primary.withOpacity(0.3),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: GlowSafeColors.primary.withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipOval( // Ensures image is perfectly circular
                          child: Stack(
                            children: [
                              // Background image
                              Positioned.fill(
                                child: Image.asset(
                                  item["image"]!,
                                  fit: BoxFit.cover, // Better image fitting
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: LinearGradient(
                                          colors: [
                                            GlowSafeColors.card,
                                            GlowSafeColors.primary.withOpacity(0.3),
                                          ],
                                        ),
                                      ),
                                      child: Icon(
                                        item['icon'],
                                        size: 40,
                                        color: GlowSafeColors.primary,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              // Subtle overlay for consistency
                              Positioned.fill(
                                child: Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        GlowSafeColors.primary.withOpacity(0.1),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Category name with Arabic font support
                      Text(
                        item["category"]!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: GlowSafeColors.textDark,
                          fontFamily: 'Tajawal', // Arabic font support
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 6),

                      // Description with Arabic font support
                      Text(
                        item["description"]!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: GlowSafeColors.textLight,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Tajawal', // Arabic font support
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.rtl, // Right-to-left for Arabic
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _navigateToProducts(BuildContext context, Map<String, dynamic> item) {
    HapticFeedback.selectionClick();

    // Navigator.push(
    //   context,
    //   PageRouteBuilder(
    //     pageBuilder: (context, animation, secondaryAnimation) => ProductsPage(
    //       category: item["category"]!,
    //     ),
    //     transitionsBuilder: (context, animation, secondaryAnimation, child) {
    //       const begin = Offset(1.0, 0.0);
    //       const end = Offset.zero;
    //       const curve = Curves.easeInOutCubic;
    //
    //       var tween = Tween(begin: begin, end: end).chain(
    //         CurveTween(curve: curve),
    //       );
    //
    //       return SlideTransition(
    //         position: animation.drive(tween),
    //         child: child,
    //       );
    //     },
    //   ),
    //);
  }
}