"""Chunk an exported content.json into a folder tree of .md / .txt / .json files.

Never modifies the input. Usage:
    python scripts/chunk_content.py [input] [output_dir] [--template template.json]

Defaults: input=scripts/exported-data/content.json, output_dir=content/chunks,
          template=scripts/exported-data/template.json (node titles; --template "" for none).

Layout (node path "sad.tab-sad.occasional-consignee" -> folder "sad/tab-sad/occasional-consignee"):

content/chunks/
  _document.json                      slug, title, locales
  kh/
    sad/
      _meta.json                      code, title, type, parent, order, children, path, files
      introduction.md / .txt
      tab-sad/
        _meta.json
        occasional-consignee/
          _meta.json
          filling-condition.md        text block -> markdown
          filling-condition.txt       same text, markdown stripped
          filling-condition.typ       same text as Typst (pandoc 3.1.2+; skipped without it or with --no-typ)
          examples/                   keyed block ("example-1", ...) -> sub-folders
            example-1/
              content.md / .txt / .typ  example text (if any)
              data.json               {"component": ..., "data": {...}} (if any)
    annexes/.../code-table.json       structured table + .md / .txt renderings

The output folder is wiped and rebuilt on every run, but only if it was created
by this script (it holds a ".generated" marker), so other folders are never deleted.

Typst usage:
    #let base = "/content/chunks/kh/sad/tab-sad/occasional-consignee/"
    #let meta = json(base + "_meta.json")
    #read(base + "filling-condition.md")
"""

import argparse
import json
import os
import re
import shutil
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from flatten_content import flatten, load_titles, table_to_markdown  # noqa: E402

META_KEYS = ("code", "title", "type", "parent", "order", "children")
MARKER = ".generated"


# ---------- markdown -> plain text ----------
_SEP_ROW = re.compile(r"^\s*\|?\s*:?-{3,}:?\s*(\|\s*:?-{3,}:?\s*)*\|?\s*$")


def md_to_txt(md):
    out = []
    for line in md.splitlines():
        if _SEP_ROW.match(line):
            continue  # table separator row
        s = line.strip()
        if s.startswith("|") and s.endswith("|"):
            cells = [c.strip() for c in re.split(r"(?<!\\)\|", s[1:-1])]
            line = "\t".join(cells)
        line = re.sub(r"^\s{0,3}#{1,6}\s+", "", line)                 # headings
        line = re.sub(r"!\[([^\]]*)\]\([^)]*\)", r"\1", line)         # images
        line = re.sub(r"\[([^\]]+)\]\([^)]*\)", r"\1", line)          # links
        line = re.sub(r"(\*\*|__)(.+?)\1", r"\2", line)               # bold
        line = re.sub(r"(?<![\w*])\*(?!\s)(.+?)(?<!\s)\*(?!\w)", r"\1", line)  # *italic*
        line = re.sub(r"(?<!\w)_(?!\s)(.+?)(?<!\s)_(?!\w)", r"\1", line)       # _italic_
        line = re.sub(r"`([^`]*)`", r"\1", line)                      # inline code
        line = re.sub(r"</?tracking\b[^>]*>", "", line)               # <tracking> layout tag (lib/text.typ)
        line = re.sub(r"^\s*>\s?", "", line)                          # blockquote
        line = re.sub(r"\\([\\`*_{}\[\]()#+\-.!|<>~])", r"\1", line)  # escapes
        out.append(line.rstrip())
    return "\n".join(out).strip() + "\n" if md.strip() else ""


# ---------- writers ----------
def write_text(path, text):
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)


def write_json(path, obj):
    write_text(path, json.dumps(obj, ensure_ascii=False, indent=2) + "\n")


TYP_JOBS = None  # list of (path, markdown) while .typ output is on; converted in one batch at the end


def write_md_txt(folder, name, md):
    md = _escape_other_tags(md.strip(), keep=_MD_TAGS)
    write_text(os.path.join(folder, name + ".md"), md + "\n" if md else "")
    write_text(os.path.join(folder, name + ".txt"), md_to_txt(md))
    if TYP_JOBS is None:
        return [name + ".md", name + ".txt"]
    TYP_JOBS.append((os.path.join(folder, name + ".typ"), md))
    return [name + ".md", name + ".txt", name + ".typ"]


# ---------- markdown -> typst (pandoc) ----------
def find_pandoc(explicit=None):
    """A pandoc that can write Typst (3.1.2+), or None. An older one (e.g. Anaconda's) may come
    first on PATH, so the usual install folders are tried before PATH."""
    candidates = [explicit, os.environ.get("PANDOC"),
                  os.path.expandvars(r"%LOCALAPPDATA%\Pandoc\pandoc.exe"),
                  os.path.expandvars(r"%ProgramFiles%\Pandoc\pandoc.exe"),
                  shutil.which("pandoc")]
    for exe in candidates:
        if not exe or not os.path.exists(exe):
            continue
        try:
            formats = subprocess.run([exe, "--list-output-formats"], capture_output=True, text=True,
                                     timeout=60).stdout.split()
        except (OSError, subprocess.SubprocessError):
            continue
        if "typst" in formats:
            return exe
        if explicit and exe == explicit:
            sys.exit(f"{exe} cannot write Typst (needs pandoc 3.1.2+).")
    return None


