import { TimeToFirstDrawRenderable } from "@romatui/core"
import { createElement } from "react"
import { extend } from "./components/index.js"
import type { ExtendedComponentProps } from "./types/components.js"

declare module "@romatui/react" {
  interface RomaTuiComponents {
    "time-to-first-draw": typeof TimeToFirstDrawRenderable
  }
}

extend({ "time-to-first-draw": TimeToFirstDrawRenderable })

export type TimeToFirstDrawProps = ExtendedComponentProps<typeof TimeToFirstDrawRenderable>

export const TimeToFirstDraw = (props: TimeToFirstDrawProps) => {
  return createElement("time-to-first-draw", props)
}
