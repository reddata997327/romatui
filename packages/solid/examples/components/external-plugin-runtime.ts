import { runtimeModules as threeRuntimeModules } from "@romatui/three/runtime-modules"
import { ensureRuntimePluginSupport } from "@romatui/solid/runtime-plugin-support/configure"

ensureRuntimePluginSupport({
  additional: threeRuntimeModules,
})
