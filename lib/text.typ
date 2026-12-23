#import "../layout/theme.typ": *
#import "../layout/template.typ": *
#import "area.typ": hide-placeholders

// Space Character settings
#let space-character = " "
#let blank-character = "​"

#let colon-character = "៖"

// SAD Guideline settings
#let filling-condition-text = "លក្ខខណ្ឌបំពេញ"
#let filling-method-text = "របៀបនៃការបំពេញ"
#let cross-field-text = "ភាពស៊ីសង្វាក់ជាមួយប្រអប់ដទៃ"
#let reference-code-text = "កូដយោង"
#let reference-code-and-description-text = "កូដយោង និងសេចក្ដីពន្យល់"
#let example-text = "ឧទាហរណ៍"
#let common-error-text = "កំហុសដែលមានជាចំបង"
#let note-text = "កំណត់ចំណាំ"
#let reference-document-text = "ឯកសារយោង"


#let filling-condition-option = (
  required: "តម្រូវឱ្យបំពេញ",
  optional: "អាចបំពេញឬមិនបំពេញ",
  not-applicable: "មិនអាចអនុវត្តបាន",
  autocomplete: "បំពេញដោយស្វ័យប្រវត្តិ",
  not-available: "មិនសម្រាប់បំពេញ",
  conditional: "បំពេញតាមករណីជាក់ស្ដែង",
)

// SAD
#let sad-bullet-marker-1 = "◉"
#let sad-bullet-marker-2 = "•"
#let sad-bullet-marker-3 = "☉"
#let sad-bullet-marker-4 = "◦"
#let sad-bullet-marker-5 = "-"

#let sad-bullet-marker(level) = {
  let marker = sad-bullet-marker-1
  if level == 2 {
    marker = sad-bullet-marker-2
  } else if level == 3 {
    marker = sad-bullet-marker-3
  } else if level == 4 {
    marker = sad-bullet-marker-4
  } else if level == 5 {
    marker = sad-bullet-marker-5
  }
  [#text(fill: sad-bullet-color,
  size: sad-bullet-size,)[#marker]]
}

#let sad-bullet-explanation-title(title) = {
  [#text(
    font: sad-bullet-font,
    weight: sad-bullet-font-weight,
    size: sad-bullet-font-size,
    fill: sad-bullet-font-color,
  )[#title#colon-character]]
}

#let box-light-color(value) = {
  set par(first-line-indent: (amount: 0em, all: true))
  box(
    stroke: accent-color,
    fill: accent-color-light,
    inset: 5pt,
    outset: 5pt,
    radius: 5pt,
    width: 100%
  )[#value]
}

#let box-warning-color(value) = {
  set par(first-line-indent: (amount: 0em, all: true))
  box(
    stroke: warning-color,
    fill: warning-color-light,
    inset: 5pt,
    outset: 5pt,
    radius: 5pt,
    width: 100%
  )[#value]
}

// true when content has nothing visible: none, "", [], or only spaces / breaks (also inside
// styled content, e.g. a whitespace-only .md or .typ wrapped by content-rules)
#let _sequence = [].func()   // not [a b]: that merges into one text element
#let _space = [ ].func()
#let is-blank(c) = {
  if c == none { return true }
  if type(c) == str { return c.trim() == "" }
  if type(c) != content { return false }
  let f = c.func()
  if c == [] or f == _space or f == parbreak or f == linebreak { return true }
  if f == text { return c.text.trim() == "" }
  if f == _sequence { return c.children.all(is-blank) }
  if c.has("child") { return is-blank(c.child) }  // styled
  false
}

