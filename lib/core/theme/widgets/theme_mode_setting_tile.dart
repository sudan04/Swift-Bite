import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/theme/cubit/theme_cubit.dart';

class ThemeModeSettingTile extends StatelessWidget {
  const ThemeModeSettingTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          final isDark =
              themeMode == ThemeMode.dark ||
              (themeMode == ThemeMode.system &&
                  Theme.of(context).brightness == Brightness.dark);

          return SwitchListTile.adaptive(
            secondary: Icon(
              isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
            ),
            title: const Text('Dark mode'),
            subtitle: const Text('Choose your app appearance'),
            value: isDark,
            onChanged: (enabled) {
              final themeCubit = context.read<ThemeCubit>();
              if (enabled) {
                themeCubit.setDark();
              } else {
                themeCubit.setLight();
              }
            },
          );
        },
      ),
    );
  }
}
