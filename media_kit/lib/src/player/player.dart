import 'package:media_kit/src/player/native/player/player.dart';

/// PiliPlus uses the native backend directly rather than the upstream
/// cross-platform wrapper. This keeps the NativePlayer command/state API
/// compatible with the native media-kit packages used by the application.
typedef Player = NativePlayer;
