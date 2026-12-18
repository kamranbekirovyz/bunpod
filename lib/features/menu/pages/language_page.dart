import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    const List<Locale> locales = AppLocales.supported;

    return Scaffold(
      appBar: AppBar(
        leading: const StyledBackButton(),
        title: Text(context.l10n.menuLanguage),
      ),
      body: BlocBuilder<LocaleCubit, Locale>(
        bloc: locator<LocaleCubit>(),
        builder: (context, selected) {
          return ListView.separated(
            padding: .fromLTRB(16, 16, 16, 24 + BottomPadding.of(context)),
            itemCount: locales.length,
            itemBuilder: (context, index) {
              final Locale locale = locales[index];

              return LanguageTile(
                key: ValueKey<String>(locale.languageCode),
                locale: locale,
                selected: locale == selected,
                borderRadius: MenuSection.radiusFor(index, locales.length),
                onTap: () {
                  HapticsHelper.selection();

                  locator<LocaleCubit>().set(locale);
                  // country names and their order follow the language
                  locator<RegionsCubit>().search('');

                  Navigator.of(context).pop();
                },
              );
            },
            separatorBuilder: (_, _) {
              return MenuSection.tileGap.gap;
            },
          );
        },
      ),
    );
  }
}
