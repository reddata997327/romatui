<p align="center">
  <a href="https://romatui.com">
    <img alt="RomaTui logo" src="https://romatui.com/romatui-logo-auto.svg" width="270" />
  </a>
</p>

<div align="center">
    <a href="https://www.npmjs.com/package/@romatui/core"><img alt="npm version" src="https://img.shields.io/npm/v/@romatui/core?style=flat-square" /></a>
    <a href="https://github.com/anomalyco/romatui/actions/workflows/build-core.yml"><img alt="Core build status" src="https://img.shields.io/github/actions/workflow/status/anomalyco/romatui/build-core.yml?style=flat-square&branch=main" /></a>
    <a href="https://opencode.ai"><picture><source media="(prefers-color-scheme: dark)" srcset="https://opencode.ai/brand/badges/opencode-built-with-g-dark-20.svg"><img alt="Built with OpenCode" src="https://opencode.ai/brand/badges/opencode-built-with-g-light-20.svg" height="20" /></picture></a>
</div>

RomaTui is a library to build terminal user interfaces.

- It is written in Zig, with a C API.
- You write Rust, TypeScript, React, or Solid.
- You arrange boxes and text with flexbox.
- You add selects, inputs, and scroll boxes with keyboard and mouse controls.
- You can play videos and sounds, show images, and render 3D graphics.

OpenCode uses RomaTui in production for millions of users.

[Website](https://romatui.com) | [Documentation](https://romatui.com/docs) | [Packages](https://romatui.com/packages)

## Packages

- [`@romatui/core`](packages/core) - Native terminal UI library with TypeScript bindings.
- [`@romatui/react`](packages/react) - React renderer for building terminal user interfaces with RomaTui Core.
- [`@romatui/solid`](packages/solid) - Solid renderer for building terminal user interfaces with RomaTui Core.
- [`@romatui/keymap`](packages/keymap) - Key binding and command routing library for terminal and browser applications.
- [`@romatui/qrcode`](packages/qrcode) - QR code encoder and renderable with React and Solid surfaces.
- [`@romatui/three`](packages/three) - Three.js WebGPU renderer for RomaTui.
- [`@romatui/ssh`](packages/ssh) - SSH server integration for RomaTui applications.
- [`packages/rust`](packages/rust) - Rust crates: a terminal UI framework on the native renderer, its C ABI bindings,
  and SSH serving. Depend on them through Git at a release tag and link that release's native archive; see the
  [Rust guide](https://romatui.com/docs/bindings/rust).

**Private packages**

- [`@romatui/native`](packages/native) - Private workspace with the Zig implementation, native tests, and benchmarks.
- [`@romatui/examples`](packages/examples) - Private workspace with example applications and a standalone examples executable.
- [`@romatui/web`](packages/web) - Private workspace with the documentation website and the AI agent skill.

## AI agent skill

Install the RomaTui documentation as a skill for your AI coding assistant with [`npx skills`](https://skills.sh):

```bash
npx skills add https://romatui.com --skill romatui
```

Add `-g` to install the skill globally. The skill matches the latest release, and `npx skills update` moves it to each
new release. Install from `https://romatui.com/docs/next` to follow the main branch. A skill installed with
`npx skills add anomalyco/romatui` follows the main branch; run the command above to switch it to releases.

## Development

Development requires Bun 1.4.1 or later and Zig 0.17.1.

See [AGENTS.md](AGENTS.md) for engineering, tooling, and verification conventions.

```bash
bun install
```

Run package scripts from their package directory. Run `bun run build` from the repository root after you change
native code or cross-package build outputs. Ordinary TypeScript changes do not require a root build.

Run repository tests and static checks from the repository root:

```bash
bun run test
bun run fmt:check
bun run lint
```

To link the source packages into a Bun-managed project, install that project's dependencies, then run
`./scripts/link-romatui-dev.sh /path/to/project` from the repository root. Add `--react` or `--solid` when needed.

## Contributing

RomaTui is open for contributions.

## License

RomaTui is licensed under the [MIT License](LICENSE).
