import { extend } from "@romatui/react"
import { QRCodeRenderable } from "./renderables/QRCode.js"

declare module "@romatui/react" {
  interface RomaTuiComponents {
    "qr-code": typeof QRCodeRenderable
  }
}

export function registerQRCode(): void {
  extend({ "qr-code": QRCodeRenderable })
}

export * from "./index.js"
