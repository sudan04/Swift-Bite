import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/widgets/field_label.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/cubit/restaurant_registration_form_cubit.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/widgets/photo_upload_box.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/widgets/res_register_text_field.dart';

class StepOneBasicInfo extends StatefulWidget {
  const StepOneBasicInfo({super.key});

  @override
  State<StepOneBasicInfo> createState() => _StepOneBasicInfoState();
}

class _StepOneBasicInfoState extends State<StepOneBasicInfo> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final cubit = context.read<RestaurantRegistrationFormCubit>();
    final state = context.watch<RestaurantRegistrationFormCubit>().state;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PhotoUploadBox(
              onImageSelected: cubit.updateRestaurantPhoto,
              image: state.restaurantPhoto,
            ),
            const SizedBox(height: 20),
            const FieldLabel('Restaurant name *'),
            ResRegisterTextField(
              initialValue: state.restaurantName,
              onChanged: cubit.updateRestaurantName,
              hintText: 'e.g. Krishnarpan Kitchen',
            ),
            const SizedBox(height: 16),
            const FieldLabel('Cuisine type *'),
            ResRegisterTextField(
              initialValue: state.cuisineType,
              onChanged: cubit.updateCuisineType,
              hintText: 'e.g. Nepali, Chinese',
            ),
            const SizedBox(height: 16),

            const FieldLabel('Description'),

            ResRegisterTextField(
              initialValue: state.description,
              onChanged: cubit.updateDescription,
              hintText: 'Authentic Nepali home food...',
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            const FieldLabel('Phone number *'),
            ResRegisterTextField(
              initialValue: state.phoneNumber,
              onChanged: cubit.updatePhoneNumber,
              hintText: "+977 98XXXXXXXX",
            ),
            const SizedBox(height: 24),
            BlocSelector<
              RestaurantRegistrationFormCubit,
              RestaurantRegistrationFormState,
              bool
            >(
              selector: (_) => cubit.isStepValid(1),
              builder: (context, isValid) => SizedBox(
                height: 60,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isValid
                      ? () {
                          if (_formKey.currentState!.validate()) {
                            cubit.nextStep();
                          }
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: palette.brandGreen,
                    foregroundColor: const Color(0xFF1E293B),
                  ),
                  child: const Text('Next →', style: TextStyle(fontSize: 18)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
