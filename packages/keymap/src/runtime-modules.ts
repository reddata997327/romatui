import type { RuntimeModuleEntry, RuntimeModuleExports } from "@romatui/core/runtime-plugin"
import * as keymap from "@romatui/keymap"
import * as keymapExtras from "@romatui/keymap/extras"
import * as keymapGraphExtra from "@romatui/keymap/extras/graph"
import * as keymapAddons from "@romatui/keymap/addons"
import * as keymapOpenTuiAddons from "@romatui/keymap/addons/romatui"
import * as keymapHtml from "@romatui/keymap/html"
import * as keymapOpenTui from "@romatui/keymap/romatui"

const loadKeymapReact = async (): Promise<RuntimeModuleExports> => {
  return (await import("@romatui/keymap/react")) as RuntimeModuleExports
}

const loadKeymapSolid = async (): Promise<RuntimeModuleExports> => {
  return (await import("@romatui/keymap/solid")) as RuntimeModuleExports
}

export const runtimeModules = {
  "@romatui/keymap": keymap,
  "@romatui/keymap/extras": keymapExtras,
  "@romatui/keymap/extras/graph": keymapGraphExtra,
  "@romatui/keymap/addons": keymapAddons,
  "@romatui/keymap/addons/romatui": keymapOpenTuiAddons,
  "@romatui/keymap/html": keymapHtml,
  "@romatui/keymap/romatui": keymapOpenTui,
  "@romatui/keymap/react": loadKeymapReact,
  "@romatui/keymap/solid": loadKeymapSolid,
} satisfies Record<string, RuntimeModuleEntry>
