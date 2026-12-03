<!-- Keep the project introduction aligned with the repository README and romatui.com. -->

<p align="center">
  <a href="https://romatui.com">
    <img alt="RomaTui logo" src="https://romatui.com/romatui-logo-auto.svg" width="270" />
  </a>
</p>

<div align="center">
    <a href="https://www.npmjs.com/package/@romatui/core"><img alt="npm version" src="https://img.shields.io/npm/v/@romatui/core?style=flat-square" /></a>
    <a href="https://github.com/anomalyco/romatui/actions/workflows/build-core.yml"><img alt="Core build status" src="https://img.shields.io/github/actions/workflow/status/anomalyco/romatui/build-core.yml?style=flat-square&branch=main" /></a>
</div>

RomaTui is a library to build terminal user interfaces.

- It is written in Zig, with a C API.
- You write Rust, TypeScript, React, or Solid.
- You arrange boxes and text with flexbox.
- You add selects, inputs, and scroll boxes with keyboard and mouse controls.
- You can play videos and sounds, show images, and render 3D graphics.

OpenCode uses RomaTui in production for millions of users.

[Website](https://romatui.com) | [Documentation](https://romatui.com/docs) | [Packages](https://romatui.com/packages)

## RomaTui Core

`@romatui/core` supplies the renderer and TypeScript API. You use imperative renderables and events directly. The
TypeScript packages call native Zig through an internal foreign function interface (FFI) boundary.

```typescript
import { TextRenderable, createCliRenderer } from "@romatui/core"

const renderer = await createCliRenderer({ exitOnCtrlC: true })

renderer.root.add(new TextRenderable(renderer, { content: "Hello, RomaTui!" }))
```

`exitOnCtrlC: true` calls `renderer.destroy()` when the user presses Ctrl+C. The code that creates the renderer must
call `renderer.destroy()` on every other shutdown path.

Install the package:

```bash
bun add @romatui/core
```

Then build your first app with the [quickstart](https://romatui.com/docs/getting-started/quickstart).

## Runtime and platform support

`@romatui/core` runs on Bun 1.3.14 or later, or on Node.js 26.4.0 or later with ECMAScript modules (ESM) and
`--experimental-ffi`.

Use Bun 1.4.0 or later on native Windows arm64.

The native ABI and the generated platform packages, such as `@romatui/core-linux-x64`, are internal distribution
surfaces, not application APIs.

## AI agent skill

Install the RomaTui documentation as a skill for your AI coding assistant with [`npx skills`](https://skills.sh):

```bash
npx skills add https://romatui.com --skill romatui
```

Add `-g` to install the skill globally. The skill matches the latest release, and `npx skills update` moves it to each
new release. Install from `https://romatui.com/docs/next` to follow the main branch. A skill installed with
`npx skills add anomalyco/romatui` follows the main branch; run the command above to switch it to releases.

## License

RomaTui is licensed under the [MIT License](https://github.com/anomalyco/romatui/blob/main/LICENSE).