_TRACK_OPEN = re.compile(r'<tracking\s+value="(-?\d*\.?\d+)em"\s*>')
_TRACK_CLOSE = re.compile(r"</tracking\s*>")
_SPLIT = "// @@chunk-split@@"


_BR = re.compile(r"<br\s*/?>", re.I)
# a raw snippet touching a code span would merge backtick runs (`code``]`{=typst}); an inline
# HTML comment keeps them apart and pandoc drops it from Typst output
_RAW_TYPST = r"`[^`\n]*`\{=typst\}"
_RAW_AFTER_TICK = re.compile(r"(?<=`)(" + _RAW_TYPST + ")")
_RAW_BEFORE_TICK = re.compile("(" + _RAW_TYPST + r")(?=`)")
# any other "<Tag>" outside code is a placeholder such as INV_<InvoiceNo>.pdf, not HTML: pandoc
# would drop it as raw HTML, so escape the "<"
_CODE = re.compile(r"(```.*?```|`+[^`\n]*`+)", re.S)
_OTHER_TAG = re.compile(r"(?<!\\)<(?=/?([A-Za-z][\w-]*)(\s[^<>]*)?/?>)")
_MD_TAGS = {"br", "tracking"}   # the HTML the content really uses (lib/text.typ renders these)


def _escape_other_tags(md, keep=()):
    esc = lambda m: m.group(0) if m.group(1).lower() in keep else "\\<"
    parts = _CODE.split(md)
    for i in range(0, len(parts), 2):          # even parts are outside code
        parts[i] = _OTHER_TAG.sub(esc, parts[i])
    return "".join(parts)


def _md_for_pandoc(md):
    # pandoc drops raw HTML in Typst output, so turn the HTML we use into inline raw Typst:
    # <tracking value="Xem">…</tracking> -> #text(tracking: Xem)[…];  <br> (e.g. in table cells) -> #linebreak()
    md = _TRACK_OPEN.sub(lambda m: "`#text(tracking: " + m.group(1) + "em)[`{=typst}", md)
    md = _TRACK_CLOSE.sub("`]`{=typst}", md)
    md = _BR.sub("`#linebreak()`{=typst}", md)
    md = _escape_other_tags(md)
    md = _RAW_AFTER_TICK.sub(r"<!-- -->\1", md)
    return _RAW_BEFORE_TICK.sub(r"\1<!-- -->", md)


def _pandoc(exe, md):
    r = subprocess.run(
        # -gfm_auto_identifiers: no <label>s on headings (Khmer labels, duplicates across sections);
        # -subscript-superscript: ~x~ / ^x^ are plain text in cmarker too
        [exe, "-f", "commonmark_x-gfm_auto_identifiers-subscript-superscript", "-t", "typst", "--wrap=preserve"],
        input=md, capture_output=True, text=True, encoding="utf-8")
    if r.returncode != 0:
        raise RuntimeError(r.stderr.strip())
    return r.stdout


_BLOCK_START_MARKER = re.compile(r"\[(-|\+|[0-9]+\.)(?= )")


def _finish_typ(typ):
    typ = typ.strip()
    # Text such as "- …" or "1. …" right after a "[" (e.g. a table cell "| - a <br>- b |") is a list
    # marker in Typst, but plain text in the markdown. Pandoc writes real lists on their own lines,
    # never straight after "[", so escaping these is always right.
    typ = _BLOCK_START_MARKER.sub(lambda m: "[" + (m.group(1)[:-1] + "\\." if m.group(1).endswith(".")
                                                   else "\\" + m.group(1)), typ)
    if "#horizontalrule" in typ:  # defined in pandoc's standalone template, not in Typst
        typ = "#let horizontalrule = line(length: 100%)\n" + typ
    return typ + "\n" if typ else ""


def write_typ_files(exe, jobs):
    """Convert all queued markdown in one pandoc run (one run per file would take minutes);
    falls back to one run per file if the batch cannot be split back apart."""
    todo = [(p, md) for p, md in jobs if md]
    for p, md in jobs:
        if not md:
            write_text(p, "")
    sep = "\n\n```{=typst}\n" + _SPLIT + "\n```\n\n"
    parts = re.split(r"^" + re.escape(_SPLIT) + r"[ \t]*$",
                     _pandoc(exe, sep.join(_md_for_pandoc(md) for _, md in todo)), flags=re.M)
    if len(parts) != len(todo):
        parts = [_pandoc(exe, _md_for_pandoc(md)) for _, md in todo]
    for (p, _), typ in zip(todo, parts):
        write_text(p, _finish_typ(typ))


