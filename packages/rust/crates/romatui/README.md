# romatui

A terminal UI framework for Rust, built on [RomaTui](https://romatui.com)'s
native renderer, without JavaScript: widgets, an event loop, focus, keyboard
and mouse input, timers, and a test harness that needs no terminal.

```sh
cargo add romatui
```

The crate is published as `romatui` from the first release after 0.9.5;
versions 0.9.4 and 0.9.5 were published as `anomalyco-romatui`.

The crate links RomaTui's native library but does not build it. Download
`romatui-native-v<version>-<platform>.zip` from the
[GitHub release](https://github.com/anomalyco/romatui/releases) with the same
version as the crate, extract it into a directory of its own, and set
`ROMATUI_LIB_DIR` to that directory's absolute path.
[Install, link, and ship](https://romatui.com/docs/bindings/rust/install)
covers the platforms, features, static and shared linking, and the license
notices to ship. The guide is [Rust](https://romatui.com/docs/bindings/rust).

The crate is MIT-licensed. The native library includes FFmpeg, licensed under
LGPL-2.1-or-later; see
[`romatui-sys`](https://crates.io/crates/romatui-sys).
