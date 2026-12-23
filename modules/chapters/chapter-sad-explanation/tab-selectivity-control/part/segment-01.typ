#import "../../../../../lib/ui.typ": *

#let node = "sad/tab-selectivity-control/selectivity-control"
#let meta = node-meta(node)
#let title = meta.title
#let overview = node-md(node, "description-and-introduction")
#let filling-condition = node-md(node, "filling-condition")
#let filling-method = node-md(node, "filling-method-and-data-validation")
#let cross-field = node-md(node, "cross-field-validation-rules")
#let reference-code = node-md(node, "reference-codes-and-explanations")
#let example = node-examples(node, draw: sad-selectivity-control-ui, columns: (
  control-list: ("assigned-section", "assigned-officer", "officer-type", "selection-criteria", "begin-control-date", "customs-intervention", "inspection-plan", "result", "release-indicator", "pck-for-examination", "container", "work-completed", "phase"),
))
#let common-error = node-md(node, "common-errors")
#let note = node-md(node, "notes")
#let reference-document = node-md(node, "references")

// ============ Content Generation ============

#let content = [
  // === #{title}
  #overview
  #align(center)[#sad-selectivity-control-ui()]
  #generate-sad-explanation(filling-condition, filling-method, cross-field, reference-code, example, common-error, note, reference-document)
]