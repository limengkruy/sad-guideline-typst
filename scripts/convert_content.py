"""Convert the sections of a content folder between .md and .typ (both ways), with pandoc 3.1.2+.

Use it after correcting one format, to bring the other one in line before archiving:

    python scripts/convert_content.py content/v2 --to typ    # .md  -> .typ (corrected the .md files)
    python scripts/convert_content.py content/v2 --to md     # .typ -> .md and .txt (corrected the .typ files)

Every section file of the source format under the folder is converted and its counterpart in the
same folder is OVERWRITTEN. --to md also rewrites the .txt from the new .md.
--dry-run lists what would change without writing anything.

What carries over:
    text, bold/italic, `code`, headings, lists (also nested), tables, math, line breaks,
    and <tracking value="Xem">...</tracking>  <->  #text(tracking: Xem)[...]
Not carried over in typ -> md: other Typst functions (#text(fill: ...), #box, #grid, ...) keep only
their text, so check those sections after converting.
"""

import argparse
import os
import re
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from chunk_content import (_SPLIT, _finish_typ, _md_for_pandoc, _pandoc,  # noqa: E402
                           find_pandoc, md_to_txt, write_text)

SKIP_NAMES = {"_meta.json", "_document.json", ".generated"}


# ---------- typ -> md ----------
# Pandoc keeps only the text of #text(tracking: ...)[...]: mark it with plain-text tokens first,
# then turn the tokens into <tracking> tags in the markdown.
_TRACK_START = re.compile(r"#text\(\s*tracking:\s*(-?\d*\.?\d+)em\s*\)\[")
_OPEN_TOKEN, _CLOSE_TOKEN = "\u27e6tracking={}\u27e7", "\u27e6/tracking\u27e7"
_TOKEN_RE = re.compile("\u27e6tracking=(-?\\d*\\.?\\d+em)\u27e7")


def _mark_tracking(typ):
    out, i = [], 0
    while True:
        m = _TRACK_START.search(typ, i)
        if not m:
            out.append(typ[i:])
            return "".join(out)
        # find the ] that closes this [ (Typst content blocks nest; skip escaped \[ \])
        depth, j = 1, m.end()
        while j < len(typ) and depth:
            c = typ[j]
            if c == "\\":
                j += 2
                continue
            depth += (c == "[") - (c == "]")
            j += 1
        if depth:  # unbalanced: leave it for pandoc
            out.append(typ[i:])
            return "".join(out)
        inner = _mark_tracking(typ[m.end():j - 1])
        out += [typ[i:m.start()], _OPEN_TOKEN.format(m.group(1) + "em"), inner, _CLOSE_TOKEN]
        i = j


_RAW_HTML_RE = re.compile(r"`([^`\n]*)`\{=html\}")


def _unmark_tracking(md):
    md = _TOKEN_RE.sub(lambda m: f'<tracking value="{m.group(1)}">', md)
    md = md.replace(_CLOSE_TOKEN, "</tracking>")
    # pandoc writes raw HTML (the <br> in table cells) as `<br>`{=html}, which cmarker prints as code
    return _RAW_HTML_RE.sub(r"\1", md)


# Pandoc's Typst output wraps tables in #figure(align(center)[...]); read back, that becomes an
# HTML <figure>, which cmarker cannot render. Unwrap it, and make lists tight again (the Typst
# reader makes every list item a paragraph, which cmarker would space out).
_LUA_FILTER = r"""
function Figure(f) return f.content end
function Div(d) return d.content end
local function tight(l)
  for _, item in ipairs(l.content) do
    for i, b in ipairs(item) do
      if b.t == "Para" then item[i] = pandoc.Plain(b.content) end
    end
  end
  return l
end
BulletList = tight
OrderedList = tight
-- a pipe table cell is one plain line: line breaks -> <br>, display math -> inline math,
-- paragraphs -> plain text (pandoc writes an HTML table otherwise, which cmarker can't render)
function Table(t)
  return t:walk {
    LineBreak = function() return pandoc.RawInline("html", "<br>") end,
    Math = function(m)
      if m.mathtype == "DisplayMath" then return pandoc.Math("InlineMath", m.text) end
    end,
    Para = function(p) return pandoc.Plain(p.content) end,
  }
end
-- md -> typ writes a "> [!IMPORTANT]" callout as #block[#block[Important] ...], which the Typst
-- reader flattens to a "Important" paragraph + the body paragraph: rebuild the callout
local ALERTS = {Note = 1, Tip = 1, Important = 1, Warning = 1, Caution = 1}
function Blocks(bs)
  local out, i = pandoc.Blocks{}, 1
  while i <= #bs do
    local b, nxt = bs[i], bs[i + 1]
    if b.t == "Para" and #b.content == 1 and b.content[1].t == "Str" and ALERTS[b.content[1].text]
       and nxt and nxt.t == "Para" then
      local inl = pandoc.Inlines{pandoc.RawInline("commonmark", "[!" .. b.content[1].text:upper() .. "]"), pandoc.SoftBreak()}
      inl:extend(nxt.content)
      out:insert(pandoc.BlockQuote{pandoc.Para(inl)})
      i = i + 2
    else
      out:insert(b)
      i = i + 1
    end
  end
  return out
end
"""


