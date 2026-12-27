/// Moonbase Commander host protocol, the same frames as the C and TypeScript libraries.
library;

export 'src/envelope.dart';
export 'src/gen/protocol.pb.dart';
export 'src/secure.dart' hide EphemeralKey;
export 'src/stream.dart';
export 'src/transfer.dart';
export 'src/unlock.dart';
export 'src/update.dart';

/// Value of `Hello.protocolVersion` for this catalogue.
const int protocolVersion = 2;
