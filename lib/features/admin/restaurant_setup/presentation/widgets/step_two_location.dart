import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/widgets/custom_time_picker.dart';
import 'package:swift_bite/core/common/widgets/field_label.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/cubit/restaurant_registration_form_cubit.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/widgets/res_register_text_field.dart';

class StepTwoLocation extends StatelessWidget {
  const StepTwoLocation({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final cubit = context.read<RestaurantRegistrationFormCubit>();
    final state = cubit.state;

    final currentStep = context
        .watch<RestaurantRegistrationFormCubit>()
        .state
        .currentStep;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              GestureDetector(
                onTapUp: (details) {
                  // TODO: convert tap position to lat/lng via GoogleMap controller
                  // and call cubit.updatePinLocation(lat, lng) + cubit.updateFullAddress(address)
                },
                child: Container(
                  height: 140,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: palette.surface1,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              Icon(Icons.location_pin, color: palette.brandRed, size: 34),
              Positioned(
                bottom: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: palette.textPrimary,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    'Tap to reposition pin',
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          const FieldLabel('Full address *'),

          ResRegisterTextField(
            initialValue: state.fullAddress,
            hintText: 'Baneshwor, Kathmandu 44600',
            onChanged: cubit.updateFullAddress,
          ),

          const SizedBox(height: 16),

          const FieldLabel('Delivery radius (km)'),

          ResRegisterTextField(
            initialValue: state.deliveryRadiusKm?.toString(),
            hintText: '3 km',
            textInputType: TextInputType.number,
            onChanged: (value) {
              final parsed = double.tryParse(value);

              if (parsed != null) {
                cubit.updateDeliveryRadius(parsed);
              }
            },
          ),

          const SizedBox(height: 16),

          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: CustomTimePicker(
                  labelText: 'Opening time',
                  selectedTime:
                      state.openingTime ?? const TimeOfDay(hour: 10, minute: 0),
                  onTimeSelected: cubit.updateOpeningTime,
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(right: 8, left: 8, top: 28),
                child: Text('to', style: TextStyle(fontSize: 14)),
              ),
              Expanded(
                child: CustomTimePicker(
                  labelText: 'Closing time',
                  selectedTime:
                      state.closingTime ?? const TimeOfDay(hour: 22, minute: 0),
                  onTimeSelected: cubit.updateClosingTime,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          const FieldLabel('Min. order amount (₹)'),

          ResRegisterTextField(
            initialValue: state.minOrderAmount?.toString(),
            hintText: '200',
            textInputType: TextInputType.number,
            onChanged: (value) {
              final parsed = double.tryParse(value);

              if (parsed != null) {
                cubit.updateMinOrderAmount(parsed);
              }
            },
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              if (currentStep > 1)
                Expanded(
                  child: OutlinedButton(
                    onPressed: cubit.previousStep,
                    child: const Text('← Back', style: TextStyle(fontSize: 14)),
                  ),
                ),

              if (currentStep > 1) const SizedBox(width: 12),

              Expanded(
                flex: 2,
                child:
                    BlocSelector<
                      RestaurantRegistrationFormCubit,
                      RestaurantRegistrationFormState,
                      bool
                    >(
                      selector: (_) => cubit.isStepValid(2),
                      builder: (context, isValid) {
                        return ElevatedButton(
                          onPressed: isValid ? cubit.nextStep : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: palette.brandGreen,
                            foregroundColor: const Color(0xFF1E293B),
                          ),
                          child: const Text(
                            'Next →',
                            style: TextStyle(fontSize: 14),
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
}