#let generate-sad-explanation(filling-condition, filling-method, cross-field, reference-code, example, common-error, note, reference-document) = {
  set list(
    marker: (
      [#sad-bullet-marker(1)],
      [#sad-bullet-marker(2)],
      [#sad-bullet-marker(3)],
      [#sad-bullet-marker(4)],
      [#sad-bullet-marker(5)]
    ),
    indent: bullet-margin,
    body-indent: bullet-text-indent,
    spacing: line-spacing,
  )

  if not is-blank(filling-condition) {
    [- #sad-bullet-explanation-title(filling-condition-text) #filling-condition]
  }
  if not is-blank(filling-method) {
    [- #sad-bullet-explanation-title(filling-method-text) #filling-method]
  }
  if not is-blank(cross-field) {
    [- #sad-bullet-explanation-title(cross-field-text) #cross-field]
  }
  if not is-blank(reference-code) {
    [- #sad-bullet-explanation-title(reference-code-and-description-text) #reference-code]
  }
  if not is-blank(common-error) {
    [- #sad-bullet-explanation-title(common-error-text) #common-error]
  }
  if not is-blank(example) {
    [- #sad-bullet-explanation-title(example-text) #example]
  }
  if not is-blank(note) {
    v(6pt)
    box-warning-color([#sad-bullet-explanation-title(note-text) #note])
  }
  if not is-blank(reference-document) {
    v(6pt)
    box-light-color([#sad-bullet-explanation-title(reference-document-text) #reference-document])
  }
}

// ============ Content loaded from content/v1 (built by scripts/chunk_content.py) ============
#import "@preview/cmarker:0.1.8"
#import "@preview/mitex:0.2.6": mitex  // LaTeX math in the markdown ($...$, $$...$$); 0.2.5 fails on Typst 0.15

// Content version and language the document reads. Override at build time with
//   typst compile --root . --input content-root=content/v2/kh main.typ
// (no leading slash needed: Git Bash would turn "/content/…" into a Windows path)
#let content-root = {
  let r = sys.inputs.at("content-root", default: "content/v1/kh").trim("/")
  "/" + r + "/"
}

// Node metadata: code, title, type, parent, order, children, files.
#let node-meta(node) = json(content-root + node + "/_meta.json")

// Extra tags usable in the markdown (the text inside is still markdown):
//   <tracking value="-0.05em">…</tracking>  -> #text(tracking: -0.05em)[…]  (negative condenses, positive expands)
#let md-html-tags = (
  tracking: ("normal", (attrs, body) => {
    let v = attrs.at("value", default: "0em").trim()
    if not v.ends-with("em") { panic("<tracking value=\"" + v + "\">: value must be in em, e.g. -0.05em") }
    text(tracking: float(v.slice(0, -2)) * 1em, body)
  }),
)

// Look of content sections, whether they come from .md or .typ (pandoc output).
#let content-rules(body) = {
  // headings in a section render as bold lines, kept out of the outline
  set heading(outlined: false, bookmarked: false, numbering: none)
  show heading: it => block(strong(it.body))
  // math: Latin from the math font, Khmer (e.g. inside \text{...}) from the body font
  show math.equation: set text(font: ("New Computer Modern Math", body-font))
  // pandoc wraps tables in a figure, which can't break across pages: use the table itself
  show figure.where(kind: table): it => it.body
  body
}

// Markdown source as content; [] when empty.
#let md-render(src) = {
  let src = src.trim()
  if src == "" { return [] }
  content-rules(cmarker.render(src, math: mitex, html: md-html-tags))
}

// A markdown file as content; [] when the file is empty.
#let md-file(path) = md-render(read(path))

// Plain text as content: blank lines separate paragraphs, single newlines are line breaks.
#let txt-render(src) = {
  let src = src.trim()
  if src == "" { return [] }
  src.split(regex("\\n\\s*\\n")).map(p => p.split("\n").map(l => l.trim()).join(linebreak())).join(parbreak())
}

// Which file a section is read from: "typ" (default), "md" or "txt".
// "typ" needs a .typ for every section: content/v2 has them, content/v1 does not.
// For the whole document change it here, or at build time:
//   typst compile --root . --input content-format=typ main.typ
// For one section pass format: to node-md / node-examples.
// A .typ section is included as is: it imports what it needs with root paths, e.g.
//   #import "/lib/text.typ": *
#let content-format = sys.inputs.at("content-format", default: "typ")
#let content-formats = ("md", "typ", "txt")

// `base` is the file path without its extension.
#let render-file(base, format) = {
  if format == "md" { md-file(base + ".md") }
  else if format == "txt" { txt-render(read(base + ".txt")) }
  else if format == "typ" { content-rules(include base + ".typ") }
  else { panic("content format must be one of " + repr(content-formats) + ", got " + repr(format)) }
}

// A node's section, e.g. node-md("sad/tab-sad/declarant", "notes")
// or node-md("sad/tab-sad/declarant", "notes", format: "typ") to read notes.typ instead.
// [] when the section is blank (e.g. a .typ with only whitespace), so `!= []` checks work too.
#let node-md(node, name, format: auto) = {
  let body = render-file(
    content-root + node + "/" + name,
    if format == auto { content-format } else { format },
  )
  if is-blank(body) { [] } else { body }
}

// 25920000.0 -> "25,920,000.00"
#let format-amount(x) = {
  let parts = str(calc.abs(calc.round(x, digits: 2))).split(".")
  let digits = parts.at(0).clusters()
  let frac = (parts.at(1, default: "") + "00").slice(0, 2)
  let out = ""
  for (i, d) in digits.enumerate() {
    if i > 0 and calc.rem(digits.len() - i, 3) == 0 { out += "," }
    out += d
  }
  (if x < 0 { "-" } else { "" }) + out + "." + frac
}

// The drawing functions expect strings: ints -> "2025", floats -> amounts, recursively.
#let data-to-strings(v) = {
  if type(v) == int { str(v) }
  else if type(v) == float { format-amount(v) }
  else if type(v) == array { v.map(data-to-strings) }
  else if type(v) == dictionary {
    let out = (:)
    for (k, x) in v { out.insert(k, data-to-strings(x)) }
    out
  }
  else { v }
}

// Rows of dicts -> rows of arrays in the column order a drawing function reads by index.
// In `cols`: a key name, "#" for the row number, none for an empty cell.
#let rows-to-arrays(rows, cols) = rows.enumerate().map(((i, row)) => cols.map(c => {
  if c == "#" { i + 1 } else if c == none { "" } else { row.at(c, default: "") }
}))

// Shrinks `body` to the available width when it is wider (e.g. a fixed-width form drawn
// inside nested bullets), so its columns don't overflow or collapse; otherwise unchanged.
#let fit-width(body) = layout(size => {
  // natural (unconstrained) width: a squeezed table still "fits" but collapses its auto columns
  let w = measure(body).width
  if w <= size.width { return body }
  // lay it out at its natural width, then scale that down to the available width
  scale(size.width / w * 100%, reflow: true, box(width: w, body))
})

