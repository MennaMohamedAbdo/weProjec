// // import 'package:flutter/material.dart';
// // import '../../models/product.dart';
// // import 'comment.dart';
// // import 'answers.dart';
// //
// // class ProductDetails extends StatelessWidget {
// //   final Product product;
// //
// //   const ProductDetails({super.key, required this.product});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFFFDEEEB),
// //       appBar: AppBar(
// //         backgroundColor: const Color(0xFFFDEEEB),
// //         elevation: 0,
// //         title: Text(
// //           product.name,
// //           style: const TextStyle(
// //             color: Color(0xFF6D4C41),
// //             fontWeight: FontWeight.bold,
// //             fontFamily: "arabicFont",
// //             fontSize: 22,
// //           ),
// //         ),
// //         iconTheme: const IconThemeData(color: Color(0xFF6D4C41)),
// //       ),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.center,
// //           children: [
// //             Container(
// //               width: double.infinity,
// //               height: 220,
// //               decoration: BoxDecoration(
// //                 color: Colors.grey[300],
// //                 borderRadius: BorderRadius.circular(20),
// //                 boxShadow: [
// //                   BoxShadow(
// //                     color: Colors.brown.withOpacity(0.2),
// //                     blurRadius: 10,
// //                     offset: const Offset(0, 5),
// //                   ),
// //                 ],
// //               ),
// //               child: const Icon(
// //                 Icons.image,
// //                 size: 100,
// //                 color: Colors.grey,
// //               ),
// //             ),
// //
// //             const SizedBox(height: 20),
// //
// //             Text(
// //               product.name,
// //               style: const TextStyle(
// //                 fontSize: 24,
// //                 fontWeight: FontWeight.bold,
// //                 color: Color(0xFF6D4C41),
// //                 fontFamily: "arabicFont",
// //               ),
// //               textAlign: TextAlign.center,
// //             ),
// //
// //             const SizedBox(height: 30),
// //
// //             Wrap(
// //               spacing: 16,
// //               runSpacing: 16,
// //               alignment: WrapAlignment.center,
// //               children: [
// //                 buildDetailButton(
// //                   context,
// //                   label: "المكونات",
// //                   icon: Icons.list_alt,
// //                   answer: product.ingredients,
// //                 ),
// //                 buildDetailButton(
// //                   context,
// //                   label: "لماذا يستخدم",
// //                   icon: Icons.info_outline,
// //                   answer: product.WhyToUse,
// //                 ),
// //                 buildDetailButton(
// //                   context,
// //                   label: "كيف يستخدم",
// //                   icon: Icons.auto_fix_high,
// //                   answer: product.HowToUse,
// //                 ),
// //                 buildDetailButton(
// //                   context,
// //                   label: "التحذيرات",
// //                   icon: Icons.warning_amber_outlined,
// //                   answer: product.Warnings,
// //                 ),
// //               ],
// //             ),
// //
// //             const SizedBox(height: 30),
// //
// //             ElevatedButton.icon(
// //               style: ElevatedButton.styleFrom(
// //                 backgroundColor: const Color(0xFFD29CA3),
// //                 padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
// //                 shape: RoundedRectangleBorder(
// //                   borderRadius: BorderRadius.circular(14),
// //                 ),
// //                 elevation: 5,
// //               ),
// //               onPressed: () {
// //                 Navigator.push(
// //                   context,
// //                   MaterialPageRoute(
// //                     builder: (context) => Scaffold(
// //                       appBar: AppBar(
// //                         backgroundColor: const Color(0xFFFDEEEB),
// //                         elevation: 0,
// //                         title: const Text(
// //                           "التعليقات",
// //                           style: TextStyle(
// //                             color: Color(0xFF6D4C41),
// //                             fontWeight: FontWeight.bold,
// //                             fontFamily: "arabicFont",
// //                           ),
// //                         ),
// //                         iconTheme: const IconThemeData(color: Color(0xFF6D4C41)),
// //                       ),
// //                       body: Padding(
// //                         padding: const EdgeInsets.all(16.0),
// //                         child: Comment(Text: "",productId: product.id),
// //                       ),
// //                     ),
// //                   ),
// //                 );
// //               },
// //               icon: const Icon(Icons.comment, color: Color(0xFF3E2723)),
// //               label: const Text(
// //                 "عرض التعليقات",
// //                 style: TextStyle(
// //                   fontFamily: "arabicFont",
// //                   color: Color(0xFF3E2723),
// //                   fontWeight: FontWeight.bold,
// //                   fontSize: 16,
// //                 ),
// //               ),
// //             ),
// //
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget buildDetailButton(BuildContext context,
// //       {required String label, required IconData icon, required String answer}) {
// //     return ElevatedButton.icon(
// //       style: ElevatedButton.styleFrom(
// //         backgroundColor: const Color(0xFFD29CA3),
// //         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
// //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// //         elevation: 4,
// //       ),
// //       onPressed: () {
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(
// //             builder: (context) => Answers(
// //               question: label,
// //               answer: answer,
// //             ),
// //           ),
// //         );
// //       },
// //       icon: Icon(icon, color: const Color(0xFF3E2723)),
// //       label: Text(
// //         label,
// //         style: const TextStyle(
// //           fontFamily: "arabicFont",
// //           color: Color(0xFF3E2723),
// //           fontWeight: FontWeight.w500,
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
//
//
// import 'package:flutter/material.dart';
// import 'dart:math' as math;
//
// import '../../localDatabase/GlowSafeAdminDB.dart';
// import '../login.dart';
//
// class AdminProductDetailsPage extends StatefulWidget {
//   final Map product;
//
//   const AdminProductDetailsPage({super.key, required this.product});
//
//   @override
//   State<AdminProductDetailsPage> createState() => _AdminProductDetailsPageState();
// }
//
// class _AdminProductDetailsPageState extends State<AdminProductDetailsPage>
//     with TickerProviderStateMixin {
//
//   // Animation Controllers
//   late AnimationController _logoController;
//   late AnimationController _slideController;
//   late AnimationController _fadeController;
//   late AnimationController _bounceController;
//   late AnimationController _glowController;
//   late AnimationController _pulseController;
//   late AnimationController _cardController;
//
//   // Animations
//   late Animation<double> _logoScaleAnimation;
//   late Animation<double> _logoRotationAnimation;
//   late Animation<Offset> _slideAnimation;
//   late Animation<double> _fadeAnimation;
//   late Animation<double> _bounceAnimation;
//   late Animation<double> _glowAnimation;
//   late Animation<double> _pulseAnimation;
//   late Animation<double> _cardFadeAnimation;
//   late Animation<Offset> _cardSlideAnimation;
//
//   @override
//   void initState() {
//     super.initState();
//     _initializeAnimations();
//     _startAnimations();
//   }
//
//   void _initializeAnimations() {
//     // Logo Animation
//     _logoController = AnimationController(
//       duration: Duration(milliseconds: 1500),
//       vsync: this,
//     );
//
//     _logoScaleAnimation = Tween<double>(
//       begin: 0.0,
//       end: 1.0,
//     ).animate(CurvedAnimation(
//       parent: _logoController,
//       curve: Curves.elasticOut,
//     ));
//
//     _logoRotationAnimation = Tween<double>(
//       begin: 0.0,
//       end: 2 * math.pi,
//     ).animate(CurvedAnimation(
//       parent: _logoController,
//       curve: Interval(0.0, 0.7, curve: Curves.easeInOut),
//     ));
//
//     // Glow Animation for continuous effect
//     _glowController = AnimationController(
//       duration: Duration(milliseconds: 2000),
//       vsync: this,
//     );
//
//     _glowAnimation = Tween<double>(
//       begin: 0.3,
//       end: 1.0,
//     ).animate(CurvedAnimation(
//       parent: _glowController,
//       curve: Curves.easeInOut,
//     ));
//
//     // Pulse Animation for continuous effect
//     _pulseController = AnimationController(
//       duration: Duration(milliseconds: 1200),
//       vsync: this,
//     );
//
//     _pulseAnimation = Tween<double>(
//       begin: 1.0,
//       end: 1.03,
//     ).animate(CurvedAnimation(
//       parent: _pulseController,
//       curve: Curves.easeInOut,
//     ));
//
//     // Slide Animation
//     _slideController = AnimationController(
//       duration: Duration(milliseconds: 800),
//       vsync: this,
//     );
//
//     _slideAnimation = Tween<Offset>(
//       begin: Offset(0, 1.0),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: _slideController,
//       curve: Curves.easeOutBack,
//     ));
//
//     // Fade Animation
//     _fadeController = AnimationController(
//       duration: Duration(milliseconds: 600),
//       vsync: this,
//     );
//
//     _fadeAnimation = Tween<double>(
//       begin: 0.0,
//       end: 1.0,
//     ).animate(_fadeController);
//
//     // Bounce Animation
//     _bounceController = AnimationController(
//       duration: Duration(milliseconds: 600),
//       vsync: this,
//     );
//
//     _bounceAnimation = Tween<double>(
//       begin: 0.7,
//       end: 1.0,
//     ).animate(CurvedAnimation(
//       parent: _bounceController,
//       curve: Curves.elasticOut,
//     ));
//
//     // Card Animation
//     _cardController = AnimationController(
//       duration: Duration(milliseconds: 1000),
//       vsync: this,
//     );
//
//     _cardFadeAnimation = Tween<double>(
//       begin: 0.0,
//       end: 1.0,
//     ).animate(_cardController);
//
//     _cardSlideAnimation = Tween<Offset>(
//       begin: Offset(0, 0.5),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: _cardController,
//       curve: Curves.easeOutBack,
//     ));
//   }
//
//   void _startAnimations() async {
//     // Start continuous animations
//     _glowController.repeat(reverse: true);
//     _pulseController.repeat(reverse: true);
//
//     // Sequential animations
//     await Future.delayed(Duration(milliseconds: 100));
//     _logoController.forward();
//
//     await Future.delayed(Duration(milliseconds: 200));
//     _fadeController.forward();
//
//     await Future.delayed(Duration(milliseconds: 150));
//     _slideController.forward();
//
//     await Future.delayed(Duration(milliseconds: 100));
//     _bounceController.forward();
//
//     await Future.delayed(Duration(milliseconds: 200));
//     _cardController.forward();
//   }
//
//   @override
//   void dispose() {
//     _logoController.dispose();
//     _slideController.dispose();
//     _fadeController.dispose();
//     _bounceController.dispose();
//     _glowController.dispose();
//     _pulseController.dispose();
//     _cardController.dispose();
//     super.dispose();
//   }
//
//   Widget _buildGlowingLogo() {
//     return AnimatedBuilder(
//       animation: Listenable.merge([_logoController, _glowController, _pulseController]),
//       builder: (context, child) {
//         return Transform.scale(
//           scale: _logoScaleAnimation.value * _pulseAnimation.value,
//           child: Transform.rotate(
//             angle: _logoRotationAnimation.value,
//             child: Container(
//               width: 80,
//               height: 80,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: RadialGradient(
//                   colors: [
//                     AppColors.primary.withOpacity(0.4 * _glowAnimation.value),
//                     AppColors.secondary.withOpacity(0.3 * _glowAnimation.value),
//                     AppColors.primary.withOpacity(0.2 * _glowAnimation.value),
//                     Colors.transparent,
//                   ],
//                   stops: [0.0, 0.3, 0.7, 1.0],
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppColors.primary.withOpacity(0.3 * _glowAnimation.value),
//                     blurRadius: 20,
//                     spreadRadius: 5,
//                   ),
//                   BoxShadow(
//                     color: AppColors.secondary.withOpacity(0.2 * _glowAnimation.value),
//                     blurRadius: 30,
//                     spreadRadius: 8,
//                   ),
//                 ],
//               ),
//               child: Container(
//                 margin: EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Colors.white,
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 6,
//                       offset: Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 child: ClipOval(
//                   child: Image.asset(
//                     "assests/images/img.png",
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildAnimatedCard({
//     required String title,
//     required String? content,
//     required int index,
//     bool isClickable = false,
//     VoidCallback? onTap,
//   }) {
//     return FadeTransition(
//       opacity: _cardFadeAnimation,
//       child: SlideTransition(
//         position: _cardSlideAnimation,
//         child: Container(
//           margin: EdgeInsets.only(bottom: 20),
//           child: GestureDetector(
//             onTap: onTap,
//             child: AnimatedContainer(
//               duration: Duration(milliseconds: 200),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [
//                     AppColors.card.withOpacity(0.95),
//                     AppColors.white.withOpacity(0.9),
//                   ],
//                 ),
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppColors.primary.withOpacity(0.1),
//                     blurRadius: 15,
//                     offset: Offset(0, 8),
//                     spreadRadius: 2,
//                   ),
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: 8,
//                     offset: Offset(0, 2),
//                   ),
//                 ],
//                 border: isClickable ? Border.all(
//                   color: AppColors.primary.withOpacity(0.2),
//                   width: 1.5,
//                 ) : null,
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Container(
//                           padding: EdgeInsets.all(8),
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               colors: [
//                                 AppColors.primary.withOpacity(0.1),
//                                 AppColors.secondary.withOpacity(0.1),
//                               ],
//                             ),
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Icon(
//                             _getIconForTitle(title),
//                             color: AppColors.primary,
//                             size: 20,
//                           ),
//                         ),
//                         SizedBox(width: 12),
//                         Expanded(
//                           child: Text(
//                             title,
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               color: AppColors.secondary,
//                               fontFamily: 'Tajawal',
//                               fontSize: 18,
//                             ),
//                           ),
//                         ),
//                         if (isClickable)
//                           Icon(
//                             Icons.touch_app,
//                             color: AppColors.primary,
//                             size: 20,
//                           ),
//                       ],
//                     ),
//                     SizedBox(height: 15),
//                     Text(
//                       content ?? "لا توجد معلومات متاحة",
//                       style: TextStyle(
//                         color: AppColors.textDark,
//                         fontFamily: 'Tajawal',
//                         fontSize: 15,
//                         height: 1.5,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   IconData _getIconForTitle(String title) {
//     switch (title) {
//       case "لماذا يستخدم:":
//         return Icons.help_outline;
//       case "كيف يستخدم:":
//         return Icons.settings_outlined;
//       case "المكونات:":
//         return Icons.science_outlined;
//       case "التحذيرات:":
//         return Icons.warning_amber_outlined;
//       case "نوع المنتج:":
//         return Icons.category_outlined;
//       default:
//         return Icons.info_outline;
//     }
//   }
//
//   void _showLogoutDialog() {
//     showDialog(
//       context: context,
//       barrierColor: Colors.black.withOpacity(0.7),
//       builder: (context) {
//         return ScaleTransition(
//           scale: CurvedAnimation(
//             parent: AnimationController(
//               duration: Duration(milliseconds: 300),
//               vsync: this,
//             )..forward(),
//             curve: Curves.elasticOut,
//           ),
//           child: AlertDialog(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(25),
//             ),
//             backgroundColor: AppColors.card,
//             elevation: 25,
//             title: Row(
//               children: [
//                 Container(
//                   padding: EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: AppColors.secondary.withOpacity(0.1),
//                     shape: BoxShape.circle,
//                   ),
//                   child: Icon(
//                     Icons.logout,
//                     color: AppColors.secondary,
//                     size: 24,
//                   ),
//                 ),
//                 SizedBox(width: 15),
//                 Text(
//                   'تسجيل الخروج',
//                   style: TextStyle(
//                     color: AppColors.secondary,
//                     fontFamily: 'Tajawal',
//                     fontWeight: FontWeight.bold,
//                     fontSize: 20,
//                   ),
//                 ),
//               ],
//             ),
//             content: Container(
//               padding: EdgeInsets.symmetric(vertical: 10),
//               child: Text(
//                 "هل أنت متأكد من رغبتك في تسجيل الخروج؟",
//                 style: TextStyle(
//                   color: AppColors.textDark,
//                   fontFamily: 'Tajawal',
//                   fontSize: 16,
//                   height: 1.4,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//             actions: [
//               Row(
//                 children: [
//                   Expanded(
//                     child: Container(
//                       height: 50,
//                       child: TextButton(
//                         onPressed: () => Navigator.pop(context),
//                         style: TextButton.styleFrom(
//                           backgroundColor: AppColors.greyLight.withOpacity(0.2),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                         ),
//                         child: Text(
//                           "إلغاء",
//                           style: TextStyle(
//                             color: AppColors.textDark,
//                             fontFamily: 'Tajawal',
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 10),
//                   Expanded(
//                     child: Container(
//                       height: 50,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           Navigator.of(context).pushAndRemoveUntil(
//                             MaterialPageRoute(builder: (context) => LoginPage()),
//                                 (route) => false,
//                           );
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.primary,
//                           elevation: 5,
//                           shadowColor: AppColors.primary.withOpacity(0.3),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                         ),
//                         child: Text(
//                           "خروج",
//                           style: TextStyle(
//                             color: AppColors.white,
//                             fontFamily: 'Tajawal',
//                             fontSize: 14,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               AppColors.background,
//               AppColors.card.withOpacity(0.3),
//               AppColors.background,
//             ],
//           ),
//         ),
//         child: SafeArea(
//           child: Column(
//             children: [
//               // Header with Logo and Logout
//               FadeTransition(
//                 opacity: _fadeAnimation,
//                 child: SlideTransition(
//                   position: _slideAnimation,
//                   child: Container(
//                     padding: EdgeInsets.all(20),
//                     child: Row(
//                       children: [
//                         // Back Button
//                         Container(
//                           decoration: BoxDecoration(
//                             color: AppColors.white.withOpacity(0.9),
//                             borderRadius: BorderRadius.circular(15),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.1),
//                                 blurRadius: 8,
//                                 offset: Offset(0, 2),
//                               ),
//                             ],
//                           ),
//                           child: IconButton(
//                             onPressed: () => Navigator.pop(context),
//                             icon: Icon(
//                               Icons.arrow_back_ios,
//                               color: AppColors.primary,
//                               size: 20,
//                             ),
//                           ),
//                         ),
//
//                         Spacer(),
//
//                         // Logo
//                         _buildGlowingLogo(),
//
//                         Spacer(),
//
//                         // Logout Button
//                         Container(
//                           decoration: BoxDecoration(
//                             color: AppColors.white.withOpacity(0.9),
//                             borderRadius: BorderRadius.circular(15),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.1),
//                                 blurRadius: 8,
//                                 offset: Offset(0, 2),
//                               ),
//                             ],
//                           ),
//                           child: IconButton(
//                             onPressed: _showLogoutDialog,
//                             icon: Icon(
//                               Icons.logout,
//                               color: AppColors.secondary,
//                               size: 20,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//
//               // Product Title
//               FadeTransition(
//                 opacity: _fadeAnimation,
//                 child: ScaleTransition(
//                   scale: _bounceAnimation,
//                   child: Container(
//                     margin: EdgeInsets.symmetric(horizontal: 20),
//                     padding: EdgeInsets.all(20),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           AppColors.primary.withOpacity(0.1),
//                           AppColors.secondary.withOpacity(0.1),
//                         ],
//                       ),
//                       borderRadius: BorderRadius.circular(20),
//                       border: Border.all(
//                         color: AppColors.primary.withOpacity(0.2),
//                         width: 1.5,
//                       ),
//                     ),
//                     child: Column(
//                       children: [
//                         Text(
//                           widget.product["name"],
//                           style: TextStyle(
//                             fontFamily: 'Tajawal',
//                             color: AppColors.secondary,
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                           ),
//                           textAlign: TextAlign.center,
//                         ),
//                         SizedBox(height: 8),
//                         Container(
//                           padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                           decoration: BoxDecoration(
//                             color: AppColors.primary.withOpacity(0.1),
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                           child: Text(
//                             widget.product["category"] ?? "غير محدد",
//                             style: TextStyle(
//                               fontFamily: 'Tajawal',
//                               color: AppColors.primary,
//                               fontSize: 14,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 20),
//
//               // Content Cards
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding: EdgeInsets.symmetric(horizontal: 20),
//                   child: Column(
//                     children: [
//                       _buildAnimatedCard(
//                         title: "لماذا يستخدم:",
//                         content: widget.product["WhyToUse"],
//                         index: 0,
//                       ),
//
//                       _buildAnimatedCard(
//                         title: "كيف يستخدم:",
//                         content: widget.product["HowToUse"],
//                         index: 1,
//                       ),
//
//                       _buildAnimatedCard(
//                         title: "المكونات:",
//                         content: widget.product["ingredients"],
//                         index: 2,
//                         isClickable: true,
//                         onTap: () => Navigator.push(
//                           context,
//                           PageRouteBuilder(
//                             pageBuilder: (context, animation, secondaryAnimation) =>
//                                 IngredientDetailsPage(ingredient: widget.product['ingredients']),
//                             transitionDuration: Duration(milliseconds: 500),
//                             transitionsBuilder: (context, animation, secondaryAnimation, child) {
//                               return SlideTransition(
//                                 position: Tween<Offset>(
//                                   begin: Offset(1.0, 0.0),
//                                   end: Offset.zero,
//                                 ).animate(CurvedAnimation(
//                                   parent: animation,
//                                   curve: Curves.easeInOutCubic,
//                                 )),
//                                 child: FadeTransition(
//                                   opacity: animation,
//                                   child: child,
//                                 ),
//                               );
//                             },
//                           ),
//                         ),
//                       ),
//
//                       _buildAnimatedCard(
//                         title: "التحذيرات:",
//                         content: widget.product["Warnings"],
//                         index: 3,
//                       ),
//
//                       SizedBox(height: 30),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }