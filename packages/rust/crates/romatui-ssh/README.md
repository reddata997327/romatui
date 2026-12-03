# romatui-ssh

Serve [RomaTui](https://romatui.com) apps over SSH, one app per session. Each
session runs its app on a thread of its own, with input, output, and window
size from the SSH channel.

```sh
cargo add romatui-ssh
cargo add romatui
```

Like `romatui`, this crate needs RomaTui's native library: see
[Install, link, and ship](https://romatui.com/docs/bindings/rust/install). The
guide is [Serve over SSH](https://romatui.com/docs/bindings/rust/ssh).

MIT-licensed.
