import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'glowSafePallete.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final VoidCallback? onSearchTap;
  final VoidCallback? onFavoritesTap;
  final VoidCallback? onAdminTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.onSearchTap,
    this.onFavoritesTap,
    this.onAdminTap
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85,
      decoration: BoxDecoration(
        color: GlowSafeColors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
        boxShadow: [
          BoxShadow(
            color: GlowSafeColors.primary.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(Icons.home_filled, 'الرئيسية', 0),
          _buildNavItem(Icons.search, 'البحث', 1),
          _buildNavItem(Icons.favorite, 'المفضلة', 2),
          _buildNavItem(Icons.admin_panel_settings, 'ادمين', 3)
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();

        // Handle specific navigation actions
        switch (index) {
          case 0: // Home
            onTap(index);
            break;
          case 1: // Search
            if (onSearchTap != null) {
              onSearchTap!();
            } else {
              onTap(index);
            }
            break;
          case 2: // Favorites
            if (onFavoritesTap != null) {
              onFavoritesTap!();
            } else {
              onTap(index);
            }
          case 3:
            if(onAdminTap!=null){
              onAdminTap!();
            }
            else{
              onTap(index);
            }


            break;
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? GlowSafeColors.primary.withOpacity(0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? GlowSafeColors.primary
                  : GlowSafeColors.textLight,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? GlowSafeColors.primary
                    : GlowSafeColors.textLight,
                fontSize: 12,
                fontWeight: isSelected
                    ? FontWeight.w600
                    : FontWeight.w400,
                fontFamily: 'Tajawal', // Added Arabic font support
              ),
            ),
          ],
        ),
      ),
    );
  }
}