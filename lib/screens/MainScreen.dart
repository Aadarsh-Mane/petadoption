import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:petadoption/User/HomeScreen.dart';
import 'package:petadoption/constants/theme.dart';
// Import your screens here

// Navigation state provider
final selectedIndexProvider = StateProvider<int>((ref) => 0);

// Drawer state provider
final drawerControllerProvider = Provider<GlobalKey<ScaffoldState>>((ref) {
  return GlobalKey<ScaffoldState>();
});

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(selectedIndexProvider);
    final scaffoldKey = ref.watch(drawerControllerProvider);

    // Define screens for each navigation index
    final List<Widget> screens = [
      const HomeScreen(), // Home screen at index 0
      _buildPlaceholderScreen(context, ref, 'Explore', Icons.explore_rounded,
          AppTheme.accentGradient), // Explore screen placeholder
      _buildPlaceholderScreen(
          context,
          ref,
          'Messages',
          Icons.chat_bubble_rounded,
          AppTheme.secondaryGradient), // Messages screen placeholder
      // _buildPlaceholderScreen(context, ref,
      //     context,
      //     'Profile',
      //     Icons.person_rounded,
      //     LinearGradient(
      //       colors: [AppTheme.primaryColor, AppTheme.accentColor],
      //       begin: Alignment.topLeft,
      //       end: Alignment.bottomRight,
      //     )), // Profile screen placeholder
    ];

    // Determine if we should show the app bar based on selected index
    final bool showAppBar = selectedIndex !=
        0; // Hide app bar for HomeScreen as it has its own header

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: AppTheme.backgroundColor,

      // Conditional App Bar
      appBar: showAppBar
          ? AppBar(
              backgroundColor: AppTheme.surfaceColor,
              elevation: 0,
              leading: IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  ),
                  child: const Icon(
                    Icons.menu_rounded,
                    color: AppTheme.primaryColor,
                    size: AppTheme.iconMd,
                  ),
                ),
                onPressed: () {
                  scaffoldKey.currentState?.openDrawer();
                },
              ),
              title: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGradient,
                      borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                    ),
                    child: const Icon(
                      Icons.pets,
                      color: Colors.white,
                      size: AppTheme.iconSm,
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacingSm),
                  Text(
                    'PawAdopt',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: AppTheme.darkGray,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
              centerTitle: true,
              actions: [
                Stack(
                  children: [
                    IconButton(
                      icon: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.backgroundColor,
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusMd),
                        ),
                        child: const Icon(
                          Icons.notifications_outlined,
                          color: AppTheme.darkGray,
                          size: AppTheme.iconMd,
                        ),
                      ),
                      onPressed: () {
                        // Handle notifications
                        _navigateToNotifications(context);
                      },
                    ),
                    Positioned(
                      right: 12,
                      top: 12,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: AppTheme.secondaryColor,
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusRound),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            )
          : null,

      // Drawer (Sidebar)
      drawer: _buildDrawer(context, ref),

      // Body - Now shows actual screens
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),

      // Bottom Navigation
      bottomNavigationBar: _buildBottomNav(context, ref, selectedIndex),
    );
  }

  // Placeholder screen for unimplemented tabs
  Widget _buildPlaceholderScreen(BuildContext context, WidgetRef ref,
      String title, IconData icon, Gradient gradient) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.spacingXl),
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
                boxShadow: AppTheme.elevatedShadow,
              ),
              child: Icon(
                icon,
                size: AppTheme.iconXl * 1.5,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: AppTheme.spacingLg),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: AppTheme.spacingSm),
            Text(
              'Coming Soon',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.mediumGray,
                  ),
            ),
            const SizedBox(height: AppTheme.spacingXl),
            ElevatedButton.icon(
              onPressed: () {
                // Navigate back to home
                ref.read(selectedIndexProvider.notifier).state =
                    0; // Navigate back to home
              },
              icon: const Icon(Icons.home),
              label: const Text('Go to Home'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacingLg,
                  vertical: AppTheme.spacingMd,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context, WidgetRef ref) {
    return Drawer(
      backgroundColor: AppTheme.surfaceColor,
      child: Column(
        children: [
          // Drawer Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(
              top: AppTheme.spacingXxl,
              bottom: AppTheme.spacingLg,
              left: AppTheme.spacingMd,
              right: AppTheme.spacingMd,
            ),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppTheme.radiusRound),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.5),
                      width: 3,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppTheme.radiusRound),
                    child: Container(
                      color: AppTheme.backgroundColor,
                      child: const Icon(
                        Icons.person,
                        size: AppTheme.iconXl,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppTheme.spacingMd),
                Text(
                  'John Doe',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: AppTheme.spacingXs),
                Text(
                  'john.doe@example.com',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withOpacity(0.9),
                      ),
                ),
              ],
            ),
          ),

          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: AppTheme.spacingSm),
              children: [
                _buildDrawerItem(
                  context: context,
                  icon: Icons.person_outline,
                  title: 'My Profile',
                  onTap: () {
                    Navigator.pop(context);
                    ref.read(selectedIndexProvider.notifier).state =
                        3; // Navigate to Profile tab
                  },
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.favorite_outline,
                  title: 'Saved Pets',
                  onTap: () {
                    Navigator.pop(context);
                    _navigateToSavedPets(context);
                  },
                  badge: '5',
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.history,
                  title: 'Adoption History',
                  onTap: () {
                    Navigator.pop(context);
                    _navigateToAdoptionHistory(context);
                  },
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.volunteer_activism_outlined,
                  title: 'Donate',
                  onTap: () {
                    Navigator.pop(context);
                    _navigateToDonate(context);
                  },
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppTheme.spacingMd,
                    vertical: AppTheme.spacingSm,
                  ),
                  child: Divider(color: AppTheme.dividerColor),
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.settings_outlined,
                  title: 'Settings',
                  onTap: () {
                    Navigator.pop(context);
                    _navigateToSettings(context);
                  },
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.help_outline,
                  title: 'Help & Support',
                  onTap: () {
                    Navigator.pop(context);
                    _navigateToHelp(context);
                  },
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.info_outline,
                  title: 'About Us',
                  onTap: () {
                    Navigator.pop(context);
                    _navigateToAbout(context);
                  },
                ),
              ],
            ),
          ),

          // Logout Button
          Container(
            padding: const EdgeInsets.all(AppTheme.spacingMd),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              border: Border(
                top: BorderSide(
                  color: AppTheme.dividerColor,
                  width: 1,
                ),
              ),
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  _handleLogout(context);
                },
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Logout'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.errorColor.withOpacity(0.1),
                  foregroundColor: AppTheme.errorColor,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    vertical: AppTheme.spacingMd,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    String? badge,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(AppTheme.spacingSm),
        decoration: BoxDecoration(
          color: AppTheme.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        ),
        child: Icon(
          icon,
          color: AppTheme.primaryColor,
          size: AppTheme.iconMd,
        ),
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      trailing: badge != null
          ? Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacingSm,
                vertical: AppTheme.spacingXs,
              ),
              decoration: BoxDecoration(
                color: AppTheme.secondaryColor,
                borderRadius: BorderRadius.circular(AppTheme.radiusRound),
              ),
              child: Text(
                badge,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            )
          : Icon(
              Icons.chevron_right,
              color: AppTheme.lightGray,
            ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacingMd,
        vertical: AppTheme.spacingXs,
      ),
    );
  }

  Widget _buildBottomNav(
      BuildContext context, WidgetRef ref, int selectedIndex) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        boxShadow: AppTheme.bottomNavShadow,
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTheme.spacingSm,
            vertical: AppTheme.spacingSm,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context: context,
                ref: ref,
                icon: Icons.home_rounded,
                label: 'Home',
                index: 0,
                isSelected: selectedIndex == 0,
              ),
              _buildNavItem(
                context: context,
                ref: ref,
                icon: Icons.explore_rounded,
                label: 'Explore',
                index: 1,
                isSelected: selectedIndex == 1,
              ),
              _buildAddButton(context),
              _buildNavItem(
                context: context,
                ref: ref,
                icon: Icons.chat_bubble_rounded,
                label: 'Messages',
                index: 2,
                isSelected: selectedIndex == 2,
              ),
              _buildNavItem(
                context: context,
                ref: ref,
                icon: Icons.person_rounded,
                label: 'Profile',
                index: 3,
                isSelected: selectedIndex == 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required WidgetRef ref,
    required IconData icon,
    required String label,
    required int index,
    required bool isSelected,
  }) {
    return InkWell(
      onTap: () {
        ref.read(selectedIndexProvider.notifier).state = index;
      },
      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.spacingMd,
          vertical: AppTheme.spacingSm,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: AppTheme.animationFast,
              padding: const EdgeInsets.all(AppTheme.spacingSm),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.primaryColor.withOpacity(0.1)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Icon(
                icon,
                color: isSelected ? AppTheme.primaryColor : AppTheme.lightGray,
                size: AppTheme.iconMd,
              ),
            ),
            const SizedBox(height: AppTheme.spacingXs),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color:
                        isSelected ? AppTheme.primaryColor : AppTheme.lightGray,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Handle add pet action
            _showAddOptions(context);
          },
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
          child: Container(
            padding: const EdgeInsets.all(AppTheme.spacingMd),
            child: const Icon(
              Icons.add,
              color: Colors.white,
              size: AppTheme.iconLg,
            ),
          ),
        ),
      ),
    );
  }

  void _showAddOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(AppTheme.spacingLg),
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(AppTheme.radiusXl),
            topRight: Radius.circular(AppTheme.radiusXl),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.lightGray,
                borderRadius: BorderRadius.circular(AppTheme.radiusRound),
              ),
            ),
            const SizedBox(height: AppTheme.spacingLg),
            Text(
              'Create New',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: AppTheme.spacingLg),
            _buildOptionTile(
              context: context,
              icon: Icons.pets,
              title: 'Add Pet for Adoption',
              subtitle: 'List a pet looking for a new home',
              color: AppTheme.primaryColor,
              onTap: () {
                Navigator.pop(context);
                _navigateToAddPet(context);
              },
            ),
            const SizedBox(height: AppTheme.spacingMd),
            _buildOptionTile(
              context: context,
              icon: Icons.campaign,
              title: 'Create Announcement',
              subtitle: 'Share updates with the community',
              color: AppTheme.secondaryColor,
              onTap: () {
                Navigator.pop(context);
                _navigateToCreateAnnouncement(context);
              },
            ),
            const SizedBox(height: AppTheme.spacingMd),
            _buildOptionTile(
              context: context,
              icon: Icons.event,
              title: 'Schedule Event',
              subtitle: 'Organize adoption drives or meetups',
              color: AppTheme.accentColor,
              onTap: () {
                Navigator.pop(context);
                _navigateToScheduleEvent(context);
              },
            ),
            const SizedBox(height: AppTheme.spacingLg),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
      child: Container(
        padding: const EdgeInsets.all(AppTheme.spacingMd),
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          border: Border.all(
            color: color.withOpacity(0.1),
          ),
        ),
        child: Row(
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
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppTheme.spacingXs),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: AppTheme.lightGray,
              size: AppTheme.iconSm,
            ),
          ],
        ),
      ),
    );
  }

  // Navigation methods
  void _navigateToNotifications(BuildContext context) {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => const NotificationsScreen()),
    // );
  }

  void _navigateToSavedPets(BuildContext context) {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => const SavedPetsScreen()),
    // );
  }

  void _navigateToAdoptionHistory(BuildContext context) {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => const AdoptionHistoryScreen()),
    // );
  }

  void _navigateToDonate(BuildContext context) {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => const DonateScreen()),
    // );
  }

  void _navigateToSettings(BuildContext context) {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => const SettingsScreen()),
    // );
  }

  void _navigateToHelp(BuildContext context) {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => const HelpScreen()),
    // );
  }

  void _navigateToAbout(BuildContext context) {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => const AboutScreen()),
    // );
  }

  void _navigateToAddPet(BuildContext context) {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => const AddPetScreen()),
    // );
  }

  void _navigateToCreateAnnouncement(BuildContext context) {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => const CreateAnnouncementScreen()),
    // );
  }

  void _navigateToScheduleEvent(BuildContext context) {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => const ScheduleEventScreen()),
    // );
  }

  void _handleLogout(BuildContext context) {
    // Show confirmation dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                // Perform logout logic here
                // Navigator.pushAndRemoveUntil(
                //   context,
                //   MaterialPageRoute(builder: (context) => const LoginScreen()),
                //   (route) => false,
                // );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.errorColor,
              ),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }
}
