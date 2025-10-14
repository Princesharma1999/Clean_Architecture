// lib/utils/app_logger.dart
import 'package:flutter/foundation.dart';

class appLog {
  static const _reset = '\x1B[0m';
  static const _red = '\x1B[31m';
  static const _green = '\x1B[32m';
  static const _yellow = '\x1B[33m';
  static const _blue = '\x1B[34m';

  static bool enabled = true; // ✅ Toggle to disable all logs

  static void info(String message, {String? className}) =>
      _log(_blue, 'INFO', message, className: className);

  static void success(String message, {String? className}) =>
      _log(_green, 'SUCCESS', message, className: className);

  static void warning(String message, {String? className}) =>
      _log(_yellow, 'WARNING', message, className: className);

  static void error(dynamic error, {String? className, StackTrace? stackTrace}) {
    final caller = _extractCaller(className);
    final msg = '$error${stackTrace != null ? '\n$stackTrace' : ''}';
    _print(_red, 'ERROR', caller, msg);
  }

  static void _log(String color, String level, String message,
      {String? className}) {
    final caller = _extractCaller(className);
    _print(color, level, caller, message);
  }

  static void _print(String color, String level, String origin, String message) {
    if (!enabled || !kDebugMode) return;
    final now = DateTime.now();
    final time =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';
    print('$color[$time][$level] $origin → $message$_reset');
  }

  static String _extractCaller(String? className) {
    if (className != null) return '[$className]';
    try {
      final stack = StackTrace.current.toString().split('\n');

      for (final line in stack) {
        if (line.contains('app_logger.dart') ||
            line.contains('dart:async') ||
            line.contains('dart:ui') ||
            line.trim().isEmpty) {
          continue;
        }

        // Extract something like: package:your_app/main.dart:10:3
        final fileMatch = RegExp(r'package:([\w\/_\.]+\.dart):(\d+)').firstMatch(line);
        final funcMatch = RegExp(r'([A-Za-z0-9_<>]+)\.([A-Za-z0-9_<>]+)').firstMatch(line);

        final fileName = fileMatch != null
            ? fileMatch.group(1)?.split('/').last.replaceAll('.dart', '')
            : 'UnknownFile';
        final methodName = funcMatch?.group(2) ?? funcMatch?.group(1) ?? 'main';

        return '[$fileName → $methodName]';
      }
    } catch (_) {}
    return '[Unknown → Unknown]';
  }
}
