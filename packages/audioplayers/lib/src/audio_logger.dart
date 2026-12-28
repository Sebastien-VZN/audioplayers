import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';

class AudioLogger {
  static AudioLogLevel logLevel = AudioLogLevel.error;

  static void log(String message) {
    if (AudioLogLevel.info.level <= logLevel.level) {
      debugPrint('AudioPlayers Log: $message');
    }
  }

  static void error(Object o, [StackTrace? stacktrace]) {
    if (AudioLogLevel.error.level <= logLevel.level) {
      debugPrint(_errorColor(errorToString(o, stacktrace)));
    }
  }

  static String errorToString(Object o, [StackTrace? stackTrace]) {
    String errStr;
    if (o is Error) {
      errStr = 'AudioPlayers Error: $o\n${o.stackTrace}';
    } else if (o is Exception) {
      errStr = 'AudioPlayers Exception: $o';
    } else {
      errStr = 'AudioPlayers throw: $o';
    }
    if (stackTrace != null && stackTrace.toString().isNotEmpty) {
      errStr += '\n$stackTrace';
    }
    return errStr;
  }

  static String _errorColor(String text) => '\x1B[31m$text\x1B[0m';
}

class AudioPlayerException implements Exception {
  AudioPlayerException(this.player, {this.cause});
  Object? cause;
  AudioPlayer player;

  @override
  String toString() => 'AudioPlayerException(\n\t${player.source}, \n\t$cause';
}
