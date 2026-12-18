import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeModeCubit, ThemeMode>(
      bloc: locator<ThemeModeCubit>(),
      builder: (context, state) {
        final ThemeMode themeMode = state;

        return BlocBuilder<LocaleCubit, Locale>(
          bloc: locator<LocaleCubit>(),
          builder: (context, state) {
            final Locale locale = state;

            return AppResumeListener(
              onResume: () {
                locator<FeedCubit>().refresh(force: false);
              },
              child: ChannelColors(
                child: RegionInk(
                  child: MaterialApp(
                    title: AppValues.title,
                    navigatorKey: navigatorKey,
                    debugShowCheckedModeBanner: false,
                    themeMode: themeMode,
                    theme: MaterialThemes.light,
                    darkTheme: MaterialThemes.dark,
                    locale: locale,
                    supportedLocales: AppLocales.supported,
                    localizationsDelegates: AppLocales.delegates,
                    scrollBehavior: const AlwaysScrollbarBehavior(),
                    builder: (context, child) {
                      final MediaQueryData mediaQueryData = MediaQuery.of(
                        context,
                      );

                      return MediaQuery(
                        data: mediaQueryData.copyWith(
                          textScaler: mediaQueryData.textScaler.clamp(
                            maxScaleFactor: 1.1,
                          ),
                        ),
                        // Above the Navigator, so the update notice and the two blocking
                        // screens sit over every route without any of them knowing.
                        child: VersionarteWrapper(
                          child: child!,
                        ),
                      );
                    },
                    home: const LaunchGate(),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
