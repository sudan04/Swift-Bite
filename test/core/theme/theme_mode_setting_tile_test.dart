import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:swift_bite/core/services/SharedPrefsService.dart';
import 'package:swift_bite/core/theme/app_theme.dart';
import 'package:swift_bite/core/theme/cubit/theme_cubit.dart';
import 'package:swift_bite/core/theme/widgets/theme_mode_setting_tile.dart';

void main() {
  test('a fresh install starts in light mode', () async {
    SharedPreferences.setMockInitialValues({});
    await SharedPrefsService.init();
    final themeCubit = ThemeCubit();
    addTearDown(themeCubit.close);

    await themeCubit.loadSavedTheme();

    expect(themeCubit.state, ThemeMode.light);
  });

  testWidgets('dark mode setting updates and persists the theme', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await SharedPrefsService.init();
    final themeCubit = ThemeCubit();
    addTearDown(themeCubit.close);

    await tester.pumpWidget(
      BlocProvider.value(
        value: themeCubit,
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, mode) => MaterialApp(
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: mode,
            home: const Scaffold(
              body: Column(
                children: [ThemeModeSettingTile(), Text('Theme probe')],
              ),
            ),
          ),
        ),
      ),
    );
    expect(
      Theme.of(tester.element(find.text('Theme probe'))).brightness,
      Brightness.light,
    );

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(themeCubit.state, ThemeMode.dark);
    expect(SharedPrefsService.themeMode, 'dark');
    expect(
      Theme.of(tester.element(find.text('Theme probe'))).brightness,
      Brightness.dark,
    );
  });
}
