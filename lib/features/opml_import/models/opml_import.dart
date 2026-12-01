import 'package:bunpod/bunpod.dart';

class OpmlImport {
  const OpmlImport({
    required this.total,
    this.arrived = const [],
    this.failed = const [],
    this.moving = true,
  });

  final int total;
  final List<Channel> arrived;
  final List<OpmlFailure> failed;
  final bool moving;

  int get done {
    return arrived.length + failed.length;
  }

  OpmlImport arrive(Channel channel) {
    final bool known = arrived.any((other) {
      return other.id == channel.id;
    });

    return OpmlImport(
      // two links can be the same show
      total: known ? total - 1 : total,
      arrived: known ? arrived : [...arrived, channel],
      failed: failed,
    );
  }

  OpmlImport fail(OpmlFailure failure) {
    return OpmlImport(
      total: total,
      arrived: arrived,
      failed: [...failed, failure],
    );
  }

  OpmlImport retry() {
    return OpmlImport(
      total: total,
      arrived: arrived,
    );
  }

  OpmlImport finish() {
    return OpmlImport(
      total: total,
      arrived: arrived,
      failed: failed,
      moving: false,
    );
  }
}
