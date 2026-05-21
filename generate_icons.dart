import 'dart:io';

void main() async {
  final file = File(
    r'C:\src\flutter\flutter\packages\flutter\lib\src\material\icons.dart',
  );

  final content = await file.readAsString();

  final regex = RegExp(r'static const IconData ([a-zA-Z0-9_]+) =');

  final matches = regex.allMatches(content);

  final output = StringBuffer();

  output.writeln("import 'package:flutter/material.dart';");
  output.writeln();

  output.writeln('class AppIcons {');

  output.writeln('  static const Map<String, IconData> icons = {');

  for (final match in matches) {
    final name = match.group(1)!;

    output.writeln("    '$name': Icons.$name,");
  }

  output.writeln('  };');

  output.writeln();

  output.writeln('  static IconData fromString(String? name) {');
  output.writeln('    if (name == null || name.isEmpty) {');
  output.writeln('      return Icons.circle;');
  output.writeln('    }');

  output.writeln();

  output.writeln('    return icons[name.toLowerCase()] ?? Icons.circle;');

  output.writeln('  }');

  output.writeln('}');

  await File('app_icons.dart').writeAsString(output.toString());

  // ignore: avoid_print
  print('Generated app_icons.dart');
}
