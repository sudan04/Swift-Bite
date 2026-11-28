import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/core/common/widgets/field_label.dart';
import 'package:swift_bite/core/utils/show_snackbar.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/bloc/restaurant_registration_bloc.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/cubit/restaurant_registration_form_cubit.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/widgets/payment_toggle_row.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/widgets/res_register_text_field.dart';

class StepThreeDelivery extends StatelessWidget {
  const StepThreeDelivery({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final cubit = context.read<RestaurantRegistrationFormCubit>();
    final formState = cubit.state;
    final currentStep = context
        .watch<RestaurantRegistrationFormCubit>()
        .state
        .currentStep;

    return BlocConsumer<
      RestaurantRegistrationSubmitBloc,
      RestaurantRegistrationSubmitState
    >(
      listener: (context, state) {
        if (state is RestaurantRegistrationSubmitSuccess) {
          Navigator.pop(context);
        } else if (state is RestaurantRegistrationSubmitFailure) {
          showSnackbar(context, state.message, isError: true);
        }
      },
      builder: (context, state) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const FieldLabel('Delivery fee (₹)'),

              ResRegisterTextField(
                initialValue: formState.deliveryFee?.toString(),
                hintText: '40',
                textInputType: TextInputType.number,
                onChanged: (value) {
                  final parsed = double.tryParse(value);
                  if (parsed != null) cubit.updateDeliveryFee(parsed);
                },
              ),

              const SizedBox(height: 16),

              const FieldLabel('Average preparation time'),

              ResRegisterTextField(
                initialValue: formState.avgPreparationTimeMinutes?.toString(),
                hintText: '20 minutes',
                textInputType: TextInputType.number,
                onChanged: (value) {
                  final parsed = int.tryParse(value);
                  if (parsed != null) cubit.updateAvgPreparationTime(parsed);
                },
              ),

              const SizedBox(height: 16),

              const Text(
                'Payment methods accepted',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),

              const SizedBox(height: 8),

              BlocSelector<
                RestaurantRegistrationFormCubit,
                RestaurantRegistrationFormState,
                Map<String, bool>
              >(
                selector: (state) => state.paymentMethods,
                builder: (context, paymentMethods) {
                  return Column(
                    children: paymentMethods.keys.map((method) {
                      return PaymentToggleRow(
                        label: method,
                        value: paymentMethods[method]!,
                        onChanged: (_) => cubit.togglePayment(method),
                      );
                    }).toList(),
                  );
                },
              ),

              const SizedBox(height: 16),

              const FieldLabel('Bank account (for payouts)'),

              ResRegisterTextField(
                initialValue: formState.bankAccountNumber,
                hintText: 'AC: XXXXXXXXXXXXXXXX',
                onChanged: cubit.updateBankAccountNumber,
              ),

              const SizedBox(height: 24),

              Row(
                children: [
                  if (currentStep > 1)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: cubit.previousStep,
                        child: const Text(
                          '← Back',
                          style: TextStyle(fontSize: 14),
                        ),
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
                          selector: (_) => cubit.isStepValid(3),
                          builder: (context, isValid) {
                            return ElevatedButton(
                              onPressed: isValid
                                  ? () {
                                      context
                                          .read<
                                            RestaurantRegistrationSubmitBloc
                                          >()
                                          .add(
                                            RestaurantRegistrationSubmitted(
                                              userId: FirebaseAuth
                                                  .instance
                                                  .currentUser!
                                                  .uid,
                                              formState: formState,
                                            ),
                                          );
                                    }
                                  : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: palette.brandGreen,
                                foregroundColor: const Color(0xFF1E293B),
                              ),
                              child: const Text(
                                'Save restaurant',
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
      },
    );
  }
}
