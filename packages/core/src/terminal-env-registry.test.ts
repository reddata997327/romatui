import { expect, test } from "bun:test"

import { envRegistry, generateEnvMarkdown } from "./lib/env.js"
import "./zig.js"

test("native terminal environment registrations match native string semantics", () => {
  for (const name of ["ROMATUI_FORCE_WCWIDTH", "ROMATUI_FORCE_UNICODE", "ROMATUI_GRAPHICS", "ROMATUI_FORCE_NOZWJ"]) {
    expect(envRegistry[name]?.type).toBe("string")
    expect(envRegistry[name]?.default).toBeUndefined()
    expect(envRegistry[name]?.required).toBe(false)
  }
  expect(envRegistry.ROMATUI_LIB_PATH).toMatchObject({ type: "string", default: "" })

  const generated = generateEnvMarkdown()
  expect(generated).toContain("## ROMATUI_FORCE_WCWIDTH")
  expect(generated).toContain("**Default:** *unset*")
  expect(generated).toContain("Control Kitty and Sixel graphics detection")
})
