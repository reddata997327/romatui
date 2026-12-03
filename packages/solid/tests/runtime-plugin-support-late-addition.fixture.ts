import { plugin as registerPlugin } from "bun"
import { runtimeModules as keymapRuntimeModules } from "@romatui/keymap/runtime-modules"
import { ensureRuntimePluginSupport } from "@romatui/solid/runtime-plugin-support/configure"
import { resetSolidTransformPluginState } from "../scripts/solid-plugin.js"

registerPlugin.clearAll()
resetSolidTransformPluginState()

try {
  await import("@romatui/solid/runtime-plugin-support")
  ensureRuntimePluginSupport({ additional: keymapRuntimeModules })
} catch (error) {
  console.log(error instanceof Error ? error.message : String(error))
} finally {
  registerPlugin.clearAll()
}
