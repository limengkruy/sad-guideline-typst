# Content handbook

How the guideline's text gets from the content export into the PDF, and how to update, edit and extend it.

---

## 1. How it fits together

```
scripts/exported-data/content.json  ─┐
scripts/exported-data/template.json ─┴─► scripts/chunk_content.py ─► content/v2/kh/…  (.md .txt .typ .json)
                                                                           │
modules/…/box/*.typ, part/*.typ, _main_.typ ── node-md / node-examples ────┘  (lib/text.typ)
                                                                           │
                                                                     main.typ ─► PDF
```

- **The export** (`content.json`, `template.json`) is the raw data. The text is in `content.json`; the node **titles** are only in `template.json`.
- **`scripts/chunk_content.py`** turns the export into a folder per node, holding one file per section.
- **The box, part and tab files** under `modules/` don't contain the text any more. They name their node and pull each section in with helpers from `lib/text.typ`.
- **`content-root`** in `lib/text.typ` (currently `content/v2/kh`) decides which content folder and which language the document reads.

---

## 2. The content folder

A node path from the export becomes a folder: `sad.tab-sad.occasional-consignee` → `content/v2/kh/sad/tab-sad/occasional-consignee/`.

```
content/v2/
  _document.json                         slug, title, locales
  kh/  en/                               one tree per language (the document reads kh)
    sad/tab-sad/declarant/
      _meta.json                         code, title, type, parent, children, order, path, files
      description-and-introduction.md    each text section as .md …
      description-and-introduction.txt   … as plain .txt …
      description-and-introduction.typ   … and as Typst (needs pandoc 3.1.2+, see 3.5)
      filling-condition.md / .txt
      filling-method-and-data-validation.md / .txt
      cross-field-validation-rules.md / .txt
      reference-codes-and-explanations.md / .txt
      common-errors.md / .txt
      notes.md / .txt
      references.md / .txt
      examples/
        example-1/
          content.md / .txt / .typ       the example's text
          data.json                      {"component": …, "data": {…}}: values for the drawing
    annexes/…/code-table.json            tables, also as .md / .txt
```

- **`_meta.json` → `files`** lists every file the node has. The helpers use it to find the examples.
- **Which file Typst reads:** the `.typ` by default. Section 5 shows how to switch to the `.md` or `.txt`.
- **`content/v1` has no `.typ` files.** It was generated before the `.typ` output existed. `content/v2` (the same export, generated later) has them.

---

## 3. Updating from a new export

### 3.1 Get the export files

Put **both** files from the same export in `scripts/exported-data/`:

- `content.json`
- `template.json`: without it every title would be empty, so the script stops with `error: template not found`.

### 3.2 Generate into a new version folder

`content/v1` and `content/v2` (the folder the document reads now) are **protected**: they have no `.generated` marker, so the script refuses to delete them.

Generate each new export into a new folder:

```
python scripts/chunk_content.py scripts/exported-data/content.json content/v3
```

The template defaults to `scripts/exported-data/template.json`. Pass `--template <path>` for a different file.

The script:

- **Never changes the export files.**
- **Checks the whole export before writing anything.** If the export is broken, the output folder is untouched.
- **Creates the output folder with a `.generated` marker.** Re-running into that same folder wipes and rebuilds it. Delete the marker to protect the folder from being overwritten.

### 3.3 Switch the document to the new version

