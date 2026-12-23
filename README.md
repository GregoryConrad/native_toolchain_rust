# 🧱 `native_toolchain_rust` 🦀

[![Build Status](https://github.com/GregoryConrad/native_toolchain_rust/actions/workflows/build.yml/badge.svg)](https://github.com/GregoryConrad/native_toolchain_rust/actions)
[![Github Stars](https://img.shields.io/github/stars/GregoryConrad/native_toolchain_rust.svg?style=flat&logo=github&colorB=deeppink&label=stars)](https://github.com/GregoryConrad/native_toolchain_rust)
[![MIT License](https://img.shields.io/badge/license-MIT-purple.svg)](https://opensource.org/licenses/MIT)

---

Rust support for Dart's [build hooks](https://dart.dev/tools/hooks).

## Why native_toolchain_rust?
1. It's opinionated.
   That might sound bad, but it's opinionated in the way that _keeps you from shooting yourself in the foot_.
2. Does more with less.
   The API is incredibly easy to use: the only thing you _need_ to provide is `assetName`,
   and the rest is auto-magically figured out.
   (But you can still tweak the functionality as much as you need to!)


## Getting Started
1. Install [rustup](https://rustup.rs), for Rust, on your development computer
   (if you are a library author, consumers of your package will have to do the same)
2. Run `flutter pub add native_toolchain_rust hooks` for Flutter or `dart pub add native_toolchain_rust hooks` for Dart-only
3. See [Code Setup](#code-setup)


## Code Setup
`native_toolchain_rust` will look (by default) for `native/` or `rust/` (customizable)
in your Dart package's root.
If you haven't already, create a `Cargo.toml` and `rust-toolchain.toml` in your chosen Rust directory;
keep reading for what these two files must contain
(but don't worry if you forget, you'll get a helpful error message).

### `hook/build.dart`
```dart
import 'package:hooks/hooks.dart';
import 'package:native_toolchain_rust/native_toolchain_rust.dart';

void main(List<String> args) async {
  await build(args, (input, output) async {
    await RustBuilder(
      assetName: 'src/my_ffi_bindings.g.dart',
      // ...maybe enable some Cargo features or something in here too
    ).run(input: input, output: output);
  });
}
```

### `Cargo.toml`
Keep at least the following in your `Cargo.toml`.
```toml
[package]
name = "my-crate-name" # pick a name, doesn't matter

[lib]
crate-type = ["cdylib"] # THIS IS IMPORTANT!
# Add "staticlib" too only if your build may request static linking.
```

### `rust-toolchain.toml`
Keep at least the following in your `rust-toolchain.toml`.
```toml
[toolchain]
# WARNING: *do not* use `stable`, `beta`, or `nightly` (alone) for the channel!
# You must specify a version number/date in order to ensure reproducible builds.
channel = "1.90.0" # or newer. another example: `nightly-2025-01-01`

# The targets you want to support; these are the default:
targets = [
  # Android
  "armv7-linux-androideabi",
  "aarch64-linux-android",
  "x86_64-linux-android",

  # iOS (device + simulator)
  "aarch64-apple-ios",
  "aarch64-apple-ios-sim",
  "x86_64-apple-ios",

  # Windows
  "aarch64-pc-windows-msvc",
  "x86_64-pc-windows-msvc",

  # Linux
  "aarch64-unknown-linux-gnu",
  "x86_64-unknown-linux-gnu",

  # macOS
  "aarch64-apple-darwin",
  "x86_64-apple-darwin",
]
```

### Without rustup
If rustup isn't installed, the `cargo` on your `PATH` builds your crate instead,
for toolchains managed some other way, such as by Nix.
It must be the exact toolchain your `rust-toolchain.toml` specifies, which the build checks,
and needs the standard library for each target you build.
With Nix, [rust-overlay](https://github.com/oxalica/rust-overlay) (`rust-bin.fromRustupToolchainFile`)
or [fenix](https://github.com/nix-community/fenix) (`fromToolchainFile`)
can provide that toolchain from your `rust-toolchain.toml`.

### Android 16 KB page sizes
On `aarch64-linux-android` and `x86_64-linux-android`, your library is linked to support
[16 KB page sizes](https://developer.android.com/guide/practices/page-sizes),
even with NDKs older than r28.
If you set your own `rustflags` (in `RUSTFLAGS` or a Cargo config),
add `-C link-arg=-Wl,-z,max-page-size=16384` to them for these targets.
