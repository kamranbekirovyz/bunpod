import 'package:bunpod/bunpod.dart';

// version, then language. a release with no entry for the app's language
// falls back to english
const Map<String, Map<String, ChangelogRelease>> changelogEntries = {
  '1.4.0': {
    'en': ChangelogRelease(
      changes: [
        'BunPod now speaks Spanish. Pick your language in the menu',
        'Lots of small touches, so everything feels smoother',
      ],
    ),
    'es': ChangelogRelease(
      changes: [
        'BunPod ahora habla español. Elige tu idioma en el menú',
        'Muchos pequeños detalles para que todo se sienta más fluido',
      ],
    ),
  },
  '1.3.0': {
    'en': ChangelogRelease(
      changes: [
        'Pull up from the bottom of the player to see more about the episode',
        'Read the episode’s notes and open its links',
        'See the chapters and tap one to jump to it',
        'See who’s in the episode',
        'Read along with the transcript while you listen',
        'Not every show shares chapters, people or a transcript, so some '
            'episodes have less to show',
      ],
    ),
    'es': ChangelogRelease(
      changes: [
        'Desliza hacia arriba desde la parte inferior del reproductor para '
            'ver más sobre el episodio',
        'Lee las notas del episodio y abre sus enlaces',
        'Mira los capítulos y toca uno para saltar a él',
        'Mira quién participa en el episodio',
        'Sigue la transcripción mientras escuchas',
        'No todos los programas comparten capítulos, personas o '
            'transcripción, así que algunos episodios tienen menos que mostrar',
      ],
    ),
  },
  '1.2.0': {
    'en': ChangelogRelease(
      changes: [
        'You can save episodes to favorites now, just tap the heart',
        'You can add a show with its RSS link, private ones too',
        'Moving your shows from another app works better and looks nicer',
        'Tap a cover to see it big, then drag it away to close',
        'Show pages now have each episode’s own cover',
        'On Android, you can control playback from the lock screen and '
            'notifications',
        'You can play finished episodes again',
        'Fixed long titles and broken letters in some shows',
      ],
    ),
    'es': ChangelogRelease(
      changes: [
        'Ya puedes guardar episodios en favoritos, solo toca el corazón',
        'Puedes añadir un programa con su enlace RSS, también los privados',
        'Traer tus programas desde otra app funciona mejor y se ve más bonito',
        'Toca una portada para verla en grande y arrástrala para cerrarla',
        'Las páginas de los programas ahora muestran la portada de cada '
            'episodio',
        'En Android, puedes controlar la reproducción desde la pantalla de '
            'bloqueo y las notificaciones',
        'Puedes volver a escuchar los episodios terminados',
        'Arreglamos los títulos largos y las letras rotas en algunos '
            'programas',
      ],
    ),
  },
  '1.1.0': {
    'en': ChangelogRelease(
      changes: [
        'Redesigned the explore page, it’s more expressive now',
        'Removed the huge card on the home page that showed what’s playing. '
            'It’s smaller now, so it doesn’t take too much attention',
        'Improved onboarding',
      ],
    ),
    'es': ChangelogRelease(
      changes: [
        'Rediseñamos la página de explorar, ahora es más expresiva',
        'Quitamos la tarjeta enorme de la página de inicio que mostraba lo '
            'que suena. Ahora es más pequeña y no llama tanto la atención',
        'Mejoramos la bienvenida',
      ],
    ),
  },
};
