// Declaration-build shim: tsconfig.build maps @romatui/react here so qrcode
// can emit d.ts for its React entrypoint without importing framework sources.
import type { BaseRenderable, RenderContext } from "@romatui/core"

export type RenderableConstructor<TRenderable extends BaseRenderable = BaseRenderable> = new (
  ctx: RenderContext,
  options: any,
) => TRenderable

export interface RomaTuiComponents {
  [componentName: string]: RenderableConstructor
}

export function extend<T extends Record<string, RenderableConstructor>>(objects: T): void
