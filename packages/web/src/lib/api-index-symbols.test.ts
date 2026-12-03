import { expect, test } from "bun:test"

import { documentedSymbols } from "./api-index-symbols"

const source = `
## Entry point index

| Package entry point | Runtime | Canonical documentation |
| --- | --- | --- |
| \`@romatui/core\` | Bun | [Renderer](/docs/core-concepts/renderer) |

## \`@romatui/core\`

### Renderer

| Area | Symbols | Class | Canonical documentation |
| --- | --- | --- | --- |
| Renderer | \`CliRenderer\`, \`createCliRenderer()\` | Supported | [Renderer](/docs/core-concepts/renderer#setup) |
| Leak | All runtime values from \`@romatui/react\` | Implementation | [Renderer](/docs/core-concepts/renderer) |
| Union | \`A \\| B\` | Supported | [Types](/docs/types) |

## Other \`@romatui/core\` entry points

### Testing

\`@romatui/core/testing\` works in Bun and Node.js.

| Area | Symbols | Class | Canonical documentation |
| --- | --- | --- | --- |
| Setup | \`createTestRenderer\` | Supported | [Testing](/docs/core-concepts/testing) |

### Yoga

\`@romatui/core/yoga\` works everywhere. See [Yoga API](/docs/reference/yoga).

| Purpose | Symbols | Class |
| --- | --- | --- |
| Objects | \`Node\` | Advanced |

### Runtime plugin support

| Package entry point | Symbols | Class | Canonical documentation |
| --- | --- | --- | --- |
| \`@romatui/core/runtime-plugin\` | \`createRuntimePlugin\` | Advanced | [Runtime modules](/docs/extend/runtime-plugins) |

## \`romatui.h\`

The npm API and the C ABI are separate surfaces. See [C](/docs/native/c).

| Area | Symbols | Canonical documentation |
| --- | --- | --- |
| Contexts | \`ot_context_create\`, \`OT_OK\` | [Resources](/docs/native/resources#contexts) |
`

test("documented symbols take their module from the section or the row and their page from the row", () => {
  expect(documentedSymbols(source)).toEqual([
    { module: "@romatui/core", name: "CliRenderer", page: "/docs/core-concepts/renderer" },
    { module: "@romatui/core", name: "createCliRenderer", page: "/docs/core-concepts/renderer" },
    { module: "@romatui/core/testing", name: "createTestRenderer", page: "/docs/core-concepts/testing" },
    { module: "@romatui/core/yoga", name: "Node", page: "/docs/reference/yoga" },
    { module: "@romatui/core/runtime-plugin", name: "createRuntimePlugin", page: "/docs/extend/runtime-plugins" },
    { module: "romatui.h", name: "ot_context_create", page: "/docs/native/resources" },
    { module: "romatui.h", name: "OT_OK", page: "/docs/native/resources" },
  ])
})
