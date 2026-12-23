import 'package:native_toolchain_rust/src/cargo_runner.dart';
import 'package:native_toolchain_rust/src/exception.dart';
import 'package:test/test.dart';

String rustcVersion(String release, String commitDate) =>
    '''
rustc $release (0123456789 $commitDate)
binary: rustc
commit-hash: 0123456789abcdef
commit-date: $commitDate
host: x86_64-unknown-linux-gnu
release: $release
LLVM version: 21.1.0
''';

void main() {
  group('validateToolchainVersion', () {
    void expectValid(String channel, String release, String commitDate) =>
        validateToolchainVersion(
          toolchainChannel: channel,
          rustcVersion: rustcVersion(release, commitDate),
        );

    void expectInvalid(String channel, String release, String commitDate) =>
        expect(
          () => expectValid(channel, release, commitDate),
          throwsA(isA<RustValidationException>()),
        );

    test('accepts the release of an exact version', () {
      expectValid('1.90.0', '1.90.0', '2025-09-14');
    });

    test('rejects another release of an exact version', () {
      expectInvalid('1.90.0', '1.90.1', '2025-10-01');
      expectInvalid('1.90.0', '1.91.0', '2025-10-27');
    });

    test('accepts any stable patch release of a minor version', () {
      expectValid('1.90', '1.90.0', '2025-09-14');
      expectValid('1.90', '1.90.2', '2025-11-01');
    });

    test('rejects other releases of a minor version', () {
      expectInvalid('1.90', '1.91.0', '2025-10-27');
      expectInvalid('1.90', '1.90.0-beta.3', '2025-08-20');
      expectInvalid('1.9', '1.90.0', '2025-09-14');
    });

    test('accepts a dated nightly built that day or the day before', () {
      expectValid('nightly-2025-10-01', '1.92.0-nightly', '2025-09-30');
      expectValid('nightly-2025-10-01', '1.92.0-nightly', '2025-10-01');
    });

    test('accepts a dated nightly across a month boundary', () {
      expectValid('nightly-2025-03-01', '1.87.0-nightly', '2025-02-28');
    });

    test('rejects other builds of a dated nightly', () {
      expectInvalid('nightly-2025-10-01', '1.92.0-nightly', '2025-09-29');
      expectInvalid('nightly-2025-10-01', '1.92.0-beta.1', '2025-09-30');
      expectInvalid('nightly-2025-10-01', '1.91.0', '2025-09-30');
    });

    test('accepts a dated beta', () {
      expectValid('beta-2025-10-01', '1.91.0-beta.5', '2025-09-30');
    });

    test('rejects a channel it cannot check', () {
      expectInvalid('1.90.0-x86_64-unknown-linux-gnu', '1.90.0', '2025-09-14');
    });
  });
}
