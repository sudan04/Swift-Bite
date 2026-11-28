import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/widgets/loader.dart';
import 'package:swift_bite/core/common/widgets/responsive_content.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/core/theme/widgets/theme_mode_setting_tile.dart';
import 'package:swift_bite/core/utils/show_snackbar.dart';
import 'package:swift_bite/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:swift_bite/features/auth/presentation/screens/login_screen.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/entities/restauran_profile_entity.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/bloc/restaurant_profile_bloc.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/widgets/restaurant_profile_info_row.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/widgets/restaurant_profile_section_card.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/screens/restaurant_registratrion_screen.dart';

class RestaurantProfileScreen extends StatefulWidget {
  const RestaurantProfileScreen({super.key});

  @override
  State<RestaurantProfileScreen> createState() =>
      _RestaurantProfileScreenState();
}

class _RestaurantProfileScreenState extends State<RestaurantProfileScreen> {
  @override
  void initState() {
    super.initState();
    final user = FirebaseAuth.instance.currentUser!;
    context.read<RestaurantProfileBloc>().add(
      RestaurantProfileStarted(restaurantId: user.uid, ownerEmail: user.email),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Edit restaurant',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const RestaurantRegistrationScreen(),
                ),
              );
            },
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: BlocBuilder<RestaurantProfileBloc, RestaurantProfileState>(
          builder: (context, state) {
            if (state is RestaurantProfileLoading ||
                state is RestaurantProfileInitial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is RestaurantProfileError) {
              return Center(
                child: Text('Something went wrong: ${state.message}'),
              );
            }
            if (state is RestaurantProfileLoaded) {
              return ResponsiveContent(
                maxWidth: 720,
                child: _ProfileContent(profile: state.profile),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _ProfileContent extends StatelessWidget {
  final RestaurantProfileEntity profile;
  const _ProfileContent({required this.profile});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: palette.surface1,
            backgroundImage: profile.photoUrl != null
                ? NetworkImage(profile.photoUrl!)
                : null,
            onBackgroundImageError: profile.photoUrl != null
                ? (_, __) {}
                : null,
            child: profile.photoUrl == null
                ? Icon(Icons.storefront, size: 40, color: palette.textSecondary)
                : null,
          ),
          const SizedBox(height: 12),
          Text(
            profile.name,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            profile.cuisineType,
            style: TextStyle(fontSize: 14, color: palette.textSecondary),
          ),

          const SizedBox(height: 28),

          RestaurantProfileSectionCard(
            title: 'Owner info',
            rows: [
              RestaurantProfileInfoRow(
                icon: Icons.email_outlined,
                label: 'Email',
                value: profile.ownerEmail ?? '—',
              ),
              RestaurantProfileInfoRow(
                icon: Icons.phone_outlined,
                label: 'Phone',
                value: profile.phone,
              ),
            ],
          ),
          const SizedBox(height: 16),
          RestaurantProfileSectionCard(
            title: 'Restaurant info',
            rows: [
              RestaurantProfileInfoRow(
                icon: Icons.storefront_outlined,
                label: 'Name',
                value: profile.name,
              ),
              RestaurantProfileInfoRow(
                icon: Icons.restaurant_menu_outlined,
                label: 'Cuisine',
                value: profile.cuisineType,
              ),
              RestaurantProfileInfoRow(
                icon: Icons.location_on_outlined,
                label: 'Address',
                value: profile.address,
              ),
            ],
          ),

          const SizedBox(height: 28),

          const ThemeModeSettingTile(),
          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) {
                if (state is AuthSignOutSuccessfull) {
                  showSnackbar(context, "Signout successfully!");

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                    (route) => false,
                  );
                }
              },
              builder: (context, state) {
                if (state is AuthLoading) {
                  return Center(child: Loader());
                }
                return OutlinedButton.icon(
                  onPressed: () {
                    context.read<AuthBloc>().add(AuthSignOutRequested());
                  },
                  icon: Icon(Icons.logout, color: palette.brandRed),
                  label: Text(
                    'Log out',
                    style: TextStyle(color: palette.brandRed, fontSize: 18),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: palette.brandRed.withValues(alpha: 0.5),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