1. Compare the new folder with the current one (for example in VS Code's folder compare, or with `git diff --no-index content/v2 content/v3`). Copy over anything you edited by hand in the current folder that you want to keep.
2. Try the new version without changing any code:
   ```
   typst compile --root . --input content-root=content/v3/kh main.typ
   ```
   (Leave out the leading `/`; Git Bash would turn `/content/…` into a Windows path.)
3. When you're happy with it, make it the default: in `lib/text.typ`, change `default: "content/v2/kh"` (in `content-root`) to `"content/v3/kh"`.

> **Don't regenerate while the preview is open on the same folder.** The script deletes and rewrites the folder, and a preview that compiles at that moment shows `file not found`. Saving any `.typ` file afterwards clears the error.

### 3.4 What the script cleans up

| In the export | In the generated files |
|---|---|
| Empty `markdown` but filled `html` | Converted from the HTML: text, lists and tables |
| A pure HTML table section (`code-table`) | `code-table.json` (header + rows) plus `.md` / `.txt` |
| `<br>` in example data | A real line break |
| A written-out `\n` in text | A line break. Inside a table row it becomes a space. Inside inline code, the code span is split. `$…$` math is left alone (`\ne` is the "≠" sign). |

### 3.5 The `.typ` files (Pandoc)

The script also writes a `.typ` next to every `.md`, converted by Pandoc (`pandoc -f commonmark_x -t typst`):

- **Pandoc version:** it needs **3.1.2 or newer**. The one installed with winget (3.15, in `%LOCALAPPDATA%\Pandoc\`) is found automatically, even though Anaconda's old Pandoc 2.12 comes first on PATH. To use a different one, pass `--pandoc <path>` or set the `PANDOC` environment variable.
- **No suitable Pandoc:** the script prints a warning and writes only `.md` and `.txt`. `--no-typ` skips the conversion on purpose.
- **Speed:** all sections are converted in one Pandoc run (a few seconds for the whole export).
- **How close it is:** the result matches the `.md` closely (math, tables, nested lists, bold). Differences:
  - **Callouts:** `> [!IMPORTANT]` becomes a plain "Important" line instead of a literal `[!IMPORTANT]`, and the text isn't indented like a quote.
  - **`<tracking>`:** converted to `#text(tracking: …)[…]`. It must open and close inside one paragraph.
  - **No imports:** the `.typ` files use only built-in Typst, so they need no imports.

The `.typ` files are regenerated like everything else in the output folder. Hand edits only survive in a protected folder (one without `.generated`).

### 3.6 The flat JSON (optional)

`scripts/flatten_content.py` writes the whole export as one JSON file (`scripts/exported-data/content.flat.json`). The document doesn't use it. It's there if you want all the content in one file.

---

## 4. Editing content

The document reads the `.typ` files by default (section 5). This section is about the `.md`, which is read when a section, or the whole document, is switched to `md`. Edit files in the version folder the document reads (currently `content/v2`). If the same text should also change in future exports, change it in the system you export from as well.

### 4.1 What Markdown gives you

| You write | You get |
|---|---|
| `**bold**`, `*italic*`, `` `code` `` | bold, italic, code |
| `- item` / `1. item`, indented for deeper levels | the theme's bullets and numbering |
| `\| a \| b \|` pipe tables | tables |
| `> quote` | an indented quote |
| `# Heading` (any level) | a **bold line**, kept out of the table of contents and bookmarks |
| A line ending in `\` | a line break inside the paragraph |
| `$a \times b$`, `$$ … $$` | math (LaTeX, via mitex), see 4.3 |

### 4.2 Tightening or loosening text: `<tracking>`

The Markdown version of `#text(tracking: …)[…]`:

```md
<tracking value="-0.05em">ក្នុងផ្នែកនេះ ប្រអប់នីមួយៗ … **កំហុសដែលមានជាចំបង** …</tracking>

ពាក្យខ្លះ<tracking value="0.02em"> នៅកណ្តាលប្រយោគ </tracking>ធម្មតា។
```

- **Values:** negative values tighten the text, positive values loosen it. The value must be in `em`; anything else stops the build with an error.
- **Where it works:** it can wrap a paragraph or a few words inside a sentence. Markdown inside it still works.
- **Text files:** the `.txt` files never contain the tag; the chunk script removes it.
- **More tags:** they're defined in `md-html-tags` in `lib/text.typ`. Add new ones there (a tag name → `("normal", (attrs, body) => …)`).

### 4.3 Math

- **Inline:** `$T_{\text{CD}} = V \times R_{\text{CD}}$`
- **Block (centred):** `$$\text{COP} = \text{តម្លៃគិតពន្ធគយ (ប្រអប់ 46)} \times \text{អត្រាពន្ធគយ}$$`
- **Khmer inside formulas:** Khmer inside `\text{…}` uses the body font.
- **Dollar signs:** a lone `$` (for example `$1000`) stays plain text. Two `$` amounts on the same line would be read as math; write them as `\$` to be safe.
- **mitex version:** use `@preview/mitex:0.2.6` or newer. 0.2.5 doesn't load on Typst 0.15.

### 4.4 Not supported

- **GitHub callouts:** `> [!IMPORTANT]` and similar print the `[!IMPORTANT]` text as is.
- **Raw HTML:** other HTML tags aren't rendered, except tags defined in `md-html-tags`.

---

## 5. Choosing the source file: md, typ or txt

Each section can be read from its `.typ` (the default: generated by the script or written by you), its `.md`, or its `.txt`.

> **Edit the file that is actually read.** With the default `typ`, edits to a `.md` don't show in the PDF, and the other way round. Edit the `.typ`, or switch that section to `md`.

| Scope | How |
|---|---|
| Whole document | `typst compile --root . --input content-format=typ main.typ`, or change `content-format` in `lib/text.typ` |
| One section | `node-md(node, "notes", format: "typ")` |
| One box's examples | `node-examples(node, draw: …, format: "typ")` |

- **`md`:** Markdown, as described in section 4.
- **`typ`:** full Typst, included as is. The script generates it (section 3.5), or you write it yourself next to the `.md` (for example `notes.typ`, or `examples/example-1/content.typ`). A hand-written file that uses project functions has to import them with root paths:
  ```typst
  #import "/lib/text.typ": *
  #text(tracking: -0.05em)[…]
  ```
  Headings, math and tables in a `.typ` get the same look as in the `.md`.
- **`txt`:** plain text. Blank lines start new paragraphs and single newlines become line breaks. Markdown symbols print as they are.

Things to know:

- **No automatic fallback.** If a section is switched to `typ` but its `.typ` doesn't exist, the build fails with `file not found`. This is the case for every section in `content/v1`, which has no `.typ` files. Folders generated with Pandoc 3.1.2+ have a `.typ` for every section, so the whole document can switch.
- **Example labels with `typ`.** The "ឧទាហរណ៍ទីn៖" label is added by the helper, so don't start the `.typ` with your own label line.
- **Misspelled format.** It fails with `content format must be one of ("md", "typ", "txt")`.

### 5.1 Correct in one format, then sync the other: `convert_content.py`

Make your corrections in either the `.md` or the `.typ` files. When you're done, rebuild the other format from them so the folder can be archived with both in step:

```sh
# corrected the .typ files -> rewrite .md (and .txt) from them
python scripts/convert_content.py content/v2 --to md

# corrected the .md files -> rewrite .typ from them
python scripts/convert_content.py content/v2 --to typ
```

- Run with `--dry-run` first. It lists the files that would change and writes nothing.
- The target files are **overwritten**, so pick one direction for a round of corrections and stick to it. Never edit both the `.md` and the `.typ` of the same section.
- Works on the whole version folder, or on any subfolder such as `content/v2/kh/sad/tab-sad/declarant`.
- Needs Pandoc 3.1.2 or newer (see section 3.5). `--pandoc <path>` points to a specific `pandoc.exe`.

What carries over between `.md` and `.typ`: text, bold, italic, code, headings, lists, tables (including `<br>` in cells), math, links, callouts (`> [!NOTE]`, `> [!IMPORTANT]` and the others) and `<tracking>`, which becomes `#text(tracking: …)[…]` and back.

What changes or is lost in **typ → md**:
- **Formatting is normalised.** Table rules become `|:---|`, `---` becomes a long line, blank lines move, `'` may become `’` and `...` may become `…`. The rendered text is the same.
- **Math is rewritten** to something equivalent, for example `\le` becomes `\leq` and `\text{…}` becomes `\mathrm{\text{…}}`.
- **Other Typst functions** (`#text(fill: …)`, `#box`, `#grid`, your own functions…) keep only their text. If you need those, keep correcting in `.typ` and archive the `.typ`.

---

## 6. Box, part and tab files

Every box file follows the same pattern (`modules/chapters/chapter-sad-explanation/tab-sad/box/declarant.typ`):

```typst
#import "../../../../../lib/sad-box.typ": *

#let node = "sad/tab-sad/declarant"            // folder under content-root
#let meta = node-meta(node)                    // _meta.json
#let title = meta.title
#let overview = node-md(node, "description-and-introduction")
#let filling-condition = node-md(node, "filling-condition")
#let filling-method = node-md(node, "filling-method-and-data-validation")
#let cross-field = node-md(node, "cross-field-validation-rules")
#let reference-code = node-md(node, "reference-codes-and-explanations")
#let example = node-examples(node, draw: declarant-box)
#let common-error = node-md(node, "common-errors")
#let note = node-md(node, "notes")
#let reference-document = node-md(node, "references")
```

A section whose file is empty, or holds only spaces and line breaks, renders as `[]`. `generate-sad-explanation` then leaves out its heading. To test content yourself in a box file, use `is-blank` (section 6.1):

```typst
#if not is-blank(overview) [ … ]
```

**Tab `_main_.typ` files** use `title = meta.title` and `body = node-md(node, "introduction")`.

**Part files** (`tab-*/part/*.typ`) work like box files. They use their tab's node, for example `sad/tab-valuation-note/valuation-note-general-segment`.

### 6.1 The helpers (all in `lib/text.typ`)

| Helper | What it does |
|---|---|
| `node-meta(node)` | Reads the node's `_meta.json` |
| `node-md(node, name, format: auto)` | Renders one section (see section 5); `[]` when it is blank |
| `is-blank(c)` | `true` when `c` shows nothing: `none`, `""`, `[]`, or only spaces, paragraph breaks and line breaks, also inside styled content. Use it instead of `c != []`, which treats a whitespace-only section as content |
| `node-examples(node, draw:, rename:, columns:, format:)` | Renders all examples, see 6.2 |
| `md-render(src)` / `md-file(path)` | Renders a Markdown string or file |
| `txt-render(src)` | Renders plain text |
| `fit-width(body)` | Scales content down to the available width if it's wider; otherwise leaves it unchanged |
| `format-amount(x)` | `25920000.0` → `"25,920,000.00"` |

### 6.2 Examples: `node-examples`

For each `examples/example-N/`, it renders the text, then calls `draw` with the values from `data.json`, e.g. `declarant-box(code: …, name-address: …)`.

**Layout:**

- **One example:** its text and drawing, with no label.
- **Blank examples:** an example whose text is blank and that has nothing to draw is skipped and gets no number. If every example is blank, the whole example section disappears. When only the text is blank, the bullet shows just the label and the drawing.
- **Several examples:** a bullet per example, labelled **ឧទាហរណ៍ទី១៖**, **ឧទាហរណ៍ទី២៖**, … If the text's first line already is such a label (for example `### ឧទាហរណ៍ទី ១៖ subtitle`), it becomes the bullet label "ឧទាហរណ៍ទី១៖ subtitle" and is removed from the text.

**The drawing:**

- **Empty fields:** a field the example has no value for is left **blank**. The `(n)` placeholders show only in the blank forms. (While an example is drawn, the `hide-placeholders` switch in `lib/area.typ` is on, so `gray-out-text` draws nothing.)
- **Numbers:** these become text, because the drawing functions join strings. Whole numbers stay as they are (`2025`); decimals become amounts (`25,920,000.00`).
- **Width:** a drawing wider than its space (for example a fixed-width form inside nested bullets) is scaled down to fit, so its columns don't collapse.

**When `data.json` doesn't match the drawing function:**

- **`rename:`** for a key that doesn't match a parameter name. Map a key to `none` to drop it.
  ```typst
  node-examples(node, draw: trading-country-box, rename: (region-code: "box_x"))
  ```
- **`columns:`** for table rows. `data.json` stores rows as dictionaries, but some functions read rows by position. List the column order: `"#"` gives the row number, and `none` an empty cell.
  ```typst
  node-examples(node, draw: containers-box, columns: (
    container-list: ("#", "container-no", "packages", none, "iso-type", "status", none, "tare-weight", "gross-weight"),
  ))
  ```
  Without it, Typst fails with `expected string, found integer` or similar.

---

## 7. Adding a new box

1. Make sure the node exists in `content/vN/kh/…` (it comes from the export).
2. Copy an existing box file and change `node` and the `draw:` function.
3. Compile. If the example drawing fails or comes out wrong, compare the keys in `examples/example-1/data.json` with the drawing function's parameters, and add `rename:` or `columns:` (section 6.2).
4. Import the new file in its tab's `_main_.typ`, like the others.

---

## 8. Troubleshooting

| Message or symptom | Cause | Fix |
|---|---|---|
| `file not found (searched at …/content/…)` right after regenerating | The preview compiled while the folder was being rewritten | Save any `.typ` file or reopen the preview |
| `file not found … .typ` | The section was switched to `typ` but has no `.typ` | Create the file or switch it back to `md` |
| `error: template not found` | `template.json` is missing next to `content.json` | Add it from the same export |
| `Refusing to delete content/vN` | The folder has no `.generated` marker, so it's protected | Generate into a new folder (section 3.2) |
| Box headings are empty | Generated without a template | Regenerate with `template.json` |
| `expected string, found integer` in a drawing | The rows in `data.json` are dictionaries | Add `columns:` (section 6.2) |
| A form's columns squeezed or overlapping | Long values in narrow cells | This is a limit of the drawing function's cell widths. Widen them in `lib/ui.typ` / `lib/sad-box.typ` |
| `warning: no pandoc 3.1.2+ found` | Only an old Pandoc is installed | Install Pandoc 3.1.2+ (`winget install --id JohnMacFarlane.Pandoc`) or pass `--pandoc <path>` |
| `failed to load file (path contains invalid component "C:")` | `--input content-root=/content/…` typed in Git Bash | Leave out the leading `/` |
| `unknown variable: kai` in mitex | mitex 0.2.5 on Typst 0.15 | Use `@preview/mitex:0.2.6` |
| `source file must be contained in project root` | A test file outside the project | Keep test `.typ` files inside the project |

---

## 9. Known gaps

- **Tax rows:** `calculation-of-taxes-box` (`lib/sad-box.typ`) never draws its tax rows, because the loop body is empty.
- **Containers table:** the export has no data for the *Package type* and *Goods* columns. `seal-number` isn't shown.
- **Scanned document item:** `tab-asw-scanned-document/part/item.typ` has no content node and still holds its own text.
- **Two labels in one example:** some examples contain a second labelled section halfway through, e.g. declarant example 2. That's in the export itself.
