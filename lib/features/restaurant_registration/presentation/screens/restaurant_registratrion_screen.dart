import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/features/restaurant_registration/presentation/cubit/restaurant_registration_form_cubit.dart';
import 'package:swift_bite/features/restaurant_registration/presentation/widgets/registration_header.dart';
import 'package:swift_bite/features/restaurant_registration/presentation/widgets/registration_stepper.dart';
import 'package:swift_bite/features/restaurant_registration/presentation/widgets/step_one_basic_info.dart';
import 'package:swift_bite/features/restaurant_registration/presentation/widgets/step_three_delivery.dart';
import 'package:swift_bite/features/restaurant_registration/presentation/widgets/step_two_location.dart';

class RestaurantRegistrationScreen extends StatefulWidget {
  const RestaurantRegistrationScreen({super.key});

  @override
  State<RestaurantRegistrationScreen> createState() =>
      _RestaurantRegistrationScreenState();
}

class _RestaurantRegistrationScreenState
    extends State<RestaurantRegistrationScreen> {
  final _pageController = PageController();

  @override
  Widget build(BuildContext context) {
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
          backgroundColor: Colors.grey.shade100,
          body: SafeArea(
            child: GestureDetector(
              onTap: FocusScope.of(context).unfocus,
              child: Column(
                children: [
                  // Header changes per step
                  if (state.currentStep == 1)
                    const RegistrationHeader(
                      icon: Icons.restaurant,
                      title: 'Register Restaurant',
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
                      title: 'Delivery Setup',
                      subtitle: 'Step 3 of 3 — Final details',
                    ),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    child: RegistrationStepper(currentStep: state.currentStep),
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
        );
      },
    );
  }
}
