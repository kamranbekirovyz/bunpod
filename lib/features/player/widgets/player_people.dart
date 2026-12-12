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

    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: ListView.separated(
        padding: .fromLTRB(
          16,
          8,
          16,
          BottomPadding.of(context) + PlayerMiniBar.reserved + 16,
        ),
        itemCount: people.length,

        itemBuilder: (context, index) {
          final Person person = people[index];

          return PlayerPersonTile(
            person: person,
            scheme: scheme,
          );
        },
        separatorBuilder: (context, index) {
          return const SizedBox(height: 8);
        },
      ),
    );
  }
}
