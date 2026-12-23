import 'dart:convert';

import 'package:meta/meta.dart';
import 'package:native_toolchain_rust/src/exception.dart';
import 'package:native_toolchain_rust/src/process_runner.dart';

/// Invokes `cargo` from the toolchain in the crate's `rust-toolchain.toml`.
///
/// Create one with [CreateCargoRunner.createCargoRunner],
/// which checks the toolchain before handing back the runner for it.
@internal
sealed class CargoRunner {
  const CargoRunner(this.processRunner);

  final ProcessRunner processRunner;

  Future<String> invoke(
    List<String> arguments, {
    String? workingDirectory,
    Map<String, String>? environment,
  });
}

/// Invokes `cargo` through rustup, which uses the pinned toolchain.
@internal
final class RustupCargoRunner extends CargoRunner {
  const RustupCargoRunner(super.processRunner, this.toolchainChannel);

  final String toolchainChannel;

  @override
  Future<String> invoke(
    List<String> arguments, {
    String? workingDirectory,
    Map<String, String>? environment,
  }) => processRunner.invokeRustup(
    ['run', toolchainChannel, 'cargo', ...arguments],
    workingDirectory: workingDirectory,
    environment: environment,
  );
}

/// Invokes the `cargo` on the `PATH`, for toolchains managed some other way,
/// such as by Nix.
@internal
final class OnPathCargoRunner extends CargoRunner {
  const OnPathCargoRunner(super.processRunner);

  @override
  Future<String> invoke(
    List<String> arguments, {
    String? workingDirectory,
    Map<String, String>? environment,
  }) => processRunner.invoke(
    'cargo',
    arguments,
    workingDirectory: workingDirectory,
    environment: environment,
  );
}

@internal
extension CreateCargoRunner on ProcessRunner {
  /// Gives the [CargoRunner] for [toolchainChannel], once it's ready.
  Future<CargoRunner> createCargoRunner({
    required String toolchainChannel,
    required String crateDirectory,
    required Map<String, String> environment,
  }) async {
    if (await hasRustup()) {
      // NOTE: invoking rustup automatically downloads the toolchain
      // in rust-toolchain.toml, if not already downloaded.
      logger.info('Ensuring $toolchainChannel is installed');
      final showToolchainOutput = await invokeRustup([
        'show',
        'active-toolchain',
      ], workingDirectory: crateDirectory);
      logger.config(showToolchainOutput);
      return RustupCargoRunner(this, toolchainChannel);
    }

    logger.info('rustup not found; checking the toolchain on PATH');
    final rustcVersion = await invoke(environment['RUSTC'] ?? 'rustc', [
      '-vV',
    ], environment: environment);
    validateToolchainVersion(
      toolchainChannel: toolchainChannel,
      rustcVersion: rustcVersion,
    );
    return OnPathCargoRunner(this);
  }
}

/// Throws a [RustValidationException] unless [rustcVersion],
/// the output of `rustc -vV`, is from [toolchainChannel]:
/// its release for a version such as `1.90.0` or `1.90`,
/// or its nightly or beta for a dated channel such as `nightly-2025-10-01`.
@internal
void validateToolchainVersion({
  required String toolchainChannel,
  required String rustcVersion,
}) {
  final fields = {
    for (final line in const LineSplitter().convert(rustcVersion))
      if (line.split(': ') case [final key, final value]) key: value,
  };
  final release = fields['release'] ?? '';
  final commitDate = fields['commit-date'] ?? '';

  final dated = RegExp(
    r'^(nightly|beta)-(\d{4}-\d{2}-\d{2})$',
  ).firstMatch(toolchainChannel);
  final bool matches;
  if (dated != null) {
    // NOTE: a nightly or beta is built from the previous day's commits
    final date = DateTime.parse('${dated[2]}T00:00:00Z');
    final dates = [
      date,
      date.subtract(const Duration(days: 1)),
    ].map((date) => date.toIso8601String().substring(0, 10));
    matches = release.contains('-${dated[1]}') && dates.contains(commitDate);
  } else if (RegExp(r'^\d+\.\d+\.\d+$').hasMatch(toolchainChannel)) {
    matches = release == toolchainChannel;
  } else if (RegExp(r'^\d+\.\d+$').hasMatch(toolchainChannel)) {
    matches =
        release.startsWith('$toolchainChannel.') && !release.contains('-');
  } else {
    throw RustValidationException([
      '''
rustup isn't installed, and the `$toolchainChannel` channel in rust-toolchain.toml can't be checked against the toolchain on your PATH.
Please specify a version (e.g., `1.90.0`) or a dated nightly or beta (e.g., `nightly-2025-10-01`), or install rustup.
For more information, see https://github.com/GregoryConrad/native_toolchain_rust?tab=readme-ov-file#without-rustup''',
    ]);
  }

  if (!matches) {
    throw RustValidationException([
      '''
rustup isn't installed, and the Rust toolchain on your PATH ($release, from $commitDate) isn't the `$toolchainChannel` that rust-toolchain.toml specifies.
Please put that toolchain on your PATH, or install rustup.
For more information, see https://github.com/GregoryConrad/native_toolchain_rust?tab=readme-ov-file#without-rustup''',
    ]);
  }
}
