import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class PlayerPeople extends StatelessWidget {
  const PlayerPeople({
    super.key,
    required this.episode,
    required this.scheme,
  });

  final Episode episode;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    final List<Person> people = (episode.people ?? []).where((person) {
      return (person.name ?? '').trim().isNotEmpty;
    }).toList();

    if (people.isEmpty) {
      return PlayerSheetMessage(
        text: 'This episode lists no people',
        scheme: scheme,
      );
    }

    // an odd one out leads on a full width card, the rest sit in pairs
    final int lead = people.length.isOdd ? 1 : 0;

    return SingleChildScrollView(
      padding: .fromLTRB(
        16,
        8,
        16,
        BottomPadding.of(context) + PlayerMiniBar.reserved + 16,
      ),
      child: Column(
        spacing: 8,
        children: [
          if (lead == 1)
            PlayerPersonCard(
              person: people.first,
              index: 0,
              wide: true,
              scheme: scheme,
            ),
          for (int i = lead; i < people.length; i += 2)
            IntrinsicHeight(
              child: Row(
                spacing: 8,
                crossAxisAlignment: .stretch,
                children: [
                  Expanded(
                    child: PlayerPersonCard(
                      person: people[i],
                      index: i,
                      wide: false,
                      scheme: scheme,
                    ),
                  ),
                  Expanded(
                    child: PlayerPersonCard(
                      person: people[i + 1],
                      index: i + 1,
                      wide: false,
                      scheme: scheme,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
