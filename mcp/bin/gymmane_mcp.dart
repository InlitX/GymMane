import 'dart:io';

import 'package:gymmane_mcp/gymmane_mcp.dart';

const _usage = '''
GymMane MCP server (read-only, stdio)

Point it at one of these:
  --sync <folder>     the folder where the app writes its automatic backups (Syncthing or similar)
  --backup <file>     one GymMane backup .zip
  --state <file>      state.json from a self-hosted GymMane server (its data folder)
''';

void main(List<String> args) async {
  DataSource? source;
  for (var i = 0; i < args.length - 1; i++) {
    final kind = switch (args[i]) {
      '--sync' => SourceKind.sync,
      '--backup' => SourceKind.backup,
      '--state' => SourceKind.state,
      _ => null,
    };
    if (kind != null) source = DataSource(kind, args[i + 1]);
  }
  if (source == null) {
    stderr.write(_usage);
    exitCode = 64;
    return;
  }
  stderr.writeln('GymMane MCP reading ${source.label}');
  await GymManeMcp(source).serve(stdin, stdout.writeln);
}
