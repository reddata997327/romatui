import type { RuntimeModuleEntry } from "@romatui/core/runtime-plugin"
import * as threeRuntime from "@romatui/three"

export const runtimeModules = {
  "@romatui/three": threeRuntime,
} satisfies Record<string, RuntimeModuleEntry>
