import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:math' as math;
import 'dart:async';

import 'package:petadoption/constants/theme.dart';
import 'package:petadoption/screens/MainScreen.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _pawController;
  late AnimationController _textController;
  late AnimationController _floatingController;
  late AnimationController _sparkleController;
  late AnimationController _bubbleController;
  late AnimationController _progressController;

  late Animation<double> _logoScale;
  late Animation<double> _logoRotation;
  late Animation<double> _textOpacity;
  late Animation<Offset> _textSlide;
  late Animation<double> _pawAnimation;
  late Animation<double> _floatingAnimation;
  late Animation<double> _sparkleAnimation;
  late Animation<double> _bubbleAnimation;
  late Animation<double> _progressAnimation;

  final List<PawPrint> _pawPrints = [];
  final List<Sparkle> _sparkles = [];
  final List<Bubble> _bubbles = [];
  bool _showPawPrints = false;
  bool _showSparkles = false;

  String _currentFact = '';
  int _factIndex = 0;
  Timer? _factTimer;

  final List<String> _facts = [
    '🐕 Dogs have been companions to humans for over 15,000 years',
    '🐈 A cat\'s purr can help heal bones and reduce stress',
    '🦜 Parrots can live for over 100 years with proper care',
    '🐰 Rabbits are social animals and love companionship',
    '🐾 3.3 million dogs enter U.S. shelters every year',
    '❤️ Adopted pets often show extra gratitude and loyalty',
    '🏠 Every adoption saves two lives - the pet adopted and space for another',
    '🐕‍🦺 Many shelter pets are already house-trained',
    '🦴 Playing with pets can elevate serotonin and dopamine levels',
    '🐈‍⬛ Black cats are just as loving but often overlooked',
  ];

  final List<String> _loadingMessages = [
    'Preparing your paw-some experience...',
    'Gathering adorable companions...',
    'Loading cuteness overload...',
    'Finding perfect matches...',
    'Warming up the adoption center...',
    'Fetching furry friends...',
  ];

  String _currentLoadingMessage = '';
  int _loadingMessageIndex = 0;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);

    // Initialize all controllers
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );

    _pawController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );

    _textController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _floatingController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _sparkleController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    _bubbleController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();

    _progressController = AnimationController(
      duration: const Duration(seconds: 8), // Extended loading time
      vsync: this,
    );

    // Setup animations
    _setupAnimations();

    // Generate decorative elements
    _generatePawPrints();
    _generateSparkles();
    _generateBubbles();

    // Start animation sequence
    _startAnimationSequence();

    // Start cycling facts and loading messages
    _startFactCycle();
    _startLoadingMessageCycle();
  }

  void _setupAnimations() {
    _logoScale = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    ));

    _logoRotation = Tween<double>(
      begin: -0.5,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeOutBack,
    ));

    _textOpacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: Curves.easeIn,
    ));

    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: Curves.easeOutCubic,
    ));

    _pawAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _pawController,
      curve: Curves.easeInOut,
    ));

    _floatingAnimation = Tween<double>(
      begin: -10.0,
      end: 10.0,
    ).animate(CurvedAnimation(
      parent: _floatingController,
      curve: Curves.easeInOut,
    ));

    _sparkleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _sparkleController,
      curve: Curves.linear,
    ));

    _bubbleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _bubbleController,
      curve: Curves.easeInOut,
    ));

    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeInOut,
    ));
  }

  void _generatePawPrints() {
    final random = math.Random();
    for (int i = 0; i < 12; i++) {
      _pawPrints.add(PawPrint(
        position: Offset(
          random.nextDouble() * 400 - 50,
          random.nextDouble() * 800 - 50,
        ),
        rotation: random.nextDouble() * math.pi * 2,
        scale: 0.3 + random.nextDouble() * 0.7,
        delay: Duration(milliseconds: 150 * i),
        color: [
          AppTheme.primaryColor,
          AppTheme.accentColor,
          AppTheme.secondaryColor,
        ][random.nextInt(3)],
      ));
    }
  }

  void _generateSparkles() {
    final random = math.Random();
    for (int i = 0; i < 15; i++) {
      _sparkles.add(Sparkle(
        position: Offset(
          random.nextDouble() * 400,
          random.nextDouble() * 800,
        ),
        size: 2 + random.nextDouble() * 4,
        delay: Duration(milliseconds: random.nextInt(2000)),
      ));
    }
  }

  void _generateBubbles() {
    final random = math.Random();
    for (int i = 0; i < 8; i++) {
      _bubbles.add(Bubble(
        startPosition: Offset(
          random.nextDouble() * 400,
          800 + random.nextDouble() * 100,
        ),
        size: 20 + random.nextDouble() * 30,
        speed: 0.5 + random.nextDouble() * 1.5,
        color: [
          AppTheme.primaryColor.withOpacity(0.1),
          AppTheme.accentColor.withOpacity(0.1),
          AppTheme.secondaryColor.withOpacity(0.1),
        ][random.nextInt(3)],
      ));
    }
  }

  void _startFactCycle() {
    setState(() {
      _currentFact = _facts[0];
    });

    _factTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      setState(() {
        _factIndex = (_factIndex + 1) % _facts.length;
        _currentFact = _facts[_factIndex];
      });
    });
  }

  void _startLoadingMessageCycle() {
    setState(() {
      _currentLoadingMessage = _loadingMessages[0];
    });

    Timer.periodic(const Duration(milliseconds: 1500), (timer) {
      if (mounted) {
        setState(() {
          _loadingMessageIndex =
              (_loadingMessageIndex + 1) % _loadingMessages.length;
          _currentLoadingMessage = _loadingMessages[_loadingMessageIndex];
        });
      }
    });
  }

  void _startAnimationSequence() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _logoController.forward();

    await Future.delayed(const Duration(milliseconds: 800));
    setState(() {
      _showPawPrints = true;
      _showSparkles = true;
    });
    _pawController.forward();

    await Future.delayed(const Duration(milliseconds: 500));
    _textController.forward();

    // Start progress animation
    _progressController.forward();

    // Extended loading time - wait for 8 seconds total
    await Future.delayed(const Duration(seconds: 7));
    _navigateToMainScreen();
  }

  void _navigateToMainScreen() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const MainScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    _factTimer?.cancel();
    _logoController.dispose();
    _pawController.dispose();
    _textController.dispose();
    _floatingController.dispose();
    _sparkleController.dispose();
    _bubbleController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.backgroundColor,
              AppTheme.primaryColor.withOpacity(0.05),
              AppTheme.accentColor.withOpacity(0.05),
              AppTheme.secondaryColor.withOpacity(0.05),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Animated background pattern
            _buildBackgroundPattern(),

            // Floating bubbles
            ..._bubbles.map((bubble) => _buildFloatingBubble(bubble)).toList(),

            // Sparkles
            if (_showSparkles)
              ..._sparkles.map((sparkle) => _buildSparkle(sparkle)).toList(),

            // Floating paw prints
            if (_showPawPrints)
              ..._pawPrints.map((paw) => _buildFloatingPaw(paw)).toList(),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo with animation
                  AnimatedBuilder(
                    animation: _logoController,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: _logoRotation.value,
                        child: Transform.scale(
                          scale: _logoScale.value,
                          child: AnimatedBuilder(
                            animation: _floatingController,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(0, _floatingAnimation.value),
                                child: _buildEnhancedLogo(),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: AppTheme.spacingXl),

                  // App name and tagline
                  AnimatedBuilder(
                    animation: _textController,
                    builder: (context, child) {
                      return SlideTransition(
                        position: _textSlide,
                        child: FadeTransition(
                          opacity: _textOpacity,
                          child: Column(
                            children: [
                              ShaderMask(
                                shaderCallback: (bounds) =>
                                    const LinearGradient(
                                  colors: [
                                    AppTheme.primaryColor,
                                    AppTheme.accentColor,
                                    AppTheme.secondaryColor,
                                  ],
                                ).createShader(bounds),
                                child: Text(
                                  'PawAdopt ',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium
                                      ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 2,
                                    shadows: [
                                      Shadow(
                                        blurRadius: 20,
                                        color: AppTheme.primaryColor
                                            .withOpacity(0.5),
                                        offset: const Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppTheme.spacingSm),
                              Text(
                                // 'Find Your Perfect Companion',
                                '"Hang tight... trying to impress you 😉 Shrutiiiiii',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      color: AppTheme.mediumGray,
                                      letterSpacing: 1.2,
                                      fontWeight: FontWeight.w300,
                                    ),
                              ),
                              const SizedBox(height: AppTheme.spacingLg),

                              // Loading message
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 500),
                                child: Text(
                                  _currentLoadingMessage,
                                  key: ValueKey(_currentLoadingMessage),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: AppTheme.primaryColor,
                                        fontStyle: FontStyle.italic,
                                      ),
                                ),
                              ),

                              const SizedBox(height: AppTheme.spacingMd),
                              _buildEnhancedLoadingIndicator(),
                              const SizedBox(height: AppTheme.spacingSm),
                              _buildProgressPercentage(),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Decorative corners
            _buildCornerDecorations(),

            // Bottom wave decoration
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: _buildBottomWave(),
            ),

            // Fun facts ticker
            Positioned(
              bottom: 100,
              left: 0,
              right: 0,
              child: AnimatedBuilder(
                animation: _textController,
                builder: (context, child) {
                  return FadeTransition(
                    opacity: _textOpacity,
                    child: _buildEnhancedFunFact(),
                  );
                },
              ),
            ),

            // Side decorations
            _buildSideDecorations(),
          ],
        ),
      ),
    );
  }

  Widget _buildEnhancedLogo() {
    return Hero(
      tag: 'app_logo',
      child: Container(
        width: 180,
        height: 180,
        decoration: BoxDecoration(
          gradient: AppTheme.primaryGradient,
          borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryColor.withOpacity(0.4),
              blurRadius: 30,
              offset: const Offset(0, 15),
            ),
            BoxShadow(
              color: AppTheme.accentColor.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(-10, -10),
            ),
            BoxShadow(
              color: AppTheme.secondaryColor.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(10, -10),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Circular background decoration
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),

            // Main paw icon with better visibility
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.2),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Icon(
                Icons.pets,
                size: 90,
                color: Colors.white,
                shadows: [
                  Shadow(
                    blurRadius: 10,
                    color: Colors.black.withOpacity(0.3),
                    offset: const Offset(2, 2),
                  ),
                ],
              ),
            ),

            // Animated hearts around the logo
            ...List.generate(3, (index) {
              final angle = (index * 120) * math.pi / 180;
              return Positioned(
                left: 90 + math.cos(angle) * 65,
                top: 90 + math.sin(angle) * 65,
                child: AnimatedBuilder(
                  animation: _pawController,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _pawAnimation.value,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: [
                            AppTheme.secondaryColor,
                            AppTheme.accentColor,
                            AppTheme.warningColor,
                          ][index],
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: [
                                AppTheme.secondaryColor,
                                AppTheme.accentColor,
                                AppTheme.warningColor,
                              ][index]
                                  .withOpacity(0.6),
                              blurRadius: 12,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.favorite,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildSparkle(Sparkle sparkle) {
    return AnimatedBuilder(
      animation: _sparkleController,
      builder: (context, child) {
        return FutureBuilder(
          future: Future.delayed(sparkle.delay),
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const SizedBox();
            }
            return Positioned(
              left: sparkle.position.dx,
              top: sparkle.position.dy,
              child: Opacity(
                opacity:
                    (math.sin(_sparkleAnimation.value * math.pi * 2) + 1) / 2,
                child: Transform.rotate(
                  angle: _sparkleAnimation.value * math.pi * 2,
                  child: Container(
                    width: sparkle.size,
                    height: sparkle.size,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryColor.withOpacity(0.8),
                          blurRadius: sparkle.size * 2,
                          spreadRadius: sparkle.size / 2,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildFloatingBubble(Bubble bubble) {
    return AnimatedBuilder(
      animation: _bubbleController,
      builder: (context, child) {
        final progress = (_bubbleAnimation.value * bubble.speed) % 1.0;
        final yPosition = bubble.startPosition.dy - (progress * 900);
        final xOffset = math.sin(progress * math.pi * 2) * 20;

        return Positioned(
          left: bubble.startPosition.dx + xOffset,
          top: yPosition,
          child: Opacity(
            opacity: 1.0 - (progress * 0.5),
            child: Container(
              width: bubble.size,
              height: bubble.size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: bubble.color,
                border: Border.all(
                  color: bubble.color.withOpacity(0.5),
                  width: 2,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFloatingPaw(PawPrint paw) {
    return AnimatedBuilder(
      animation: _pawController,
      builder: (context, child) {
        return Positioned(
          left: paw.position.dx,
          top: paw.position.dy,
          child: FutureBuilder(
            future: Future.delayed(paw.delay),
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const SizedBox();
              }
              return TweenAnimationBuilder(
                tween: Tween<double>(begin: 0, end: 1),
                duration: const Duration(seconds: 2),
                builder: (context, double value, child) {
                  return Transform.rotate(
                    angle: paw.rotation + (value * math.pi / 4),
                    child: Transform.scale(
                      scale: paw.scale * _pawAnimation.value,
                      child: Opacity(
                        opacity: (1.0 - _pawAnimation.value) * 0.4,
                        child: Icon(
                          Icons.pets,
                          size: 35,
                          color: paw.color.withOpacity(0.6),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildEnhancedLoadingIndicator() {
    return Container(
      width: 250,
      height: 6,
      decoration: BoxDecoration(
        color: AppTheme.borderColor.withOpacity(0.3),
        borderRadius: BorderRadius.circular(AppTheme.radiusRound),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              AnimatedBuilder(
                animation: _progressController,
                builder: (context, child) {
                  return Container(
                    width: constraints.maxWidth * _progressAnimation.value,
                    height: 6,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppTheme.primaryColor,
                          AppTheme.accentColor,
                          AppTheme.secondaryColor,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(AppTheme.radiusRound),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryColor.withOpacity(0.5),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                  );
                },
              ),

              // Animated paw icon moving along the progress bar
              AnimatedBuilder(
                animation: _progressController,
                builder: (context, child) {
                  return Positioned(
                    left:
                        (constraints.maxWidth - 30) * _progressAnimation.value,
                    top: -12,
                    child: Icon(
                      Icons.pets,
                      size: 30,
                      color: AppTheme.primaryColor,
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildProgressPercentage() {
    return AnimatedBuilder(
      animation: _progressController,
      builder: (context, child) {
        final percentage = (_progressAnimation.value * 100).toInt();
        return Text(
          '$percentage%',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.primaryColor,
                fontWeight: FontWeight.bold,
              ),
        );
      },
    );
  }

  Widget _buildEnhancedFunFact() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
      child: Center(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 800),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.5),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: Container(
            key: ValueKey(_currentFact),
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.spacingLg,
              vertical: AppTheme.spacingMd,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withOpacity(0.95),
                  Colors.white.withOpacity(0.85),
                ],
              ),
              borderRadius: BorderRadius.circular(AppTheme.radiusRound),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
              border: Border.all(
                color: AppTheme.primaryColor.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: Text(
              _currentFact,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.darkGray,
                    fontStyle: FontStyle.italic,
                    height: 1.5,
                  ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCornerDecorations() {
    return Stack(
      children: [
        // Top left corner
        Positioned(
          top: 40,
          left: 20,
          child: Transform.rotate(
            angle: -math.pi / 6,
            child: Icon(
              Icons.pets,
              size: 30,
              color: AppTheme.primaryColor.withOpacity(0.2),
            ),
          ),
        ),
        // Top right corner
        Positioned(
          top: 40,
          right: 20,
          child: Transform.rotate(
            angle: math.pi / 6,
            child: Icon(
              Icons.favorite,
              size: 25,
              color: AppTheme.secondaryColor.withOpacity(0.2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSideDecorations() {
    return Stack(
      children: [
        // Left side decoration
        Positioned(
          left: -50,
          top: MediaQuery.of(context).size.height * 0.3,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppTheme.accentColor.withOpacity(0.2),
                  AppTheme.accentColor.withOpacity(0.0),
                ],
              ),
            ),
          ),
        ),
        // Right side decoration
        Positioned(
          right: -50,
          top: MediaQuery.of(context).size.height * 0.6,
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppTheme.secondaryColor.withOpacity(0.15),
                  AppTheme.secondaryColor.withOpacity(0.0),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBackgroundPattern() {
    return CustomPaint(
      size: Size.infinite,
      painter: EnhancedBackgroundPatternPainter(
        animation: _floatingController,
      ),
    );
  }

  Widget _buildBottomWave() {
    return CustomPaint(
      size: const Size(double.infinity, 180),
      painter: EnhancedWavePainter(
        animation: _floatingController,
      ),
    );
  }
}

// Enhanced data classes
class PawPrint {
  final Offset position;
  final double rotation;
  final double scale;
  final Duration delay;
  final Color color;

  PawPrint({
    required this.position,
    required this.rotation,
    required this.scale,
    required this.delay,
    required this.color,
  });
}

class Sparkle {
  final Offset position;
  final double size;
  final Duration delay;

  Sparkle({
    required this.position,
    required this.size,
    required this.delay,
  });
}

class Bubble {
  final Offset startPosition;
  final double size;
  final double speed;
  final Color color;

  Bubble({
    required this.startPosition,
    required this.size,
    required this.speed,
    required this.color,
  });
}

// Enhanced painters
class EnhancedBackgroundPatternPainter extends CustomPainter {
  final Animation<double> animation;

  EnhancedBackgroundPatternPainter({required this.animation})
      : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    // Draw multiple animated circles with different colors
    final colors = [
      AppTheme.primaryColor.withOpacity(0.03),
      AppTheme.accentColor.withOpacity(0.03),
      AppTheme.secondaryColor.withOpacity(0.02),
      AppTheme.warningColor.withOpacity(0.02),
    ];

    for (int i = 0; i < 4; i++) {
      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.fill;

      final radius = 80.0 + (animation.value * 10) + (i * 20);
      final positions = [
        Offset(size.width * 0.1, size.height * 0.2),
        Offset(size.width * 0.9, size.height * 0.3),
        Offset(size.width * 0.2, size.height * 0.7),
        Offset(size.width * 0.8, size.height * 0.8),
      ];

      canvas.drawCircle(positions[i], radius, paint);
    }

    // Draw decorative lines
    final linePaint = Paint()
      ..color = AppTheme.primaryColor.withOpacity(0.02)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    for (double i = 0; i <= size.width; i += 50) {
      path.moveTo(i, 0);
      path.lineTo(i + 20, size.height);
    }
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class EnhancedWavePainter extends CustomPainter {
  final Animation<double> animation;

  EnhancedWavePainter({required this.animation}) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    // Draw multiple wave layers
    for (int layer = 0; layer < 3; layer++) {
      final paint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            [
              AppTheme.primaryColor.withOpacity(0.15),
              AppTheme.accentColor.withOpacity(0.12),
              AppTheme.secondaryColor.withOpacity(0.10),
            ][layer],
            [
              AppTheme.primaryColor.withOpacity(0.05),
              AppTheme.accentColor.withOpacity(0.04),
              AppTheme.secondaryColor.withOpacity(0.03),
            ][layer],
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
        ..style = PaintingStyle.fill;

      final path = Path();
      final waveHeight = size.height * (0.4 + (layer * 0.15));

      path.moveTo(0, waveHeight);

      for (double i = 0; i <= size.width; i++) {
        final waveFunction = layer == 0 ? math.sin : math.cos;
        final phase =
            layer == 0 ? (animation.value * 0.5) : -(animation.value * 0.3);

        path.lineTo(
          i,
          waveHeight +
              waveFunction((i / size.width * 2 * math.pi) + phase) *
                  (20 - (layer * 5)),
        );
      }

      path.lineTo(size.width, size.height);
      path.lineTo(0, size.height);
      path.close();

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
