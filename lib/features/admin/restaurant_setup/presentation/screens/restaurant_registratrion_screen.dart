import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/di/di_imports.dart';
import 'package:swift_bite/core/common/widgets/responsive_content.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/core/usecase/usecase.dart';
import 'package:swift_bite/core/utils/show_snackbar.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/usecases/register_restaurant.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/cubit/restaurant_registration_form_cubit.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/widgets/registration_header.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/widgets/registration_stepper.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/widgets/step_one_basic_info.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/widgets/step_three_delivery.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/widgets/step_two_location.dart';

class RestaurantRegistrationScreen extends StatefulWidget {
  const RestaurantRegistrationScreen({super.key});

  @override
  State<RestaurantRegistrationScreen> createState() =>
      _RestaurantRegistrationScreenState();
}

class _RestaurantRegistrationScreenState
    extends State<RestaurantRegistrationScreen> {
  final _pageController = PageController();
  bool _hasExistingRestaurant = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadRestaurant());
  }

  Future<void> _loadRestaurant() async {
    final result = await serviceLocator<GetRestaurantSetup>()(NoParams());
    if (!mounted) return;

    result.fold(
      (failure) => showSnackbar(context, failure.message, isError: true),
      (restaurant) {
        if (restaurant == null) return;
        setState(() => _hasExistingRestaurant = true);
        context.read<RestaurantRegistrationFormCubit>().loadRestaurant(
          restaurant,
        );
      },
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return BlocConsumer<
      RestaurantRegistrationFormCubit,
      RestaurantRegistrationFormState
    >(
      listenWhen: (prev, curr) => prev.currentStep != curr.currentStep,
      buildWhen: (prev, curr) => prev.currentStep != curr.currentStep,
      listener: (context, state) {
        _pageController.animateToPage(
          state.currentStep - 1,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: palette.bgScaffold,
          body: SafeArea(
            child: GestureDetector(
              onTap: FocusScope.of(context).unfocus,
              child: ResponsiveContent(
                maxWidth: 760,
                child: Column(
                  children: [
                    // Header changes per step
                    if (state.currentStep == 1)
                      RegistrationHeader(
                        icon: Icons.restaurant,
                        title: _hasExistingRestaurant
                            ? 'Edit Restaurant'
                            : 'Restaurant Setup',
                        subtitle: 'Step 1 of 3 — Basic info',
                      ),
                    if (state.currentStep == 2)
                      const RegistrationHeader(
                        icon: Icons.location_on,
                        title: 'Restaurant Location',
                        subtitle: 'Step 2 of 3 — Location & hours',
                      ),
                    if (state.currentStep == 3)
                      const RegistrationHeader(
                        icon: Icons.delivery_dining,
                        title: 'Delivery & Order Setup',
                        subtitle: 'Step 3 of 3 — Final details',
                      ),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      child: RegistrationStepper(
                        currentStep: state.currentStep,
                      ),
                    ),

                    Expanded(
                      child: PageView(
                        // physics: NeverScrollableScrollPhysics(),
                        onPageChanged: (value) {
                          context
                              .read<RestaurantRegistrationFormCubit>()
                              .goToStep(value + 1);
                        },
                        controller: _pageController,
                        children: const [
                          StepOneBasicInfo(),
                          StepTwoLocation(),
                          StepThreeDelivery(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
