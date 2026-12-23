#import "../layout/theme.typ": *
#import "../layout/template.typ": *

#let filling-area(value, width, height: 100%) = (
  box(
    width: width,
    height: height,
    stroke: (
      top: none,
      bottom: table-border-size + sad-table-border-color-secondary,
      left: none,
      right: none,
    ),
  )[#text(fill: body-font-color)[#value]]
)

#let filling-area-box(value, width, y-inset: 5pt, x-inset: 5pt) = (
  box(
    width: width,
    stroke: (
      top: none,
      bottom: table-border-size + sad-table-border-color-secondary,
      left: none,
      right: none,
    ),
    inset: (y: y-inset, x: x-inset),
  )[#text(fill: body-font-color)[#value]]
)

#let blank-box(width, height: 100%) = (
  box(
    width: width,
    height: height
  )
)

#let checkbox(checked: false) = {
  let checkmark = "☐"
  if checked == true {
    checkmark = "🗹"
  }
  [#checkmark]
}

// While true, placeholders render empty: example drawings filled from data
// leave the fields they have no value for blank instead of showing "(n)".
#let hide-placeholders = state("hide-placeholders", false)

#let gray-out-text(text_) = context {
  if hide-placeholders.get() { return }
  align(center)[
    #text(
      fill: luma(65%),
    )[#text_]
  ]
}


#let small-v-gap-table = 0.5em