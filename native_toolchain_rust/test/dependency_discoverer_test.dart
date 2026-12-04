import 'dart:io';

import 'package:logging/logging.dart';
import 'package:native_toolchain_rust/src/dependency_discoverer.dart';
import 'package:path/path.dart' as path;
import 'package:test/test.dart';

void main() {
  group('DependencyDiscoverer', () {
    late DependencyDiscoverer dependencyDiscoverer;
    late Directory tempDir;

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync();
      dependencyDiscoverer = DependencyDiscoverer(Logger.detached(''));
    });

    tearDown(() {
      tempDir.deleteSync(recursive: true);
    });

    test('discover returns dependencies from a valid dependency file', () {
      final dependencyFilePath = path.join(tempDir.path, 'test.d');
      File(dependencyFilePath).writeAsStringSync(
        'target/debug/librust_lib.a: src/lib.rs /path/to/some/other/file.rs',
      );

      final dependencies = dependencyDiscoverer.discover(dependencyFilePath);

      expect(
        dependencies,
        unorderedEquals([
          path.toUri('src/lib.rs'),
          path.toUri('/path/to/some/other/file.rs'),
        ]),
      );
    });

    test('discover returns dependencies with extended windows paths', () {
      final dependencyFilePath = path.join(tempDir.path, 'test.d');
      File(dependencyFilePath).writeAsStringSync(
        r'target/debug/librust_lib.a: src\lib.rs \\?\C:\path\to\file.rs \\?\UNC\server\share\file.rs',
      );

      final dependencies = dependencyDiscoverer.discover(
        dependencyFilePath,
        // NOTE: Force Windows path handling for this test.
        isWindows: true,
      );

      expect(
        dependencies,
        unorderedEquals([
          path.toUri(r'src\lib.rs'),
          path.toUri(r'C:\path\to\file.rs'),
          path.toUri(r'\\server\share\file.rs'),
        ]),
      );
    });

    test('discover handles multiple lines in the dependency file', () {
      final dependencyFilePath = path.join(tempDir.path, 'test.d');
      File(dependencyFilePath).writeAsStringSync('''
target/debug/librust_lib.a: src/lib.rs
target/debug/librust_lib.a: /path/to/some/other/file.rs
''');

      final dependencies = dependencyDiscoverer.discover(dependencyFilePath);

      expect(
        dependencies,
        unorderedEquals([
          path.toUri('src/lib.rs'),
          path.toUri('/path/to/some/other/file.rs'),
        ]),
      );
    });

    test('discover handles an empty dependency file', () {
      final dependencyFilePath = path.join(tempDir.path, 'test.d');
      File(dependencyFilePath).writeAsStringSync('');

      final dependencies = dependencyDiscoverer.discover(dependencyFilePath);

      expect(dependencies, isEmpty);
    });

    test('discover does not include the dependency file itself', () {
      // Cargo refreshes the mtime of the dep-info file on every invocation,
      // even for no-op rebuilds. Including it in the dependency list causes
      // Flutter's build graph to emit "File modified during build. Build
      // must be rerun." warnings. See issue #73.
      final dependencyFilePath = path.join(tempDir.path, 'test.d');
      File(
        dependencyFilePath,
      ).writeAsStringSync('target/debug/librust_lib.a: src/lib.rs');

      final dependencies = dependencyDiscoverer.discover(dependencyFilePath);

      expect(dependencies, isNot(contains(path.toUri(dependencyFilePath))));
    });

    test('discover correctly parses paths with escaped spaces and '
        'line continuations', () {
      final dependencyFilePath = path.join(tempDir.path, 'test.d');
      File(dependencyFilePath).writeAsStringSync(
        'target/debug/librust_lib.a: src/lib.rs '
        r'C:\Users\John\ Doe\lib.rs'
        '\n'
        'target/debug/librust_lib.a: /path/with\\ space/mod.rs \\\n'
        '  /continuation/path.rs',
      );

      final dependencies = dependencyDiscoverer.discover(dependencyFilePath);

      expect(
        dependencies,
        unorderedEquals([
          path.toUri('src/lib.rs'),
          path.toUri(r'C:\Users\John Doe\lib.rs'),
          path.toUri('/path/with space/mod.rs'),
          path.toUri('/continuation/path.rs'),
        ]),
      );
    });

    test(
      'discover throws an exception if the dependency file is not found',
      () {
        final dependencyFilePath = path.join(tempDir.path, 'non_existent.d');
        expect(
          () => dependencyDiscoverer.discover(dependencyFilePath),
          throwsA(isA<PathNotFoundException>()),
        );
      },
    );

    test('discoverCrateConfigurationFiles finds manifest, build script, '
        'toolchain and the nearest Cargo.lock', () {
      final workspace = Directory(path.join(tempDir.path, 'workspace'));
      final crate = Directory(path.join(workspace.path, 'crates', 'my_crate'))
        ..createSync(recursive: true);
      for (final name in ['Cargo.toml', 'build.rs', 'rust-toolchain.toml']) {
        File(path.join(crate.path, name)).writeAsStringSync('');
      }
      File(path.join(workspace.path, 'Cargo.lock')).writeAsStringSync('');
      // A Cargo.lock further up must not be picked over the nearest one.
      File(path.join(tempDir.path, 'Cargo.lock')).writeAsStringSync('');

      final files = dependencyDiscoverer.discoverCrateConfigurationFiles(
        crate.path,
      );

      expect(
        files.map((uri) => path.canonicalize(path.fromUri(uri))),
        unorderedEquals([
          for (final name in ['Cargo.toml', 'build.rs', 'rust-toolchain.toml'])
            path.canonicalize(path.join(crate.path, name)),
          path.canonicalize(path.join(workspace.path, 'Cargo.lock')),
        ]),
      );
    });

    test('discoverCrateConfigurationFiles skips files that do not exist', () {
      final crate = Directory(path.join(tempDir.path, 'crate'))..createSync();
      File(path.join(crate.path, 'Cargo.toml')).writeAsStringSync('');

      final files = dependencyDiscoverer.discoverCrateConfigurationFiles(
        crate.path,
      );

      expect(
        files.map((uri) => path.canonicalize(path.fromUri(uri))),
        contains(path.canonicalize(path.join(crate.path, 'Cargo.toml'))),
      );
      expect(
        files.map((uri) => path.basename(path.fromUri(uri))),
        isNot(contains('build.rs')),
      );
    });
  });
}
