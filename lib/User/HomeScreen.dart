import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:math' as math;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:petadoption/User/PetDetailScreen.dart';

import 'package:petadoption/constants/theme.dart';

// Providers
final selectedCategoryProvider = StateProvider<String>((ref) => 'All');
final searchQueryProvider = StateProvider<String>((ref) => '');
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

// Models
class Pet {
  final String id;
  final String name;
  final String breed;
  final String category;
  final int age;
  final String ageUnit;
  final String gender;
  final String location;
  final double distance;
  final String imageUrl;
  final String description;
  final bool isVaccinated;
  final bool isNeutered;
  final String size;
  final String color;
  final String ownerName;
  final String ownerImage;
  final int adoptionFee;
  final double rating;
  final int views;
  final DateTime postedDate;
  final List<String> personalities;
  final List<String> additionalImages;
  final String ownerPhone;
  final String ownerEmail;
  final List<String> healthRecords;
  final String story;

  Pet({
    required this.id,
    required this.name,
    required this.breed,
    required this.category,
    required this.age,
    required this.ageUnit,
    required this.gender,
    required this.location,
    required this.distance,
    required this.imageUrl,
    required this.description,
    required this.isVaccinated,
    required this.isNeutered,
    required this.size,
    required this.color,
    required this.ownerName,
    required this.ownerImage,
    required this.adoptionFee,
    required this.rating,
    required this.views,
    required this.postedDate,
    required this.personalities,
    this.additionalImages = const [],
    this.ownerPhone = '+91 98765 43210',
    this.ownerEmail = 'owner@example.com',
    this.healthRecords = const [],
    this.story = '',
  });
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _headerController;
  late AnimationController _cardController;
  late Animation<double> _headerAnimation;
  late Animation<double> _cardAnimation;

  final ScrollController _scrollController = ScrollController();
  double _scrollOffset = 0;

  // Sample data
  final List<String> categories = [
    'All',
    'Dogs',
    'Cats',
    'Birds',
    'Fish',
    'Rabbits',
    'Others'
  ];

  final List<Pet> featuredPets = [
    Pet(
      id: '1',
      name: 'Max',
      breed: 'Golden Retriever',
      category: 'Dogs',
      age: 2,
      ageUnit: 'years',
      gender: 'Male',
      location: 'Mumbai, MH',
      distance: 2.5,
      imageUrl:
          'https://images.unsplash.com/photo-1552053831-71594a27632d?w=800&q=80',
      description:
          'Friendly and energetic golden retriever looking for a loving home.',
      isVaccinated: true,
      isNeutered: true,
      size: 'Large',
      color: 'Golden',
      ownerName: 'Sarah Johnson',
      ownerImage: 'https://i.pravatar.cc/150?img=1',
      adoptionFee: 0,
      rating: 4.8,
      views: 234,
      postedDate: DateTime.now().subtract(const Duration(days: 2)),
      personalities: ['Playful', 'Friendly', 'Energetic', 'Loyal'],
    ),
    Pet(
      id: '2',
      name: 'Luna',
      breed: 'Persian Cat',
      category: 'Cats',
      age: 1,
      ageUnit: 'year',
      gender: 'Female',
      location: 'Thane, MH',
      distance: 5.0,
      imageUrl:
          'https://images.unsplash.com/photo-1518791841217-8f162f1e1131?w=800&q=80',
      description:
          'Beautiful persian cat with silky fur. Very calm and affectionate.',
      isVaccinated: true,
      isNeutered: false,
      size: 'Medium',
      color: 'White',
      ownerName: 'Mike Chen',
      ownerImage: 'https://i.pravatar.cc/150?img=2',
      adoptionFee: 0,
      rating: 4.9,
      views: 189,
      postedDate: DateTime.now().subtract(const Duration(days: 5)),
      personalities: ['Calm', 'Affectionate', 'Quiet', 'Independent'],
    ),
    Pet(
      id: '3',
      name: 'Charlie',
      breed: 'Beagle',
      category: 'Dogs',
      age: 6,
      ageUnit: 'months',
      gender: 'Male',
      location: 'Kalyan, MH',
      distance: 0.8,
      imageUrl:
          'https://images.unsplash.com/photo-1505628346881-b72b27e84530?w=800&q=80',
      description: 'Adorable beagle puppy, very playful and great with kids.',
      isVaccinated: true,
      isNeutered: false,
      size: 'Small',
      color: 'Tricolor',
      ownerName: 'Emma Wilson',
      ownerImage: 'https://i.pravatar.cc/150?img=5',
      adoptionFee: 0,
      rating: 5.0,
      views: 456,
      postedDate: DateTime.now().subtract(const Duration(hours: 12)),
      personalities: ['Playful', 'Curious', 'Gentle', 'Social'],
    ),
    Pet(
      id: '4',
      name: 'Bella',
      breed: 'Siberian Husky',
      category: 'Dogs',
      age: 3,
      ageUnit: 'years',
      gender: 'Female',
      location: 'Navi Mumbai',
      distance: 8.2,
      imageUrl:
          'https://images.unsplash.com/photo-1547407139-3c921a66005c?w=800&q=80',
      description:
          'Beautiful husky with blue eyes, very active and needs exercise.',
      isVaccinated: true,
      isNeutered: true,
      size: 'Large',
      color: 'Black & White',
      ownerName: 'John Doe',
      ownerImage: 'https://i.pravatar.cc/150?img=3',
      adoptionFee: 0,
      rating: 4.7,
      views: 312,
      postedDate: DateTime.now().subtract(const Duration(days: 3)),
      personalities: ['Active', 'Intelligent', 'Independent'],
    ),
    Pet(
      id: '5',
      name: 'Milo',
      breed: 'British Shorthair',
      category: 'Cats',
      age: 2,
      ageUnit: 'years',
      gender: 'Male',
      location: 'Dombivli',
      distance: 3.5,
      imageUrl:
          'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?w=800&q=80',
      description: 'Calm and friendly cat, perfect for apartment living.',
      isVaccinated: true,
      isNeutered: true,
      size: 'Medium',
      color: 'Gray',
      ownerName: 'Lisa Wang',
      ownerImage: 'https://i.pravatar.cc/150?img=4',
      adoptionFee: 0,
      rating: 4.6,
      views: 178,
      postedDate: DateTime.now().subtract(const Duration(days: 1)),
      personalities: ['Calm', 'Friendly', 'Lazy'],
    ),
    Pet(
      id: '6',
      name: 'Rocky',
      breed: 'German Shepherd',
      category: 'Dogs',
      age: 4,
      ageUnit: 'years',
      gender: 'Male',
      location: 'Thane',
      distance: 6.0,
      imageUrl:
          'https://images.unsplash.com/photo-1568572933382-74d440642117?w=800&q=80',
      description: 'Well-trained guard dog, loyal and protective.',
      isVaccinated: true,
      isNeutered: true,
      size: 'Large',
      color: 'Black & Tan',
      ownerName: 'Robert Smith',
      ownerImage: 'https://i.pravatar.cc/150?img=6',
      adoptionFee: 0,
      rating: 4.9,
      views: 523,
      postedDate: DateTime.now().subtract(const Duration(days: 4)),
      personalities: ['Loyal', 'Protective', 'Intelligent', 'Obedient'],
    ),
  ];