def write_tables(folder, name, tables):
    write_json(os.path.join(folder, name + ".json"), tables)
    md = "\n\n".join(table_to_markdown(t) for t in tables)
    return [name + ".json"] + write_md_txt(folder, name, md)


def write_keyed(folder, name, entries, where):
    """A dict keyed by code (e.g. examples) -> sub-folder per key."""
    base = os.path.join(folder, name)
    os.makedirs(base, exist_ok=True)
    index = {}
    for key, entry in entries.items():
        sub = os.path.join(base, key)
        os.makedirs(sub, exist_ok=True)
        files = []
        if "text" in entry:
            files += write_md_txt(sub, "content", entry["text"])
        if "tables" in entry:
            files += write_tables(sub, "tables", entry["tables"])
        if "component" in entry or "data" in entry:
            write_json(os.path.join(sub, "data.json"),
                       {"component": entry.get("component"), "data": entry.get("data", {})})
            files.append("data.json")
        unknown = set(entry) - {"text", "tables", "component", "data"}
        if unknown:
            raise ValueError(f"{where}/{name}/{key}: unexpected keys {sorted(unknown)}")
        index[key] = [f"{name}/{key}/{f}" for f in files]
    return index


def write_node(root, locale, path, node):
    folder = os.path.join(root, locale, *path.split("."))
    os.makedirs(folder, exist_ok=True)
    child_names = {c.rsplit(".", 1)[-1] for c in node["children"]}
    files = {}
    for key, value in node.items():
        if key in META_KEYS:
            continue
        if key in child_names or key.startswith("_"):
            raise ValueError(f"{locale}:{path}: block {key!r} clashes with a child folder or reserved name")
        if isinstance(value, str):
            files[key] = write_md_txt(folder, key, value)
        elif isinstance(value, list):  # code-table
            files[key] = write_tables(folder, key, value)
        elif isinstance(value, dict):  # examples etc.
            files[key] = write_keyed(folder, key, value, f"{locale}:{path}")
        else:
            raise ValueError(f"{locale}:{path}: unsupported value for {key!r}: {type(value).__name__}")

    meta = {k: node[k] for k in META_KEYS}
    meta["path"] = path.replace(".", "/")
    meta["parent"] = node["parent"].replace(".", "/") if node["parent"] else None
    meta["children"] = [c.replace(".", "/") for c in node["children"]]
    meta["files"] = files
    write_json(os.path.join(folder, "_meta.json"), meta)


def prepare_output(out_dir):
    if os.path.exists(out_dir):
        if not os.path.isdir(out_dir):
            sys.exit(f"{out_dir} exists and is not a folder.")
        if os.listdir(out_dir) and not os.path.exists(os.path.join(out_dir, MARKER)):
            sys.exit(f"Refusing to delete {out_dir}: it was not created by this script "
                     f"(no {MARKER} marker). Choose another output folder.")
        shutil.rmtree(out_dir)
    os.makedirs(out_dir)
    write_text(os.path.join(out_dir, MARKER), "Generated by scripts/chunk_content.py, which wipes and rebuilds this folder on every run.\n"
               "Delete this file to protect the folder (e.g. once you edit it by hand).\n")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("input", nargs="?", default="scripts/exported-data/content.json")
    ap.add_argument("output_dir", nargs="?", default="content/chunks")
    ap.add_argument("--template", default="scripts/exported-data/template.json",
                    help='node titles; must exist, or pass --template "" to build without titles')
    ap.add_argument("--no-typ", action="store_true", help="write only .md and .txt (skip the .typ conversion)")
    ap.add_argument("--pandoc", help="pandoc to use for .typ (3.1.2+); default: found automatically")
    args = ap.parse_args()

    global TYP_JOBS
    pandoc = None
    if not args.no_typ:
        pandoc = find_pandoc(args.pandoc)
        if pandoc:
            TYP_JOBS = []
        else:
            print("warning: no pandoc 3.1.2+ found, so no .typ files are written "
                  "(install it, or pass --pandoc <path>; --no-typ hides this warning)", file=sys.stderr)

    inp, out = os.path.abspath(args.input), os.path.abspath(args.output_dir)
    if inp == out or inp.startswith(out + os.sep):
        sys.exit("Output folder must not contain the input file.")

    with open(args.input, encoding="utf-8") as f:
        src = json.load(f)
    flat = flatten(src, load_titles(args.template))  # validate everything before deleting anything

    prepare_output(out)
    write_json(os.path.join(out, "_document.json"),
               {k: flat[k] for k in ("slug", "title", "locales")})
    for locale in flat["locales"]:
        for path, node in flat[locale].items():
            write_node(out, locale, path, node)
    if TYP_JOBS is not None:
        write_typ_files(pandoc, TYP_JOBS)

    n_files = sum(len(fs) for _, _, fs in os.walk(out))
    counts = ", ".join(f"{loc}: {len(flat[loc])} nodes" for loc in flat["locales"])
    print(f"Wrote {args.output_dir} ({counts}, {n_files} files)")


if __name__ == "__main__":
    main()
