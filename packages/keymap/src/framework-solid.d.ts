// Declaration-build shim: tsconfig.build maps @romatui/solid here so keymap
// can emit d.ts for its Solid entrypoint without importing framework sources.
import type { CliRenderer } from "@romatui/core"

export function useRenderer(): CliRenderer
