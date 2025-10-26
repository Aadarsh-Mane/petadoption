import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:petadoption/User/HomeScreen.dart';
// import 'package:share_plus/share_plus.dart';
import 'dart:ui';

import 'package:petadoption/constants/theme.dart';

// Pet Model (same as in HomeScreen)

// Reuse the favorite provider from HomeScreen
final favoritePetsProvider =
    StateNotifierProvider<FavoritePetsNotifier, Set<String>>((ref) {
  return FavoritePetsNotifier();
});

class FavoritePetsNotifier extends StateNotifier<Set<String>> {
  FavoritePetsNotifier() : super({});

  void toggleFavorite(String petId) {
    if (state.contains(petId)) {
      state = {...state}..remove(petId);
    } else {
      state = {...state}..add(petId);
    }
  }
}

class PetDetailScreen extends ConsumerStatefulWidget {
  final Pet pet;

  const PetDetailScreen({
    super.key,
    required this.pet,
  });

  @override
  ConsumerState<PetDetailScreen> createState() => _PetDetailScreenState();
}

class _PetDetailScreenState extends ConsumerState<PetDetailScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _buttonAnimationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;
  late Animation<double> _scaleAnimation;

  final ScrollController _scrollController = ScrollController();
  double _scrollOffset = 0;
  int _currentImageIndex = 0;
  final PageController _pageController = PageController();

  // Extended pet data with additional images
  late final List<String> allImages;

  @override
  void initState() {
    super.initState();

    // Initialize images
    allImages = [
      widget.pet.imageUrl,
      'https://images.unsplash.com/photo-1583511655857-d19b40a7a54e?w=800&q=80',
      'https://images.unsplash.com/photo-1587300003388-59208cc962cb?w=800&q=80',
      'https://images.unsplash.com/photo-1518020382113-a7e8fc38eac9?w=800&q=80',
    ];

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _buttonAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
    ));

    _slideAnimation = Tween<double>(
      begin: 50.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 0.7, curve: Curves.easeOutBack),
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _buttonAnimationController,
      curve: Curves.elasticOut,
    ));

    _animationController.forward();
    _buttonAnimationController.forward();

    _scrollController.addListener(() {
      setState(() {
        _scrollOffset = _scrollController.offset;
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _buttonAnimationController.dispose();
    _scrollController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _sharePet() {
    final shareText = '''
🐾 Meet ${widget.pet.name}!
    
${widget.pet.breed} • ${widget.pet.age} ${widget.pet.ageUnit} old
📍 ${widget.pet.location} (${widget.pet.distance} km away)

${widget.pet.description}

Personality: ${widget.pet.personalities.join(', ')}

Ready to give ${widget.pet.name} a loving home? 
Download PetAdoption app to adopt this adorable pet!
    ''';

    // Share.share(
    //   shareText,
    //   subject: 'Adopt ${widget.pet.name} - ${widget.pet.breed}',
    // );
  }

  @override
  Widget build(BuildContext context) {
    final isFavorite = ref.watch(favoritePetsProvider).contains(widget.pet.id);
    final screenHeight = MediaQuery.of(context).size.height;
    final imageHeight = screenHeight * 0.45;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Stack(
        children: [
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              // Hero Image Section with Parallax
              SliverAppBar(
                expandedHeight: imageHeight,
                pinned: true,
                stretch: true,
                backgroundColor: Colors.white,
                elevation: 0,
                leading: _buildBackButton(context),
                actions: [
                  _buildShareButton(),
                  _buildFavoriteButton(ref, isFavorite),
                  const SizedBox(width: AppTheme.spacingSm),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: _buildImageCarousel(imageHeight),
                  stretchModes: const [
                    StretchMode.zoomBackground,
                    StretchMode.blurBackground,
                  ],
                ),
              ),

              // Content
              SliverToBoxAdapter(
                child: AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, _slideAnimation.value),
                      child: Opacity(
                        opacity: _fadeAnimation.value,
                        child: _buildContent(context, ref),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),

          // Bottom Action Buttons
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomActions(context),
          ),
        ],
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(AppTheme.spacingSm),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
          ),
        ],
      ),
      child: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppTheme.darkGray),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildShareButton() {
    return Container(
      margin: const EdgeInsets.all(AppTheme.spacingSm),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
          ),
        ],
      ),
      child: IconButton(
        icon: const Icon(Icons.share_outlined, color: AppTheme.darkGray),
        onPressed: _sharePet,
      ),
    );
  }

  Widget _buildFavoriteButton(WidgetRef ref, bool isFavorite) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: AppTheme.spacingSm),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
          ),
        ],
      ),
      child: IconButton(
        icon: AnimatedSwitcher(
          duration: AppTheme.animationFast,
          child: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            key: ValueKey(isFavorite),
            color: isFavorite ? AppTheme.secondaryColor : AppTheme.darkGray,
          ),
        ),
        onPressed: () {
          ref.read(favoritePetsProvider.notifier).toggleFavorite(widget.pet.id);
        },
      ),
    );
  }

  Widget _buildImageCarousel(double height) {
    return Stack(
      children: [
        PageView.builder(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() {
              _currentImageIndex = index;
            });
          },
          itemCount: allImages.length,
          itemBuilder: (context, index) {
            return CachedNetworkImage(
              imageUrl: allImages[index],
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                ),
                child: const Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                ),
                child: const Icon(
                  Icons.pets,
                  size: 50,
                  color: Colors.white,
                ),
              ),
            );
          },
        ),

        // Image indicators
        Positioned(
          bottom: AppTheme.spacingMd,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              allImages.length,
              (index) => AnimatedContainer(
                duration: AppTheme.animationFast,
                margin:
                    const EdgeInsets.symmetric(horizontal: AppTheme.spacingXs),
                width: _currentImageIndex == index ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _currentImageIndex == index
                      ? Colors.white
                      : Colors.white.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(AppTheme.radiusRound),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContent(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppTheme.radiusXxl),
          topRight: Radius.circular(AppTheme.radiusXxl),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Pet Basic Info
          _buildBasicInfo(context),

          // Quick Stats
          _buildQuickStats(context),

          // Personality Traits
          _buildPersonalitySection(context),

          // About Section
          _buildAboutSection(context),

          // Health Information
          _buildHealthInfo(context),

          // Owner Information
          _buildOwnerInfo(context),

          // Pet Story
          _buildPetStory(context),

          // Similar Pets
          _buildSimilarPets(context),

          // Bottom padding for action buttons
          const SizedBox(height: 120),
        ],
      ),
    );
  }

  Widget _buildBasicInfo(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.pet.name,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.darkGray,
                          ),
                    ),
                    const SizedBox(height: AppTheme.spacingXs),
                    Text(
                      widget.pet.breed,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppTheme.mediumGray,
                          ),
                    ),
                  ],
                ),
              ),
              _buildGenderBadge(context),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMd),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                color: AppTheme.primaryColor,
                size: AppTheme.iconMd,
              ),
              const SizedBox(width: AppTheme.spacingSm),
              Expanded(
                child: Text(
                  '${widget.pet.location} • ${widget.pet.distance} km away',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppTheme.mediumGray,
                      ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGenderBadge(BuildContext context) {
    final isMale = widget.pet.gender.toLowerCase() == 'male';
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacingMd,
        vertical: AppTheme.spacingSm,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isMale
              ? [AppTheme.maleColor.withOpacity(0.8), AppTheme.maleColor]
              : [AppTheme.femaleColor.withOpacity(0.8), AppTheme.femaleColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusRound),
        boxShadow: [
          BoxShadow(
            color: (isMale ? AppTheme.maleColor : AppTheme.femaleColor)
                .withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isMale ? Icons.male : Icons.female,
            color: Colors.white,
            size: AppTheme.iconSm,
          ),
          const SizedBox(width: AppTheme.spacingXs),
          Text(
            widget.pet.gender,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
      padding: const EdgeInsets.all(AppTheme.spacingMd),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor.withOpacity(0.05),
            AppTheme.accentColor.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        border: Border.all(
          color: AppTheme.borderColor,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            context,
            icon: Icons.cake,
            label: 'Age',
            value: '${widget.pet.age} ${widget.pet.ageUnit}',
            color: AppTheme.primaryColor,
          ),
          _buildVerticalDivider(),
          _buildStatItem(
            context,
            icon: Icons.palette,
            label: 'Color',
            value: widget.pet.color,
            color: AppTheme.secondaryColor,
          ),
          _buildVerticalDivider(),
          _buildStatItem(
            context,
            icon: Icons.straighten,
            label: 'Size',
            value: widget.pet.size,
            color: AppTheme.accentColor,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(AppTheme.spacingSm),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: color,
            size: AppTheme.iconMd,
          ),
        ),
        const SizedBox(height: AppTheme.spacingSm),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.darkGray,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.mediumGray,
              ),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      height: 40,
      width: 1,
      color: AppTheme.borderColor,
    );
  }

  Widget _buildPersonalitySection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(AppTheme.spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppTheme.spacingSm),
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: const Icon(
                  Icons.psychology,
                  color: Colors.white,
                  size: AppTheme.iconSm,
                ),
              ),
              const SizedBox(width: AppTheme.spacingMd),
              Text(
                'Personality',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMd),
          Wrap(
            spacing: AppTheme.spacingSm,
            runSpacing: AppTheme.spacingSm,
            children: widget.pet.personalities.map((trait) {
              return _buildPersonalityChip(context, trait);
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalityChip(BuildContext context, String trait) {
    final colors = [
      AppTheme.primaryColor,
      AppTheme.secondaryColor,
      AppTheme.accentColor,
      AppTheme.successColor,
    ];
    final color = colors[trait.hashCode % colors.length];

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacingMd,
        vertical: AppTheme.spacingSm,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppTheme.radiusRound),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getPersonalityIcon(trait),
            color: color,
            size: AppTheme.iconSm,
          ),
          const SizedBox(width: AppTheme.spacingXs),
          Text(
            trait,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }

  IconData _getPersonalityIcon(String trait) {
    final iconMap = {
      'Playful': Icons.sports_soccer,
      'Friendly': Icons.emoji_emotions,
      'Energetic': Icons.flash_on,
      'Loyal': Icons.favorite,
      'Calm': Icons.spa,
      'Affectionate': Icons.volunteer_activism,
      'Quiet': Icons.volume_off,
      'Independent': Icons.person,
      'Curious': Icons.search,
      'Gentle': Icons.eco,
      'Social': Icons.groups,
      'Active': Icons.directions_run,
      'Intelligent': Icons.lightbulb,
      'Protective': Icons.shield,
      'Obedient': Icons.check_circle,
      'Lazy': Icons.bed,
    };
    return iconMap[trait] ?? Icons.star;
  }

  Widget _buildAboutSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppTheme.spacingSm),
                decoration: BoxDecoration(
                  gradient: AppTheme.accentGradient,
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: const Icon(
                  Icons.info_outline,
                  color: Colors.white,
                  size: AppTheme.iconSm,
                ),
              ),
              const SizedBox(width: AppTheme.spacingMd),
              Text(
                'About ${widget.pet.name}',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMd),
          Container(
            padding: const EdgeInsets.all(AppTheme.spacingMd),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              boxShadow: AppTheme.cardShadow,
            ),
            child: Text(
              widget.pet.description,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.darkGray,
                    height: 1.5,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHealthInfo(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(AppTheme.spacingLg),
      padding: const EdgeInsets.all(AppTheme.spacingMd),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppTheme.spacingSm),
                decoration: BoxDecoration(
                  gradient: AppTheme.secondaryGradient,
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: const Icon(
                  Icons.medical_services,
                  color: Colors.white,
                  size: AppTheme.iconSm,
                ),
              ),
              const SizedBox(width: AppTheme.spacingMd),
              Text(
                'Health Information',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMd),
          _buildHealthItem(
            context,
            icon: Icons.vaccines,
            title: 'Vaccinated',
            value: widget.pet.isVaccinated,
            color: AppTheme.successColor,
          ),
          const SizedBox(height: AppTheme.spacingMd),
          _buildHealthItem(
            context,
            icon: Icons.medical_information,
            title: 'Neutered/Spayed',
            value: widget.pet.isNeutered,
            color: AppTheme.infoColor,
          ),
          const SizedBox(height: AppTheme.spacingMd),
          _buildHealthItem(
            context,
            icon: Icons.healing,
            title: 'Health Check',
            value: true,
            color: AppTheme.primaryColor,
            subtitle: 'Last checkup: 2 weeks ago',
          ),
        ],
      ),
    );
  }

  Widget _buildHealthItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool value,
    required Color color,
    String? subtitle,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(AppTheme.spacingSm),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
          ),
          child: Icon(
            icon,
            color: color,
            size: AppTheme.iconMd,
          ),
        ),
        const SizedBox(width: AppTheme.spacingMd),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              if (subtitle != null)
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.mediumGray,
                      ),
                ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTheme.spacingMd,
            vertical: AppTheme.spacingXs,
          ),
          decoration: BoxDecoration(
            color: value
                ? AppTheme.successColor.withOpacity(0.1)
                : AppTheme.lightGray.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppTheme.radiusRound),
          ),
          child: Text(
            value ? 'Yes' : 'No',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: value ? AppTheme.successColor : AppTheme.mediumGray,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
      ],
    );
  }

  Widget _buildOwnerInfo(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
      padding: const EdgeInsets.all(AppTheme.spacingMd),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor.withOpacity(0.05),
            AppTheme.secondaryColor.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        border: Border.all(
          color: AppTheme.primaryColor.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                child: const Icon(
                  Icons.person,
                  size: 30,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(width: AppTheme.spacingMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.pet.ownerName,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: AppTheme.spacingXs),
                    Row(
                      children: [
                        Icon(
                          Icons.verified,
                          color: AppTheme.successColor,
                          size: AppTheme.iconSm,
                        ),
                        const SizedBox(width: AppTheme.spacingXs),
                        Text(
                          'Verified Owner',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppTheme.successColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacingMd,
                  vertical: AppTheme.spacingSm,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.warningColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppTheme.radiusRound),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.star,
                      color: AppTheme.warningColor,
                      size: AppTheme.iconSm,
                    ),
                    const SizedBox(width: AppTheme.spacingXs),
                    Text(
                      '${widget.pet.rating}',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: AppTheme.warningColor,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMd),
          Row(
            children: [
              Expanded(
                child: _buildContactButton(
                  context,
                  icon: Icons.call,
                  label: 'Call',
                  color: AppTheme.successColor,
                  onPressed: () {
                    // Implement call functionality
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Calling ${widget.pet.ownerName}...'),
                        backgroundColor: AppTheme.successColor,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: AppTheme.spacingMd),
              Expanded(
                child: _buildContactButton(
                  context,
                  icon: Icons.message,
                  label: 'Message',
                  color: AppTheme.primaryColor,
                  onPressed: () {
                    // Implement message functionality
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Opening chat with ${widget.pet.ownerName}...'),
                        backgroundColor: AppTheme.primaryColor,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContactButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: AppTheme.iconSm),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color, width: 1.5),
        padding: const EdgeInsets.symmetric(
          vertical: AppTheme.spacingMd,
        ),
      ),
    );
  }

  Widget _buildPetStory(BuildContext context) {
    final story = widget.pet.story.isNotEmpty
        ? widget.pet.story
        : '${widget.pet.name} has been with us for a few weeks now and has shown incredible resilience and love. '
            'Despite their past, they remain trusting and affectionate. ${widget.pet.name} loves to play and is great with other pets. '
            'They would thrive in a loving home where they can get plenty of attention and exercise. '
            'This wonderful ${widget.pet.category.toLowerCase().replaceAll("s", "")} is ready to become your new best friend!';

    return Container(
      margin: const EdgeInsets.all(AppTheme.spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppTheme.spacingSm),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.secondaryColor.withOpacity(0.8),
                      AppTheme.secondaryColor,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: const Icon(
                  Icons.auto_stories,
                  color: Colors.white,
                  size: AppTheme.iconSm,
                ),
              ),
              const SizedBox(width: AppTheme.spacingMd),
              Text(
                '${widget.pet.name}\'s Story',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMd),
          Container(
            padding: const EdgeInsets.all(AppTheme.spacingMd),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              boxShadow: AppTheme.cardShadow,
              border: Border.all(
                color: AppTheme.borderColor,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  story,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppTheme.darkGray,
                        height: 1.5,
                      ),
                ),
                const SizedBox(height: AppTheme.spacingMd),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: AppTheme.iconSm,
                      color: AppTheme.mediumGray,
                    ),
                    const SizedBox(width: AppTheme.spacingSm),
                    Text(
                      'Posted ${_getTimeAgo(widget.pet.postedDate)}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.mediumGray,
                          ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.remove_red_eye,
                      size: AppTheme.iconSm,
                      color: AppTheme.mediumGray,
                    ),
                    const SizedBox(width: AppTheme.spacingSm),
                    Text(
                      '${widget.pet.views} views',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.mediumGray,
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getTimeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 7) {
      return '${(difference.inDays / 7).floor()} weeks ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hours ago';
    } else {
      return 'Just now';
    }
  }

  Widget _buildSimilarPets(BuildContext context) {
    // Mock similar pets data
    final similarPets = [
      {
        'name': 'Buddy',
        'breed': 'Labrador',
        'image':
            'https://images.unsplash.com/photo-1587300003388-59208cc962cb?w=400&q=80'
      },
      {
        'name': 'Daisy',
        'breed': 'Poodle',
        'image':
            'https://images.unsplash.com/photo-1583511655857-d19b40a7a54e?w=400&q=80'
      },
      {
        'name': 'Rex',
        'breed': 'German Shepherd',
        'image':
            'https://images.unsplash.com/photo-1568572933382-74d440642117?w=400&q=80'
      },
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Similar Pets',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              TextButton(
                onPressed: () {
                  // Navigate to more pets
                },
                child: const Text('See All'),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMd),
          SizedBox(
            height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: similarPets.length,
              itemBuilder: (context, index) {
                final pet = similarPets[index];
                return Container(
                  width: 120,
                  margin: const EdgeInsets.only(right: AppTheme.spacingMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: CachedNetworkImage(
                            imageUrl: pet['image']!,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              color: AppTheme.lightGray.withOpacity(0.3),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppTheme.spacingSm),
                      Text(
                        pet['name']!,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        pet['breed']!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.mediumGray,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return AnimatedBuilder(
      animation: _buttonAnimationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            padding: const EdgeInsets.all(AppTheme.spacingMd),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppTheme.radiusXl),
                topRight: Radius.circular(AppTheme.radiusXl),
              ),
              boxShadow: AppTheme.bottomNavShadow,
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  if (widget.pet.adoptionFee > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.spacingMd,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Adoption Fee',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppTheme.mediumGray,
                                    ),
                          ),
                          Text(
                            '₹${widget.pet.adoptionFee}',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.primaryColor,
                                ),
                          ),
                        ],
                      ),
                    )
                  else
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.spacingMd,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppTheme.spacingSm,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              gradient: AppTheme.accentGradient,
                              borderRadius:
                                  BorderRadius.circular(AppTheme.radiusRound),
                            ),
                            child: Text(
                              'FREE',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Adoption',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(width: AppTheme.spacingMd),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        _showAdoptionDialog(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        padding: const EdgeInsets.symmetric(
                          vertical: AppTheme.spacingMd,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusMd),
                        ),
                        elevation: 4,
                        shadowColor: AppTheme.primaryColor.withOpacity(0.4),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.pets, size: AppTheme.iconMd),
                          const SizedBox(width: AppTheme.spacingSm),
                          Text(
                            'Adopt ${widget.pet.name}',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showAdoptionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.spacingSm),
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.pets,
                color: Colors.white,
                size: AppTheme.iconMd,
              ),
            ),
            const SizedBox(width: AppTheme.spacingMd),
            Expanded(
              child: Text(
                'Adopt ${widget.pet.name}',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ],
        ),
        content: Text(
          'Are you ready to give ${widget.pet.name} a loving home? By proceeding with the adoption, you agree to provide proper care and love to this pet.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Not Yet'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                      'Adoption request for ${widget.pet.name} has been sent!'),
                  backgroundColor: AppTheme.successColor,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
            ),
            child: const Text('Proceed with Adoption'),
          ),
        ],
      ),
    );
  }
}