  @override
  void initState() {
    super.initState();

    _headerController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _cardController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _headerAnimation = CurvedAnimation(
      parent: _headerController,
      curve: Curves.easeOutBack,
    );

    _cardAnimation = CurvedAnimation(
      parent: _cardController,
      curve: Curves.easeOutCubic,
    );

    _headerController.forward();
    _cardController.forward();

    _scrollController.addListener(() {
      setState(() {
        _scrollOffset = _scrollController.offset;
      });
    });
  }

  @override
  void dispose() {
    _headerController.dispose();
    _cardController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final searchQuery = ref.watch(searchQueryProvider);
    final favoritePets = ref.watch(favoritePetsProvider);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // Animated Header
            SliverToBoxAdapter(
              child: AnimatedBuilder(
                animation: _headerAnimation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, -50 * (1 - _headerAnimation.value)),
                    child: Opacity(
                      opacity: _headerAnimation.value,
                      child: _buildHeader(context),
                    ),
                  );
                },
              ),
            ),

            // Search Bar
            SliverToBoxAdapter(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: AppTheme.spacingMd),
                child: _buildSearchBar(context, ref),
              ),
            ),

            // Categories
            SliverToBoxAdapter(
              child: Container(
                height: 100,
                margin: const EdgeInsets.only(top: AppTheme.spacingLg),
                child: _buildCategories(context, ref, selectedCategory),
              ),
            ),

            // Featured Section Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacingMd),
                child: _buildSectionHeader(
                  context,
                  title: 'Featured Pets',
                  subtitle: 'Hand-picked for you',
                  icon: Icons.auto_awesome,
                  gradient: AppTheme.primaryGradient,
                  onSeeAll: () {},
                ),
              ),
            ),

            // Featured Pets Carousel
            SliverToBoxAdapter(
              child: Container(
                height: 340,
                child: _buildFeaturedPetsCarousel(context, ref, favoritePets),
              ),
            ),

            // Quick Stats
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacingMd),
                child: _buildQuickStats(context),
              ),
            ),

            // Nearby Pets Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacingMd),
                child: _buildSectionHeader(
                  context,
                  title: 'Pets Near You',
                  subtitle: 'Within 10 km radius',
                  icon: Icons.location_on,
                  gradient: AppTheme.accentGradient,
                  onSeeAll: () {},
                ),
              ),
            ),

            // Nearby Pets Grid
            SliverPadding(
              padding:
                  const EdgeInsets.symmetric(horizontal: AppTheme.spacingMd),
              sliver: _buildNearbyPetsGrid(context, ref, favoritePets),
            ),

            // Bottom spacing
            const SliverToBoxAdapter(
              child: SizedBox(height: AppTheme.spacingXxl),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good ${_getGreeting()},',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppTheme.mediumGray,
                          ),
                    ),
                    const SizedBox(height: AppTheme.spacingXs),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'Find Your New Friend! 🐾',
                        style:
                            Theme.of(context).textTheme.headlineLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                    ),
                  ],
                ),
              ),
              _buildLocationChip(context),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLocationChip(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacingMd,
        vertical: AppTheme.spacingSm,
      ),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(AppTheme.radiusRound),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.location_on,
            color: Colors.white,
            size: AppTheme.iconSm,
          ),
          const SizedBox(width: AppTheme.spacingXs),
          Text(
            'Kalyan, MH',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Colors.white,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: AppTheme.cardShadow,
      ),
      child: TextField(
        onChanged: (value) =>
            ref.read(searchQueryProvider.notifier).state = value,
        decoration: InputDecoration(
          hintText: 'Search for pets, breeds...',
          prefixIcon: const Icon(Icons.search, color: AppTheme.mediumGray),
          suffixIcon: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
            child: const Icon(Icons.tune, color: Colors.white, size: 20),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppTheme.spacingMd,
            vertical: AppTheme.spacingMd,
          ),
        ),
      ),
    );
  }

  Widget _buildCategories(
      BuildContext context, WidgetRef ref, String selectedCategory) {
    final categoryIcons = {
      'All': Icons.apps,
      'Dogs': Icons.pets,
      'Cats': Icons.cruelty_free,
      'Birds': Icons.flutter_dash,
      'Fish': Icons.water,
      'Rabbits': Icons.cruelty_free,
      'Others': Icons.more_horiz,
    };

    final categoryColors = {
      'All': AppTheme.primaryColor,
      'Dogs': AppTheme.dogColor,
      'Cats': AppTheme.catColor,
      'Birds': AppTheme.birdColor,
      'Fish': AppTheme.fishColor,
      'Rabbits': AppTheme.rabbitColor,
      'Others': AppTheme.otherColor,
    };

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingMd),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        final isSelected = category == selectedCategory;

        return AnimatedContainer(
          duration: AppTheme.animationFast,
          margin: const EdgeInsets.only(right: AppTheme.spacingMd),
          child: InkWell(
            onTap: () =>
                ref.read(selectedCategoryProvider.notifier).state = category,
            borderRadius: BorderRadius.circular(AppTheme.radiusLg),
            child: AnimatedContainer(
              duration: AppTheme.animationNormal,
              width: 75,
              padding: const EdgeInsets.all(AppTheme.spacingSm),
              decoration: BoxDecoration(
                color: isSelected
                    ? categoryColors[category]!.withOpacity(0.1)
                    : Colors.white,
                borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                border: Border.all(
                  color: isSelected
                      ? categoryColors[category]!
                      : AppTheme.borderColor,
                  width: isSelected ? 2 : 1,
                ),
                boxShadow: isSelected ? AppTheme.cardShadow : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppTheme.spacingSm),
                    decoration: BoxDecoration(
                      color: categoryColors[category]!.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                    ),
                    child: Icon(
                      categoryIcons[category],
                      color: categoryColors[category],
                      size: AppTheme.iconMd,
                    ),
                  ),
                  const SizedBox(height: AppTheme.spacingXs),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      category,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: isSelected
                                ? categoryColors[category]
                                : AppTheme.mediumGray,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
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

  Widget _buildSectionHeader(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Gradient gradient,
    required VoidCallback onSeeAll,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppTheme.spacingSm),
                decoration: BoxDecoration(
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: AppTheme.iconSm,
                ),
              ),
              const SizedBox(width: AppTheme.spacingMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                    ),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.mediumGray,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: onSeeAll,
          child: const Text('See All'),
        ),
      ],
    );
  }

  Widget _buildFeaturedPetCard(
      BuildContext context, WidgetRef ref, Pet pet, bool isFavorite) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                PetDetailScreen(pet: pet),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOutCubic;

              var tween = Tween(begin: begin, end: end).chain(
                CurveTween(curve: curve),
              );

              return SlideTransition(
                position: animation.drive(tween),
                child: child,
              );
            },
            transitionDuration: const Duration(milliseconds: 300),
          ),
        );
      },
      child: Container(
        width: 260,
        margin: const EdgeInsets.only(
            right: AppTheme.spacingMd, bottom: AppTheme.spacingSm),
        child: Stack(
          children: [
            // Main Card
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppTheme.radiusXl),
                boxShadow: AppTheme.elevatedShadow,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(AppTheme.radiusXl),
                          topRight: Radius.circular(AppTheme.radiusXl),
                        ),
                        child: Container(
                          height: 160,
                          width: double.infinity,
                          child: CachedNetworkImage(
                            imageUrl: pet.imageUrl,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              decoration: BoxDecoration(
                                gradient: AppTheme.primaryGradient,
                              ),
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: Colors.white.withOpacity(0.5),
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                            errorWidget: (context, url, error) => Container(
                              decoration: BoxDecoration(
                                gradient: AppTheme.primaryGradient,
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.pets,
                                  size: 50,
                                  color: Colors.white.withOpacity(0.7),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Top badges
                      Positioned(
                        top: AppTheme.spacingMd,
                        left: AppTheme.spacingMd,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppTheme.spacingSm,
                            vertical: AppTheme.spacingXs,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            borderRadius:
                                BorderRadius.circular(AppTheme.radiusRound),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.star,
                                color: AppTheme.warningColor,
                                size: AppTheme.iconXs,
                              ),
                              const SizedBox(width: AppTheme.spacingXs),
                              Text(
                                pet.rating.toString(),
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Favorite button
                      Positioned(
                        top: AppTheme.spacingMd,
                        right: AppTheme.spacingMd,
                        child: _buildFavoriteButton(ref, pet.id, isFavorite),
                      ),
                    ],
                  ),

                  // Content
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(AppTheme.spacingMd),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  pet.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              _buildGenderChip(context, pet.gender),
                            ],
                          ),
                          const SizedBox(height: AppTheme.spacingXs),
                          Text(
                            '${pet.breed} • ${pet.age} ${pet.ageUnit}',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppTheme.mediumGray,
                                ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: AppTheme.spacingSm),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                color: AppTheme.mediumGray,
                                size: AppTheme.iconSm,
                              ),
                              const SizedBox(width: AppTheme.spacingXs),
                              Expanded(
                                child: Text(
                                  '${pet.distance} km • ${pet.location}',
                                  style: Theme.of(context).textTheme.bodySmall,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppTheme.spacingSm),

                          // Personality chips
                          Wrap(
                            spacing: AppTheme.spacingXs,
                            runSpacing: AppTheme.spacingXs,
                            children: pet.personalities.take(3).map((trait) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppTheme.spacingSm,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(
                                      AppTheme.radiusRound),
                                ),
                                child: Text(
                                  trait,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(
                                        color: AppTheme.primaryColor,
                                        fontSize: 10,
                                      ),
                                ),
                              );
                            }).toList(),
                          ),

                          const Spacer(),

                          // Owner info
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 14,
                                backgroundColor:
                                    AppTheme.primaryColor.withOpacity(0.2),
                                child: const Icon(
                                  Icons.person,
                                  size: 14,
                                  color: AppTheme.primaryColor,
                                ),
                              ),
                              const SizedBox(width: AppTheme.spacingSm),
                              Expanded(
                                child: Text(
                                  pet.ownerName,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        fontSize: 11,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppTheme.spacingSm,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  gradient: AppTheme.primaryGradient,
                                  borderRadius:
                                      BorderRadius.circular(AppTheme.radiusSm),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.remove_red_eye,
                                      color: Colors.white,
                                      size: 10,
                                    ),
                                    const SizedBox(width: 2),
                                    Text(
                                      '${pet.views}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                            color: Colors.white,
                                            fontSize: 10,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Adoption fee badge
            if (pet.adoptionFee == 0)
              Positioned(
                right: AppTheme.spacingMd,
                top: 140,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.spacingMd,
                    vertical: AppTheme.spacingSm,
                  ),
                  decoration: BoxDecoration(
                    gradient: AppTheme.accentGradient,
                    borderRadius: BorderRadius.circular(AppTheme.radiusRound),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.accentColor.withOpacity(0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    'FREE',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridPetCard(
      BuildContext context, WidgetRef ref, Pet pet, bool isFavorite) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                PetDetailScreen(pet: pet),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(0.0, 1.0);
              const end = Offset.zero;
              const curve = Curves.easeInOutCubic;

              var tween = Tween(begin: begin, end: end).chain(
                CurveTween(curve: curve),
              );

              return SlideTransition(
                position: animation.drive(tween),
                child: child,
              );
            },
            transitionDuration: const Duration(milliseconds: 300),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
          boxShadow: AppTheme.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(AppTheme.radiusLg),
                      topRight: Radius.circular(AppTheme.radiusLg),
                    ),
                    child: Container(
                      width: double.infinity,
                      child: CachedNetworkImage(
                        imageUrl: pet.imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppTheme.primaryColor.withOpacity(0.3),
                                AppTheme.accentColor.withOpacity(0.3),
                              ],
                            ),
                          ),
                          child: Center(
                            child: CircularProgressIndicator(
                              color: Colors.white.withOpacity(0.5),
                              strokeWidth: 2,
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppTheme.primaryColor.withOpacity(0.3),
                                AppTheme.accentColor.withOpacity(0.3),
                              ],
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.pets,
                              size: 35,
                              color: Colors.white.withOpacity(0.8),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Favorite button
                  Positioned(
                    top: AppTheme.spacingSm,
                    right: AppTheme.spacingSm,
                    child: GestureDetector(
                      onTap: () => ref
                          .read(favoritePetsProvider.notifier)
                          .toggleFavorite(pet.id),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite
                              ? AppTheme.secondaryColor
                              : AppTheme.mediumGray,
                          size: 16,
                        ),
                      ),
                    ),
                  ),

                  // Distance badge
                  Positioned(
                    bottom: AppTheme.spacingSm,
                    left: AppTheme.spacingSm,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.spacingSm,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius:
                            BorderRadius.circular(AppTheme.radiusRound),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 10,
                            color: AppTheme.primaryColor,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            '${pet.distance} km',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacingSm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            pet.name,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        _buildMiniGenderIcon(pet.gender),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      pet.breed,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.mediumGray,
                            fontSize: 11,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Flexible(
                          child: _buildMiniInfoChip(
                            context,
                            '${pet.age}${pet.ageUnit[0]}',
                            AppTheme.primaryColor,
                          ),
                        ),
                        const SizedBox(width: AppTheme.spacingXs),
                        Flexible(
                          child: _buildMiniInfoChip(
                            context,
                            pet.size,
                            AppTheme.accentColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedPetsCarousel(
      BuildContext context, WidgetRef ref, Set<String> favoritePets) {
    return AnimatedBuilder(
      animation: _cardAnimation,
      builder: (context, child) {
        return ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingMd),
          itemCount: featuredPets.length,
          itemBuilder: (context, index) {
            final pet = featuredPets[index];
            final isFavorite = favoritePets.contains(pet.id);

            return Transform.translate(
              offset: Offset(0, 50 * (1 - _cardAnimation.value)),
              child: Opacity(
                opacity: _cardAnimation.value,
                child: _buildFeaturedPetCard(context, ref, pet, isFavorite),
              ),
            );
          },
        );
      },
    );
  }

  // Widget _buildFeaturedPetCard(
  //     BuildContext context, WidgetRef ref, Pet pet, bool isFavorite) {
  //   return Container(
  //     width: 260,
  //     margin: const EdgeInsets.only(
  //         right: AppTheme.spacingMd, bottom: AppTheme.spacingSm),
  //     child: Stack(
  //       children: [
  //         // Main Card
  //         Container(
  //           decoration: BoxDecoration(
  //             color: Colors.white,
  //             borderRadius: BorderRadius.circular(AppTheme.radiusXl),
  //             boxShadow: AppTheme.elevatedShadow,
  //           ),
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               // Image
  //               Stack(
  //                 children: [
  //                   ClipRRect(
  //                     borderRadius: const BorderRadius.only(
  //                       topLeft: Radius.circular(AppTheme.radiusXl),
  //                       topRight: Radius.circular(AppTheme.radiusXl),
  //                     ),
  //                     child: Container(
  //                       height: 160,
  //                       width: double.infinity,
  //                       child: CachedNetworkImage(
  //                         imageUrl: pet.imageUrl,
  //                         fit: BoxFit.cover,
  //                         placeholder: (context, url) => Container(
  //                           decoration: BoxDecoration(
  //                             gradient: AppTheme.primaryGradient,
  //                           ),
  //                           child: Center(
  //                             child: CircularProgressIndicator(
  //                               color: Colors.white.withOpacity(0.5),
  //                               strokeWidth: 2,
  //                             ),
  //                           ),
  //                         ),
  //                         errorWidget: (context, url, error) => Container(
  //                           decoration: BoxDecoration(
  //                             gradient: AppTheme.primaryGradient,
  //                           ),
  //                           child: Center(
  //                             child: Icon(
  //                               Icons.pets,
  //                               size: 50,
  //                               color: Colors.white.withOpacity(0.7),
  //                             ),
  //                           ),
  //                         ),
  //                       ),
  //                     ),
  //                   ),

  //                   // Top badges
  //                   Positioned(
  //                     top: AppTheme.spacingMd,
  //                     left: AppTheme.spacingMd,
  //                     child: Container(
  //                       padding: const EdgeInsets.symmetric(
  //                         horizontal: AppTheme.spacingSm,
  //                         vertical: AppTheme.spacingXs,
  //                       ),
  //                       decoration: BoxDecoration(
  //                         color: Colors.white.withOpacity(0.9),
  //                         borderRadius:
  //                             BorderRadius.circular(AppTheme.radiusRound),
  //                       ),
  //                       child: Row(
  //                         mainAxisSize: MainAxisSize.min,
  //                         children: [
  //                           Icon(
  //                             Icons.star,
  //                             color: AppTheme.warningColor,
  //                             size: AppTheme.iconXs,
  //                           ),
  //                           const SizedBox(width: AppTheme.spacingXs),
  //                           Text(
  //                             pet.rating.toString(),
  //                             style: Theme.of(context)
  //                                 .textTheme
  //                                 .labelSmall
  //                                 ?.copyWith(
  //                                   fontWeight: FontWeight.bold,
  //                                 ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ),

  //                   // Favorite button
  //                   Positioned(
  //                     top: AppTheme.spacingMd,
  //                     right: AppTheme.spacingMd,
  //                     child: _buildFavoriteButton(ref, pet.id, isFavorite),
  //                   ),
  //                 ],
  //               ),

  //               // Content
  //               Expanded(
  //                 child: Padding(
  //                   padding: const EdgeInsets.all(AppTheme.spacingMd),
  //                   child: Column(
  //                     crossAxisAlignment: CrossAxisAlignment.start,
  //                     mainAxisSize: MainAxisSize.min,
  //                     children: [
  //                       Row(
  //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                         children: [
  //                           Expanded(
  //                             child: Text(
  //                               pet.name,
  //                               style: Theme.of(context)
  //                                   .textTheme
  //                                   .headlineSmall
  //                                   ?.copyWith(
  //                                     fontWeight: FontWeight.bold,
  //                                   ),
  //                               overflow: TextOverflow.ellipsis,
  //                             ),
  //                           ),
  //                           _buildGenderChip(context, pet.gender),
  //                         ],
  //                       ),
  //                       const SizedBox(height: AppTheme.spacingXs),
  //                       Text(
  //                         '${pet.breed} • ${pet.age} ${pet.ageUnit}',
  //                         style:
  //                             Theme.of(context).textTheme.bodyMedium?.copyWith(
  //                                   color: AppTheme.mediumGray,
  //                                 ),
  //                         overflow: TextOverflow.ellipsis,
  //                       ),
  //                       const SizedBox(height: AppTheme.spacingSm),
  //                       Row(
  //                         children: [
  //                           Icon(
  //                             Icons.location_on_outlined,
  //                             color: AppTheme.mediumGray,
  //                             size: AppTheme.iconSm,
  //                           ),
  //                           const SizedBox(width: AppTheme.spacingXs),
  //                           Expanded(
  //                             child: Text(
  //                               '${pet.distance} km • ${pet.location}',
  //                               style: Theme.of(context).textTheme.bodySmall,
  //                               overflow: TextOverflow.ellipsis,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                       const SizedBox(height: AppTheme.spacingSm),

  //                       // Personality chips
  //                       Wrap(
  //                         spacing: AppTheme.spacingXs,
  //                         runSpacing: AppTheme.spacingXs,
  //                         children: pet.personalities.take(3).map((trait) {
  //                           return Container(
  //                             padding: const EdgeInsets.symmetric(
  //                               horizontal: AppTheme.spacingSm,
  //                               vertical: 2,
  //                             ),
  //                             decoration: BoxDecoration(
  //                               color: AppTheme.primaryColor.withOpacity(0.1),
  //                               borderRadius:
  //                                   BorderRadius.circular(AppTheme.radiusRound),
  //                             ),
  //                             child: Text(
  //                               trait,
  //                               style: Theme.of(context)
  //                                   .textTheme
  //                                   .labelSmall
  //                                   ?.copyWith(
  //                                     color: AppTheme.primaryColor,
  //                                     fontSize: 10,
  //                                   ),
  //                             ),
  //                           );
  //                         }).toList(),
  //                       ),

  //                       const Spacer(),

  //                       // Owner info
  //                       Row(
  //                         children: [
  //                           CircleAvatar(
  //                             radius: 14,
  //                             backgroundColor:
  //                                 AppTheme.primaryColor.withOpacity(0.2),
  //                             child: const Icon(
  //                               Icons.person,
  //                               size: 14,
  //                               color: AppTheme.primaryColor,
  //                             ),
  //                           ),
  //                           const SizedBox(width: AppTheme.spacingSm),
  //                           Expanded(
  //                             child: Text(
  //                               pet.ownerName,
  //                               style: Theme.of(context)
  //                                   .textTheme
  //                                   .bodySmall
  //                                   ?.copyWith(
  //                                     fontSize: 11,
  //                                   ),
  //                               overflow: TextOverflow.ellipsis,
  //                             ),
  //                           ),
  //                           Container(
  //                             padding: const EdgeInsets.symmetric(
  //                               horizontal: AppTheme.spacingSm,
  //                               vertical: 2,
  //                             ),
  //                             decoration: BoxDecoration(
  //                               gradient: AppTheme.primaryGradient,
  //                               borderRadius:
  //                                   BorderRadius.circular(AppTheme.radiusSm),
  //                             ),
  //                             child: Row(
  //                               mainAxisSize: MainAxisSize.min,
  //                               children: [
  //                                 const Icon(
  //                                   Icons.remove_red_eye,
  //                                   color: Colors.white,
  //                                   size: 10,
  //                                 ),
  //                                 const SizedBox(width: 2),
  //                                 Text(
  //                                   '${pet.views}',
  //                                   style: Theme.of(context)
  //                                       .textTheme
  //                                       .labelSmall
  //                                       ?.copyWith(
  //                                         color: Colors.white,
  //                                         fontSize: 10,
  //                                       ),
  //                                 ),
  //                               ],
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),

  //         // Adoption fee badge
  //         if (pet.adoptionFee == 0)
  //           Positioned(
  //             right: AppTheme.spacingMd,
  //             top: 140,
  //             child: Container(
  //               padding: const EdgeInsets.symmetric(
  //                 horizontal: AppTheme.spacingMd,
  //                 vertical: AppTheme.spacingSm,
  //               ),
  //               decoration: BoxDecoration(
  //                 gradient: AppTheme.accentGradient,
  //                 borderRadius: BorderRadius.circular(AppTheme.radiusRound),
  //                 boxShadow: [
  //                   BoxShadow(
  //                     color: AppTheme.accentColor.withOpacity(0.4),
  //                     blurRadius: 8,
  //                     offset: const Offset(0, 2),
  //                   ),
  //                 ],
  //               ),
  //               child: Text(
  //                 'FREE',
  //                 style: Theme.of(context).textTheme.labelMedium?.copyWith(
  //                       color: Colors.white,
  //                       fontWeight: FontWeight.bold,
  //                     ),
  //               ),
  //             ),
  //           ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildFavoriteButton(WidgetRef ref, String petId, bool isFavorite) {
    return GestureDetector(
      onTap: () =>
          ref.read(favoritePetsProvider.notifier).toggleFavorite(petId),
      child: AnimatedContainer(
        duration: AppTheme.animationFast,
        padding: const EdgeInsets.all(AppTheme.spacingSm),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
            ),
          ],
        ),
        child: AnimatedSwitcher(
          duration: AppTheme.animationFast,
          child: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            key: ValueKey(isFavorite),
            color: isFavorite ? AppTheme.secondaryColor : AppTheme.mediumGray,
            size: AppTheme.iconMd,
          ),
        ),
      ),
    );
  }

  Widget _buildGenderChip(BuildContext context, String gender) {
    final isMale = gender.toLowerCase() == 'male';
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacingSm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: (isMale ? AppTheme.maleColor : AppTheme.femaleColor)
            .withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppTheme.radiusRound),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isMale ? Icons.male : Icons.female,
            color: isMale ? AppTheme.maleColor : AppTheme.femaleColor,
            size: AppTheme.iconXs,
          ),
          const SizedBox(width: 2),
          Text(
            gender,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: isMale ? AppTheme.maleColor : AppTheme.femaleColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 10,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats(BuildContext context) {
    return Container(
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
          color: AppTheme.primaryColor.withOpacity(0.1),
        ),
      ),
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '🎉 Help Us Reach Our Goal!',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          const SizedBox(height: AppTheme.spacingMd),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Flexible(
                child: _buildStatItem(
                  context,
                  icon: Icons.pets,
                  value: '2,347',
                  label: 'Pets Adopted',
                  color: AppTheme.primaryColor,
                ),
              ),
              Flexible(
                child: _buildStatItem(
                  context,
                  icon: Icons.favorite,
                  value: '5,892',
                  label: 'Lives Saved',
                  color: AppTheme.secondaryColor,
                ),
              ),
              Flexible(
                child: _buildStatItem(
                  context,
                  icon: Icons.people,
                  value: '1,234',
                  label: 'Happy Families',
                  color: AppTheme.accentColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context, {
    required IconData icon,
    required String value,
    required String label,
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
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
          ),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.mediumGray,
                  fontSize: 10,
                ),
          ),
        ),
      ],
    );
  }

  Widget _buildNearbyPetsGrid(
      BuildContext context, WidgetRef ref, Set<String> favoritePets) {
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: AppTheme.spacingMd,
        mainAxisSpacing: AppTheme.spacingMd,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final pet = featuredPets[index % featuredPets.length];
          final isFavorite = favoritePets.contains(pet.id);

          return _buildGridPetCard(context, ref, pet, isFavorite);
        },
        childCount: 6,
      ),
    );
  }

  // Widget _buildGridPetCard(
  //     BuildContext context, WidgetRef ref, Pet pet, bool isFavorite) {
  //   return Container(
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(AppTheme.radiusLg),
  //       boxShadow: AppTheme.cardShadow,
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         // Image
  //         Expanded(
  //           flex: 3,
  //           child: Stack(
  //             children: [
  //               ClipRRect(
  //                 borderRadius: const BorderRadius.only(
  //                   topLeft: Radius.circular(AppTheme.radiusLg),
  //                   topRight: Radius.circular(AppTheme.radiusLg),
  //                 ),
  //                 child: Container(
  //                   width: double.infinity,
  //                   child: CachedNetworkImage(
  //                     imageUrl: pet.imageUrl,
  //                     fit: BoxFit.cover,
  //                     placeholder: (context, url) => Container(
  //                       decoration: BoxDecoration(
  //                         gradient: LinearGradient(
  //                           colors: [
  //                             AppTheme.primaryColor.withOpacity(0.3),
  //                             AppTheme.accentColor.withOpacity(0.3),
  //                           ],
  //                         ),
  //                       ),
  //                       child: Center(
  //                         child: CircularProgressIndicator(
  //                           color: Colors.white.withOpacity(0.5),
  //                           strokeWidth: 2,
  //                         ),
  //                       ),
  //                     ),
  //                     errorWidget: (context, url, error) => Container(
  //                       decoration: BoxDecoration(
  //                         gradient: LinearGradient(
  //                           colors: [
  //                             AppTheme.primaryColor.withOpacity(0.3),
  //                             AppTheme.accentColor.withOpacity(0.3),
  //                           ],
  //                         ),
  //                       ),
  //                       child: Center(
  //                         child: Icon(
  //                           Icons.pets,
  //                           size: 35,
  //                           color: Colors.white.withOpacity(0.8),
  //                         ),
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //               ),

  //               // Favorite button
  //               Positioned(
  //                 top: AppTheme.spacingSm,
  //                 right: AppTheme.spacingSm,
  //                 child: GestureDetector(
  //                   onTap: () => ref
  //                       .read(favoritePetsProvider.notifier)
  //                       .toggleFavorite(pet.id),
  //                   child: Container(
  //                     padding: const EdgeInsets.all(6),
  //                     decoration: BoxDecoration(
  //                       color: Colors.white.withOpacity(0.9),
  //                       shape: BoxShape.circle,
  //                     ),
  //                     child: Icon(
  //                       isFavorite ? Icons.favorite : Icons.favorite_border,
  //                       color: isFavorite
  //                           ? AppTheme.secondaryColor
  //                           : AppTheme.mediumGray,
  //                       size: 16,
  //                     ),
  //                   ),
  //                 ),
  //               ),

  //               // Distance badge
  //               Positioned(
  //                 bottom: AppTheme.spacingSm,
  //                 left: AppTheme.spacingSm,
  //                 child: Container(
  //                   padding: const EdgeInsets.symmetric(
  //                     horizontal: AppTheme.spacingSm,
  //                     vertical: 2,
  //                   ),
  //                   decoration: BoxDecoration(
  //                     color: Colors.white.withOpacity(0.9),
  //                     borderRadius: BorderRadius.circular(AppTheme.radiusRound),
  //                   ),
  //                   child: Row(
  //                     mainAxisSize: MainAxisSize.min,
  //                     children: [
  //                       const Icon(
  //                         Icons.location_on,
  //                         size: 10,
  //                         color: AppTheme.primaryColor,
  //                       ),
  //                       const SizedBox(width: 2),
  //                       Text(
  //                         '${pet.distance} km',
  //                         style:
  //                             Theme.of(context).textTheme.labelSmall?.copyWith(
  //                                   fontWeight: FontWeight.bold,
  //                                   fontSize: 10,
  //                                 ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),

  //         // Content
  //         Expanded(
  //           flex: 2,
  //           child: Padding(
  //             padding: const EdgeInsets.all(AppTheme.spacingSm),
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 Row(
  //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     Expanded(
  //                       child: Text(
  //                         pet.name,
  //                         style:
  //                             Theme.of(context).textTheme.titleMedium?.copyWith(
  //                                   fontWeight: FontWeight.bold,
  //                                 ),
  //                         overflow: TextOverflow.ellipsis,
  //                       ),
  //                     ),
  //                     _buildMiniGenderIcon(pet.gender),
  //                   ],
  //                 ),
  //                 const SizedBox(height: 2),
  //                 Text(
  //                   pet.breed,
  //                   style: Theme.of(context).textTheme.bodySmall?.copyWith(
  //                         color: AppTheme.mediumGray,
  //                         fontSize: 11,
  //                       ),
  //                   overflow: TextOverflow.ellipsis,
  //                 ),
  //                 const Spacer(),
  //                 Row(
  //                   children: [
  //                     Flexible(
  //                       child: _buildMiniInfoChip(
  //                         context,
  //                         '${pet.age}${pet.ageUnit[0]}',
  //                         AppTheme.primaryColor,
  //                       ),
  //                     ),
  //                     const SizedBox(width: AppTheme.spacingXs),
  //                     Flexible(
  //                       child: _buildMiniInfoChip(
  //                         context,
  //                         pet.size,
  //                         AppTheme.accentColor,
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildMiniGenderIcon(String gender) {
    final isMale = gender.toLowerCase() == 'male';
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: (isMale ? AppTheme.maleColor : AppTheme.femaleColor)
            .withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(
        isMale ? Icons.male : Icons.female,
        color: isMale ? AppTheme.maleColor : AppTheme.femaleColor,
        size: 12,
      ),
    );
  }

  Widget _buildMiniInfoChip(BuildContext context, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 6,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppTheme.radiusRound),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          text,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: color,
                fontSize: 9,
              ),
        ),
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Morning';
    if (hour < 17) return 'Afternoon';
    return 'Evening';
  }
}
