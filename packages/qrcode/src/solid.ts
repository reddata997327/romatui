import { extend } from "@romatui/solid/components"
import { QRCodeRenderable } from "./renderables/QRCode.js"

declare module "@romatui/solid" {
  interface RomaTuiComponents {
    qr_code: typeof QRCodeRenderable
  }
}

export function registerQRCode(): void {
  extend({ qr_code: QRCodeRenderable })
}

export * from "./index.js"
