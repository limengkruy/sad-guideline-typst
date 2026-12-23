#import "../../../../../lib/ui.typ": *

#let node = "sad/tab-scanned-document/scanned-document"
#let meta = node-meta(node)
#let title = meta.title
#let overview = node-md(node, "description-and-introduction")
#let filling-condition = node-md(node, "filling-condition")
#let filling-method = node-md(node, "filling-method-and-data-validation")
#let cross-field = node-md(node, "cross-field-validation-rules")
#let reference-code = node-md(node, "reference-codes-and-explanations")
#let example = node-examples(node, draw: sad-scanned-document-ui, columns: (
  attachment-list: ("file-type", "file-name", "uploaded"),
))
#let common-error = node-md(node, "common-errors")
#let note = node-md(node, "notes")
#let reference-document = node-md(node, "references")

// ============ Content Generation ============

#let content = [
  // === #{title}
  #overview
  #align(center)[#sad-scanned-document-ui()]
  #generate-sad-explanation(filling-condition, filling-method, cross-field, reference-code, example, common-error, note, reference-document)
]