// A node's examples: each example's text, then `draw` called with its data.json values.
// `rename` maps a data key to the function's parameter name; map to none to drop it.
// `columns` maps a row-array parameter to its column order (see rows-to-arrays).
// `format`: read each example's content.md, content.typ or content.txt (see content-format).
#let node-examples(node, draw: none, rename: (:), columns: (:), format: auto) = {
  let format = if format == auto { content-format } else { format }
  if format not in content-formats { panic("content format must be one of " + repr(content-formats) + ", got " + repr(format)) }
  let base = content-root + node + "/"
  let examples = node-meta(node).files.at("examples", default: (:))
  // text of an example: md/txt source (its label line can be taken out), typ is included whole
  let render(src, path) = if format == "md" { md-render(src) } else if format == "txt" { txt-render(src) } else if path != none { content-rules(include path) } else { [] }
  let items = ()  // (src: md/txt source, path: content.typ or none, drawing: content) per example
  for (key, files) in examples {
    let dir = "examples/" + key + "/"
    let has-text = (dir + "content.md") in files  // the export writes content.md and content.txt together
    let src = if has-text and format != "typ" { read(base + dir + "content." + format).trim() } else { "" }
    let path = if has-text and format == "typ" { base + dir + "content.typ" } else { none }
    let drawing = []
    if draw != none and (dir + "data.json") in files {
      let args = (:)
      for (k, v) in json(base + dir + "data.json").data {
        let name = rename.at(k, default: k)
        if name != none {
          if name in columns and type(v) == array { v = rows-to-arrays(v, columns.at(name)) }
          args.insert(name, data-to-strings(v))
        }
      }
      if args.len() > 0 {
        // fields the example has no value for stay blank, not "(n)"
        drawing = hide-placeholders.update(true) + align(center, fit-width(draw(..args))) + hide-placeholders.update(false)
      }
    }
    // an example with blank text (whitespace only) and nothing to draw is left out
    if is-blank(render(src, path)) and is-blank(drawing) { continue }
    items.push((src: src, path: path, drawing: drawing))
  }
  if items.len() == 0 { return [] }
  if items.len() == 1 { return render(items.first().src, items.first().path) + items.first().drawing }
  // Several examples: a bullet per example, labelled ឧទាហរណ៍ទី១៖, ឧទាហរណ៍ទី២៖, …
  // A first line like "ឧទាហរណ៍ទី ១៖ subtitle" becomes the label "ឧទាហរណ៍ទី១៖ subtitle".
  let label-re = regex("^[#*_\\s]*" + example-text + "\\s*ទី\\s*[០-៩0-9]+\\s*[៖:]?\\s*")
  let khmer-digits(n) = str(n).clusters().map(d => "០១២៣៤៥៦៧៨៩".clusters().at(int(d))).join()
  items.enumerate().map(((i, it)) => {
    let label = example-text + "ទី" + khmer-digits(i + 1) + colon-character
    let src = it.src
    let first = src.split("\n").first()
    let m = first.match(label-re)
    if m != none {
      let subtitle = first.slice(m.end).replace("`", "").trim(regex("[*_\\s]+"))
      if subtitle != "" { label += " " + subtitle }
      src = src.slice(first.len())
    }
    // h(): a fixed gap; a plain space would be stretched by justification (Khmer lines have few spaces)
    let body = render(src, it.path)
    if is-blank(body) { list[#label #it.drawing] } else { list[#label#h(0.4em)#body #it.drawing] }
  }).join()
}

#let annex-title(title) = {
  [#text(
    font: heading-1-font, 
    size: heading-1-font-size,
    fill: heading-1-font-color, 
    style: heading-1-font-style, 
    weight: heading-1-font-weight, 
    stroke: if heading-1-font-weight == "bold" { (paint: heading-1-font-color, thickness: bold-thickness) } else { none }
  )[#title]]
}