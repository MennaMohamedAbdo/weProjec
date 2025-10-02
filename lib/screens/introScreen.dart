import 'package:flutter/material.dart';
import 'dart:math' as math;

import '../localDatabase/GlowSafeAdminDB.dart';
import 'login.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with TickerProviderStateMixin {
  bool showParticles = true;

  late AnimationController _logoController;
  late AnimationController _textController;
  late AnimationController _particleController;
  late AnimationController _buttonController;
  late AnimationController _glowController;
  late AnimationController _pulseController;

  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoRotationAnimation;
  late Animation<Offset> _textSlideAnimation;
  late Animation<double> _textFadeAnimation;
  late Animation<double> _particleAnimation;
  late Animation<double> _buttonFadeAnimation;
  late Animation<double> _buttonScaleAnimation;
  late Animation<double> _glowAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimationSequence();
  }

  void _initializeAnimations() {
    // Logo Animation with continuous effects like Login page
    _logoController = AnimationController(
      duration: Duration(milliseconds: 2000),
      vsync: this,
    );

    _logoScaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    ));

    _logoRotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Interval(0.0, 0.7, curve: Curves.easeInOut),
    ));

    // Glow Animation for continuous effect
    _glowController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );

    _glowAnimation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _glowController,
      curve: Curves.easeInOut,
    ));

    // Pulse Animation for continuous effect
    _pulseController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05, // Pulse effect is more subtle
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    // Text Animation
    _textController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );

    _textSlideAnimation = Tween<Offset>(
      begin: Offset(0, 1.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: Curves.easeOutBack,
    ));

    _textFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_textController);

    // Particle Animation
    _particleController = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    );

    _particleAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(_particleController);

    // Button Animation
    _buttonController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _buttonFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_buttonController);

    _buttonScaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _buttonController,
      curve: Curves.easeOutBack,
    ));
  }

  void _startAnimationSequence() async {
    // Start continuous animations for logo (like Login page)
    _glowController.repeat(reverse: true);
    _pulseController.repeat(reverse: true);

    // Start particle animation immediately
    _particleController.repeat();

    // Hide particles after 3 seconds
    Future.delayed(Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          showParticles = false;
        });
        _particleController.stop();
      }
    });

    // Logo animation
    await Future.delayed(Duration(milliseconds: 500));
    _logoController.forward();

    // Text animation
    await Future.delayed(Duration(milliseconds: 1000));
    _textController.forward();

    // Button animation
    await Future.delayed(Duration(milliseconds: 800));
    _buttonController.forward();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _particleController.dispose();
    _buttonController.dispose();
    _glowController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  Widget _buildFloatingParticles() {
    return AnimatedBuilder(
      animation: _particleAnimation,
      builder: (context, child) {
        return Stack(
          children: List.generate(12, (index) {
            double angle = _particleAnimation.value + (index * 0.3);
            double radius = 80 + (index * 25);
            double size = 6 + (index % 4) * 3;

            return Positioned(
              top: MediaQuery.of(context).size.height / 2 +
                  math.sin(angle) * radius -
                  size / 2,
              left: MediaQuery.of(context).size.width / 2 +
                  math.cos(angle) * radius -
                  size / 2,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  color: [
                    AppColors.primary.withOpacity(0.5),
                    AppColors.secondary.withOpacity(0.3),
                    Colors.white.withOpacity(0.4),
                    AppColors.primary.withOpacity(0.7),
                  ][index % 4],
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.2),
                      blurRadius: 3,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildGlowingLogo() {
    return AnimatedBuilder(
      animation: Listenable.merge([_logoController, _glowController, _pulseController]),
      builder: (context, child) {
        return Transform.scale(
          scale: _logoScaleAnimation.value * _pulseAnimation.value,
          child: Transform.rotate(
            angle: _logoRotationAnimation.value,
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.4 * _glowAnimation.value),
                    AppColors.secondary.withOpacity(0.3 * _glowAnimation.value),
                    AppColors.primary.withOpacity(0.2 * _glowAnimation.value),
                    Colors.transparent,
                  ],
                  stops: [0.0, 0.3, 0.7, 1.0],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.5 * _glowAnimation.value),
                    blurRadius: 30,
                    spreadRadius: 10,
                  ),
                  BoxShadow(
                    color: AppColors.secondary.withOpacity(0.3 * _glowAnimation.value),
                    blurRadius: 50,
                    spreadRadius: 15,
                  ),
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.2 * _glowAnimation.value),
                    blurRadius: 70,
                    spreadRadius: 20,
                  ),
                ],
              ),
              child: Container(
                margin: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    "assests/images/img.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _navigateToLogin() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            LoginPage(),
        transitionDuration: Duration(milliseconds: 1000),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: Offset(0.0, 1.0),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeInOutCubic,
              )),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.background,
              AppColors.card,
              AppColors.primary.withOpacity(0.1),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Floating Particles
            if (showParticles) _buildFloatingParticles(),

            // Main Content
            SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Spacer(flex: 2),
                  _buildGlowingLogo(),
                  SizedBox(height: 50),
                  SlideTransition(
                    position: _textSlideAnimation,
                    child: FadeTransition(
                      opacity: _textFadeAnimation,
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 40),
                            child: Text(
                              "رفيقك المثالي لعناية آمنة وصحية بالبشرة",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 22,
                                fontFamily: 'tajawal',
                                fontWeight: FontWeight.w600,
                                color: AppColors.secondary,
                                height: 1.5,
                                shadows: [
                                  Shadow(
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                    color: AppColors.primary.withOpacity(0.2),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 25),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 30),
                            child: Text(
                              "اكتشف مكونات منتجات العناية بالبشرة وتعرف على فوائدها وطرق استخدامها الآمنة",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'tajawal',
                                color: AppColors.textLight,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Spacer(flex: 2),
                  FadeTransition(
                    opacity: _buttonFadeAnimation,
                    child: ScaleTransition(
                      scale: _buttonScaleAnimation,
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 40),
                        width: double.infinity,
                        height: 60,
                        child: ElevatedButton(
                          onPressed: _navigateToLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            elevation: 15,
                            shadowColor: AppColors.primary.withOpacity(0.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.arrow_back_ios,
                                color: AppColors.white,
                                size: 20,
                              ),
                              SizedBox(width: 10),
                              Text(
                                "ابدأ رحلتك معنا",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'tajawal',
                                  color: AppColors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}