# @romatui/qrcode

QR code encoder and renderable for RomaTui.

```ts
import { createCliRenderer } from "@romatui/core"
import { QRCodeRenderable } from "@romatui/qrcode"

const renderer = await createCliRenderer()
renderer.root.add(
  new QRCodeRenderable(renderer, {
    content: "https://romatui.com",
    quietZone: 4,
    scale: 2,
  }),
)
```

React JSX support is registered explicitly:

```tsx
import { registerQRCode } from "@romatui/qrcode/react"

registerQRCode()
```

Solid JSX support is registered explicitly:

```tsx
import { registerQRCode } from "@romatui/qrcode/solid"

registerQRCode()
```