def typ_to_md_batch(exe, sources):
    """sources: list of Typst strings -> list of markdown strings (one pandoc run)."""
    with tempfile.NamedTemporaryFile("w", suffix=".lua", delete=False, encoding="utf-8") as f:
        f.write(_LUA_FILTER)
        lua = f.name
    try:
        def run(text):
            r = subprocess.run([exe, "-f", "typst", "-t", "commonmark_x-smart", "--wrap=preserve",
                                "--lua-filter", lua],
                               input=text, capture_output=True, text=True, encoding="utf-8")
            if r.returncode != 0:
                raise RuntimeError(r.stderr.strip())
            return r.stdout

        marked = [_mark_tracking(s) for s in sources]
        token = "\u27e6chunk-split\u27e7"
        parts = re.split(r"^" + re.escape(token) + r"[ \t]*$", run(("\n\n" + token + "\n\n").join(marked)),
                         flags=re.M)
        if len(parts) != len(sources):  # a file did not close its constructs: convert one by one
            parts = [run(s) for s in marked]
        return [_unmark_tracking(p).strip() for p in parts]
    finally:
        os.unlink(lua)


# ---------- md -> typ ----------
def md_to_typ_batch(exe, sources):
    sep = "\n\n```{=typst}\n" + _SPLIT + "\n```\n\n"
    parts = re.split(r"^" + re.escape(_SPLIT) + r"[ \t]*$",
                     _pandoc(exe, sep.join(_md_for_pandoc(s) for s in sources)), flags=re.M)
    if len(parts) != len(sources):
        parts = [_pandoc(exe, _md_for_pandoc(s)) for s in sources]
    return [_finish_typ(p) for p in parts]


# ---------- main ----------
def section_files(folder, ext):
    for dp, _, fs in os.walk(folder):
        for f in sorted(fs):
            if f.endswith("." + ext) and f not in SKIP_NAMES:
                yield os.path.join(dp, f)


def read(path):
    with open(path, encoding="utf-8") as f:
        return f.read()


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("folder", help="content folder, e.g. content/v2 (or a part of it, e.g. content/v2/kh)")
    ap.add_argument("--to", required=True, choices=("typ", "md"), help="format to write")
    ap.add_argument("--dry-run", action="store_true", help="only list the files that would change")
    ap.add_argument("--pandoc", help="pandoc to use (3.1.2+); default: found automatically")
    args = ap.parse_args()

    if not os.path.isdir(args.folder):
        sys.exit(f"{args.folder} is not a folder.")
    exe = find_pandoc(args.pandoc)
    if not exe:
        sys.exit("No pandoc 3.1.2+ found (winget install --id JohnMacFarlane.Pandoc, or pass --pandoc <path>).")

    src_ext = "md" if args.to == "typ" else "typ"
    paths = list(section_files(args.folder, src_ext))
    if not paths:
        sys.exit(f"No .{src_ext} files under {args.folder}.")
    sources = [read(p).strip() for p in paths]

    todo = [i for i, s in enumerate(sources) if s]
    converted = [""] * len(paths)
    if todo:
        batch = md_to_typ_batch if args.to == "typ" else typ_to_md_batch
        for i, out in zip(todo, batch(exe, [sources[i] for i in todo])):
            converted[i] = out.strip()

    changed = 0
    for path, out in zip(paths, converted):
        target = path[: -len(src_ext)] + args.to
        new = out + "\n" if out else ""
        old = read(target) if os.path.exists(target) else None
        if old == new:
            continue
        changed += 1
        rel = os.path.relpath(target, args.folder)
        if args.dry_run:
            print(("update " if old is not None else "create ") + rel)
            continue
        write_text(target, new)
        if args.to == "md":
            write_text(path[: -len(src_ext)] + "txt", md_to_txt(out))

    verb = "would change" if args.dry_run else "changed"
    print(f"{len(paths)} .{src_ext} files read, {changed} .{args.to} files {verb}"
          + (" (and their .txt)" if args.to == "md" and not args.dry_run and changed else ""))


if __name__ == "__main__":
    main()
