import 'package:flutter/material.dart';
import 'dart:math' as math;

import '../localDatabase/GlowSafeAdminDB.dart';
import '../localDatabase/colorPalette.dart' hide AppColors;
import 'userScreens/userHome.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage>
    with TickerProviderStateMixin {

  final GlowSafeAdminDB dbHelper = GlowSafeAdminDB();
  TextEditingController nameCtrl = TextEditingController();
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController passCtrl = TextEditingController();
  String _selectedRole = 'user'; // 'user' أو 'admin'
  bool _isLoading = false;


  bool _passwordVisible = false;

  bool _isHovering = false;
  bool showParticles = true;

  // Animation Controllers
  late AnimationController _logoController;
  late AnimationController _particleController;
  late AnimationController _slideController;
  late AnimationController _fadeController;
  late AnimationController _bounceController;
  late AnimationController _glowController;
  late AnimationController _pulseController;
  late AnimationController _textController;
  late AnimationController _buttonController;

  // Animations
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoRotationAnimation;
  late Animation<double> _particleAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _bounceAnimation;
  late Animation<double> _glowAnimation;
  late Animation<double> _pulseAnimation;
  late Animation<Offset> _textSlideAnimation;
  late Animation<double> _textFadeAnimation;
  late Animation<double> _buttonFadeAnimation;
  late Animation<double> _buttonScaleAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
  }

  void _initializeAnimations() {
    // Logo Animation
    _logoController = AnimationController(
      duration: Duration(milliseconds: 1800),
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
      end: 4 * math.pi,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Interval(0.0, 0.8, curve: Curves.easeInOut),
    ));

    // Particle Animation
    _particleController = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    );

    _particleAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(_particleController);

    // Text Animation
    _textController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );

    _textSlideAnimation = Tween<Offset>(
      begin: Offset(0, 1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: Curves.easeOutBack,
    ));

    _textFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_textController);

    // Button Animation
    _buttonController = AnimationController(
      duration: Duration(milliseconds: 600),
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

    // Glow Animation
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

    // Pulse Animation
    _pulseController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    // Other animations
    _slideController = AnimationController(
      duration: Duration(milliseconds: 700),
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _bounceController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.8),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutBack,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _bounceAnimation = Tween<double>(
      begin: 0.7,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _bounceController,
      curve: Curves.elasticOut,
    ));
  }

  void _startAnimations() async {
    // Start continuous animations
    _glowController.repeat(reverse: true);
    _pulseController.repeat(reverse: true);

    // Start particle animation
    _particleController.repeat();
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          showParticles = false;
        });
        _particleController.stop();
      }
    });

    // Sequential animations
    await Future.delayed(Duration(milliseconds: 150));
    _logoController.forward();

    await Future.delayed(Duration(milliseconds: 300));
    _textController.forward();

    await Future.delayed(Duration(milliseconds: 250));
    _buttonController.forward();

    await Future.delayed(Duration(milliseconds: 200));
    _fadeController.forward();

    await Future.delayed(Duration(milliseconds: 150));
    _slideController.forward();

    await Future.delayed(Duration(milliseconds: 100));
    _bounceController.forward();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _particleController.dispose();
    _slideController.dispose();
    _fadeController.dispose();
    _bounceController.dispose();
    _glowController.dispose();
    _pulseController.dispose();
    _textController.dispose();
    _buttonController.dispose();
    nameCtrl.dispose();
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  // Floating particles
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

  // Glowing logo
  Widget _buildGlowingLogo() {
    return AnimatedBuilder(
      animation: Listenable.merge([_logoController, _glowController, _pulseController]),
      builder: (context, child) {
        return Transform.scale(
          scale: _logoScaleAnimation.value * _pulseAnimation.value,
          child: Transform.rotate(
            angle: _logoRotationAnimation.value,
            child: Container(
              width: 170,
              height: 170,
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
                    blurRadius: 40,
                    spreadRadius: 15,
                  ),
                  BoxShadow(
                    color: AppColors.secondary.withOpacity(0.3 * _glowAnimation.value),
                    blurRadius: 60,
                    spreadRadius: 20,
                  ),
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.2 * _glowAnimation.value),
                    blurRadius: 80,
                    spreadRadius: 25,
                  ),
                ],
              ),
              child: Container(
                margin: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 10,
                      offset: Offset(0, 3),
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

  Future<void> _registerUser() async {
    if (nameCtrl.text.isEmpty || emailCtrl.text.isEmpty || passCtrl.text.isEmpty) {
      _showError("يرجى ملء جميع الحقول");
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      String result;

      if (_selectedRole == 'admin') {
        result = await dbHelper.insertAdmin(
          name: nameCtrl.text.trim(),
          email: emailCtrl.text.trim(),
          password: passCtrl.text.trim(),
        );
      } else {
        result = await dbHelper.insertUser(
          name: nameCtrl.text.trim(),
          email: emailCtrl.text.trim(),
          password: passCtrl.text.trim(),
        );
      }

      if (result.contains("نجاح") || result.contains("تم إنشاء")) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Home()),
        );
      } else {
        _showError(result);
      }
    } catch (e) {
      _showError("حدث خطأ في التسجيل");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showError(String message) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.8),
      builder: (context) {
        return ScaleTransition(
          scale: CurvedAnimation(
            parent: AnimationController(
              duration: Duration(milliseconds: 300),
              vsync: this,
            )..forward(),
            curve: Curves.elasticOut,
          ),
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            backgroundColor: AppColors.card,
            elevation: 25,
            title: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.error_outline,
                    color: AppColors.secondary,
                    size: 28,
                  ),
                ),
                SizedBox(width: 15),
                Text(
                  'خطأ',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontFamily: 'Tajawal',
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
              ],
            ),
            content: Container(
              padding: EdgeInsets.symmetric(vertical: 15),
              child: Text(
                message,
                style: TextStyle(
                  color: AppColors.textDark,
                  fontFamily: 'Tajawal',
                  fontSize: 16,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            actions: [
              Container(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    elevation: 8,
                    shadowColor: AppColors.primary.withOpacity(0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: Text(
                    "موافق",
                    style: TextStyle(
                      color: AppColors.white,
                      fontFamily: 'Tajawal',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAnimatedBackground() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.background,
            AppColors.card,
            AppColors.background,
          ],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
    );
  }

  Widget _buildCustomTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool isPassword = false,
    VoidCallback? onPasswordToggle,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: LinearGradient(
                colors: [
                  AppColors.white,
                  AppColors.white.withOpacity(0.95),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.1),
                  blurRadius: 15,
                  offset: Offset(0, 8),
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: controller,
              obscureText: isPassword ? !_passwordVisible : false,
              keyboardType: keyboardType,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: AppColors.secondary,
                fontFamily: 'Tajawal',
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                labelText: label,
                labelStyle: TextStyle(
                  color: AppColors.textLight,
                  fontFamily: 'Tajawal',
                  fontSize: 14,
                ),
                prefixIcon: isPassword && onPasswordToggle != null
                    ? IconButton(
                  onPressed: onPasswordToggle,
                  icon: Icon(
                    !_passwordVisible ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.primary,
                  ),
                )
                    : Icon(icon, color: AppColors.primary, size: 22),
                filled: true,
                fillColor: Colors.transparent,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide(
                    color: AppColors.greyLight.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide(
                    color: AppColors.primary,
                    width: 2,
                  ),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),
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
      body: Stack(
        children: [
          _buildAnimatedBackground(),

          // Floating particles
          if (showParticles) _buildFloatingParticles(),

          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SingleChildScrollView(
                padding: EdgeInsets.all(28),
                child: Column(
                  children: [
                    SizedBox(height: 20),

                    // Logo Section
                    _buildGlowingLogo(),

                    SizedBox(height: 35),

                    // Title Section
                    SlideTransition(
                      position: _textSlideAnimation,
                      child: FadeTransition(
                        opacity: _textFadeAnimation,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: [
                              Text(
                                "إنشاء حساب جديد",
                                style: TextStyle(
                                  fontFamily: 'Tajawal',
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.secondary,
                                  fontSize: 32,
                                  shadows: [
                                    Shadow(
                                      offset: Offset(2, 2),
                                      blurRadius: 4,
                                      color: AppColors.primary.withOpacity(0.2),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 12),
                              Text(
                                "ابدئي خطوة جديدة لبشرة صحية وآمنة",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'Tajawal',
                                  color: AppColors.textLight,
                                  fontSize: 16,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 45),

                    // Main Content Form
                    SlideTransition(
                      position: _slideAnimation,
                      child: ScaleTransition(
                        scale: _bounceAnimation,
                        child: Container(
                          padding: EdgeInsets.all(35),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                AppColors.card.withOpacity(0.95),
                                AppColors.white.withOpacity(0.9),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 30,
                                offset: Offset(0, 15),
                                spreadRadius: 5,
                              ),
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.1),
                                blurRadius: 20,
                                offset: Offset(0, 10),
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Name Field
                              _buildCustomTextField(
                                controller: nameCtrl,
                                label: "الاسم الكامل",
                                icon: Icons.person_outline,
                                keyboardType: TextInputType.name,
                              ),

                              // Email Field
                              _buildCustomTextField(
                                controller: emailCtrl,
                                label: "البريد الإلكتروني",
                                icon: Icons.email_outlined,
                                keyboardType: TextInputType.emailAddress,
                              ),

                              // Password Field
                              _buildCustomTextField(
                                controller: passCtrl,
                                label: "كلمة المرور",
                                icon: Icons.lock_outline,
                                isPassword: true,
                                onPasswordToggle: () {
                                  setState(() {
                                    _passwordVisible = !_passwordVisible;
                                  });
                                },
                              ),

                              SizedBox(height: 35),

                              // Register Button
                              FadeTransition(
                                opacity: _buttonFadeAnimation,
                                child: ScaleTransition(
                                  scale: _buttonScaleAnimation,
                                  child: MouseRegion(
                                    onEnter: (_) => setState(() => _isHovering = true),
                                    onExit: (_) => setState(() => _isHovering = false),
                                    child: AnimatedContainer(
                                      duration: Duration(milliseconds: 200),
                                      width: double.infinity,
                                      height: 65,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(32),
                                        gradient: LinearGradient(
                                          colors: _isHovering ? [
                                            AppColors.primary.withOpacity(0.9),
                                            AppColors.secondary.withOpacity(0.9),
                                          ] : [
                                            AppColors.primary,
                                            AppColors.primary.withOpacity(0.8),
                                          ],
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.primary.withOpacity(_isHovering ? 0.6 : 0.4),
                                            blurRadius: _isHovering ? 20 : 12,
                                            offset: Offset(0, _isHovering ? 10 : 6),
                                            spreadRadius: _isHovering ? 3 : 1,
                                          ),
                                        ],
                                      ),
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.transparent,
                                          elevation: 0,
                                          shadowColor: Colors.transparent,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(32),
                                          ),
                                        ),
                                        onPressed: _isLoading ? null : _registerUser,
                                        child: _isLoading
                                            ? Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            SizedBox(
                                              width: 24,
                                              height: 24,
                                              child: CircularProgressIndicator(
                                                valueColor: AlwaysStoppedAnimation<Color>(
                                                  AppColors.white,
                                                ),
                                                strokeWidth: 2.5,
                                              ),
                                            ),
                                            SizedBox(width: 18),
                                            Text(
                                              "جاري إنشاء الحساب...",
                                              style: TextStyle(
                                                fontFamily: 'Tajawal',
                                                color: AppColors.white,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        )
                                            : Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.person_add,
                                              color: AppColors.white,
                                              size: 24,
                                            ),
                                            SizedBox(width: 12),
                                            Text(
                                              "إنشاء حساب",
                                              style: TextStyle(
                                                fontFamily: 'Tajawal',
                                                color: AppColors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(height: 30),

                              // Back to Login Link
                              FadeTransition(
                                opacity: _buttonFadeAnimation,
                                child: ScaleTransition(
                                  scale: _buttonScaleAnimation,
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(18),
                                      gradient: LinearGradient(
                                        colors: [
                                          AppColors.primary.withOpacity(0.05),
                                          AppColors.secondary.withOpacity(0.05),
                                        ],
                                      ),
                                      border: Border.all(
                                        color: AppColors.primary.withOpacity(0.2),
                                        width: 1.5,
                                      ),
                                    ),
                                    child: TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.symmetric(vertical: 18),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(18),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            padding: EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              color: AppColors.primary.withOpacity(0.1),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              Icons.login,
                                              color: AppColors.primary,
                                              size: 20,
                                            ),
                                          ),
                                          SizedBox(width: 12),
                                          Text(
                                            "لدي حساب بالفعل؟ تسجيل الدخول",
                                            style: TextStyle(
                                              fontFamily: 'Tajawal',
                                              color: HSLColor.fromColor(AppColors.primary)
                                                  .withLightness(0.60)
                                                  .toColor(),
                                              fontSize: 15,
                                              fontWeight: FontWeight.w800,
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
                    ),

                    SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}