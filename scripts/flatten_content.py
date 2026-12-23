"""Flatten an exported content.json (loomdoc-content/1) into a Typst-friendly JSON.

Never modifies the input. Usage:
    python scripts/flatten_content.py [input] [output] [--template template.json]

Defaults: input=scripts/exported-data/content.json, output=scripts/exported-data/content.flat.json,
          template=scripts/exported-data/template.json (node titles; --template "" for none).

Output shape:
{
  "slug": ..., "title": ..., "locales": ["en", "kh"],
  "en": {
    "sad.tab-sad.declaration": {
      "code": "declaration", "title": "...", "type": "section",
      "parent": "sad.tab-sad", "order": 1,
      "children": ["..."],                      # child paths, in order
      "filling-condition": "markdown text",     # content block -> string
      "code-table": [{"header": [...], "rows": [[...]]}],
      "examples": {                             # array keyed by "code"
        "example-1": {"text": "markdown", "component": "component-...", "data": {...}}
      }
    }
  }
}

Typst usage:
    #let c = json("/content/content.flat.json")
    #let node = c.kh.at("sad.tab-sad.declaration")
    #node.at("filling-condition")   // render with @preview/cmarker for markdown
"""

import argparse
import json
import os
import re
import sys
from html.parser import HTMLParser

RESERVED = {"code", "title", "type", "parent", "order", "children"}


# ---------- HTML -> markdown-ish text (only used when no markdown exists) ----------
class _HtmlToText(HTMLParser):
    BLOCK = {"p", "div", "h1", "h2", "h3", "h4", "h5", "h6", "tr", "table", "ul", "ol"}

    def __init__(self):
        super().__init__()
        self.out = []
        self.list_stack = []

    def handle_starttag(self, tag, attrs):
        if tag in ("strong", "b"):
            self.out.append("**")
        elif tag in ("em", "i"):
            self.out.append("_")
        elif tag == "code":
            self.out.append("`")
        elif tag == "br":
            self.out.append("\n")
        elif tag in ("ul", "ol"):
            self.list_stack.append([tag, 0])
            self.out.append("\n")
        elif tag == "li":
            indent = "  " * max(len(self.list_stack) - 1, 0)
            if self.list_stack and self.list_stack[-1][0] == "ol":
                self.list_stack[-1][1] += 1
                self.out.append(f"\n{indent}{self.list_stack[-1][1]}. ")
            else:
                self.out.append(f"\n{indent}- ")
        elif tag in ("h1", "h2", "h3", "h4", "h5", "h6"):
            self.out.append("\n\n" + "#" * int(tag[1]) + " ")
        elif tag in self.BLOCK:
            self.out.append("\n\n")

    def handle_endtag(self, tag):
        if tag in ("strong", "b"):
            self.out.append("**")
        elif tag in ("em", "i"):
            self.out.append("_")
        elif tag == "code":
            self.out.append("`")
        elif tag in ("ul", "ol"):
            if self.list_stack:
                self.list_stack.pop()
            self.out.append("\n")
        elif tag in self.BLOCK:
            self.out.append("\n\n")

    def handle_data(self, data):
        self.out.append(data)

    def text(self):
        raw = "".join(self.out)
        lines = [ln.rstrip() for ln in raw.splitlines()]
        # collapse 3+ blank lines into one blank line
        cleaned, blank = [], 0
        for ln in lines:
            blank = blank + 1 if not ln.strip() else 0
            if blank <= 1:
                cleaned.append(ln)
        return "\n".join(cleaned).strip()


def html_to_text(html):
    p = _HtmlToText()
    p.feed(html or "")
    p.close()
    return p.text()


# ---------- HTML tables -> {"header": [...], "rows": [[...]]} ----------
class _TableParser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.tables = []
        self.row = None
        self.cell = None
        self.row_all_header = True

    def handle_starttag(self, tag, attrs):
        if tag == "table":
            self.tables.append({"header": [], "rows": []})
        elif tag == "tr":
            self.row = []
            self.row_all_header = True
        elif tag in ("td", "th"):
            self.cell = []
            if tag == "td":
                self.row_all_header = False
        elif self.cell is not None:
            self.cell.append(self.get_starttag_text() or "")

    def handle_endtag(self, tag):
        if tag in ("td", "th") and self.cell is not None:
            self.row.append(html_to_text("".join(self.cell)))
            self.cell = None
        elif tag == "tr" and self.row is not None:
            t = self.tables[-1]
            if self.row_all_header and not t["header"] and not t["rows"]:
                t["header"] = self.row
            else:
                t["rows"].append(self.row)
            self.row = None
        elif self.cell is not None:
            self.cell.append(f"</{tag}>")

    def handle_data(self, data):
        if self.cell is not None:
            self.cell.append(data.replace("<", "&lt;").replace(">", "&gt;"))


def html_tables(html):
    p = _TableParser()
    p.feed(html or "")
    p.close()
    return p.tables


_TABLE_RE = re.compile(r"<table\b.*?</table>", re.S | re.I)


def table_to_markdown(t):
    def row(cells):
        return "| " + " | ".join(c.replace("|", "\\|").replace("\n", " ") for c in cells) + " |"

    width = max([len(t["header"])] + [len(r) for r in t["rows"]] or [0])
    header = t["header"] or [""] * width
    lines = [row(header), "| " + " | ".join(["---"] * len(header)) + " |"]
    lines += [row(r) for r in t["rows"]]
    return "\n".join(lines)


def html_to_markdown(html):
    """Paragraphs/lists -> markdown text, tables -> pipe tables, order preserved."""
    parts, pos = [], 0
    for m in _TABLE_RE.finditer(html or ""):
        parts.append(html_to_text(html[pos:m.start()]))
        parts += [table_to_markdown(t) for t in html_tables(m.group(0))]
        pos = m.end()
    parts.append(html_to_text((html or "")[pos:]))
    return "\n\n".join(p for p in parts if p)


# ---------- block conversion ----------
def content_value(code, data):
    """Markdown string; html is the fallback when markdown is missing or empty.
    A pure 'code-table' block becomes a list of {"header", "rows"} instead."""
    data = data or {}
    md = (data.get("markdown") or "").strip()
    if md:
        return fix_literal_newlines(md)
    html = data.get("html", "")
    if code == "code-table" and not _TABLE_RE.sub("", html).strip(" \n"):
        return html_tables(html)
    return fix_literal_newlines(html_to_markdown(html))


# $math$ (where "\n" starts LaTeX like \ne) and `code` spans, handled apart from plain text.
_PROTECTED_RE = re.compile(r"(\$[^$\n]+\$|`[^`\n]*`)")
_LIST_PREFIX_RE = re.compile(r"^\s*(?:[-*+]|\d+[.)])\s+|^\s*")


def fix_literal_newlines(md):
    """A written-out backslash-n in the text -> a markdown hard line break.
    In a table row it becomes a space (a real newline would split the table);
    a break inside a list item is indented so the next line stays in the item."""
    lines = []
    for line in md.split("\n"):
        if "\\n" not in line:
            lines.append(line)
            continue
        in_table = line.lstrip().startswith("|")
        indent = " " * len(_LIST_PREFIX_RE.match(line).group(0))
        sep = " " if in_table else "\\\n" + indent
        parts = _PROTECTED_RE.split(line)
        for i, part in enumerate(parts):
            if i % 2 == 0:  # outside math/code
                parts[i] = re.sub(r"(?<!\\)\\n", lambda _: sep, part)
            elif part.startswith("`"):  # code can't hold a break: close the span, break, reopen
                parts[i] = part.replace("\\n", "`" + sep + "`")
            # $math$ is left alone (\ne, \neq, ...)
        lines.append("".join(parts))
    return "\n".join(lines)


_BR_RE = re.compile(r"<br\s*/?>", re.I)


def clean_data(value):
    """Component data came from HTML: turn <br> into newlines (Typst renders them as line breaks)."""
    if isinstance(value, str):
        return _BR_RE.sub("\n", value)
    if isinstance(value, list):
        return [clean_data(v) for v in value]
    if isinstance(value, dict):
        return {k: clean_data(v) for k, v in value.items()}
    return value


def convert_children(items, components, where):
    """Array of {code, kind, data} -> dict keyed by code (same code merged)."""
    out = {}
    for item in sorted(items or [], key=lambda x: x.get("order", 0)):
        entry = out.setdefault(item["code"], {})
        kind, data = item.get("kind"), item.get("data") or {}
        if kind == "content":
            text = content_value(item["code"], data)
            if isinstance(text, list):
                entry.setdefault("tables", []).extend(text)
            elif text:
                entry["text"] = f"{entry['text']}\n\n{text}" if entry.get("text") else text
        elif kind == "embedded":
            if "component" in entry:
                raise ValueError(f"{where}/{item['code']}: two embedded components share one code")
            cid = data.get("component_version_id")
            entry["component"] = components.get(cid, cid)
            entry["data"] = clean_data(data.get("placeholder_data") or {})
        else:
            raise ValueError(f"{where}/{item['code']}: unknown child kind {kind!r}")
    return out


def load_titles(template_path):
    if not template_path:  # --template "" opts out: titles stay empty
        return {}
    if not os.path.exists(template_path):
        sys.exit(f"error: template not found: {template_path} (node titles come from it; "
                 f"pass --template <path>, or --template \"\" to build without titles)")
    with open(template_path, encoding="utf-8") as f:
        tpl = json.load(f)
    return {n["path"]: n for n in tpl.get("nodes", [])}


def flatten(src, template_nodes):
    components = {c["component_version_id"]: c["component_name"] for c in src.get("components", [])}
    doc = src.get("document", {})
    locales = doc.get("locales") or sorted({n["locale"] for n in src["nodes"]})
    result = {"slug": doc.get("slug"), "title": doc.get("title"), "locales": locales}

    for locale in locales:
        nodes = [n for n in src["nodes"] if n["locale"] == locale]
        by_path = {}
        for n in nodes:
            path = n["template_path"]
            if path in by_path:
                raise ValueError(f"duplicate node {locale}:{path}")
            tpl = template_nodes.get(path, {})
            titles = tpl.get("title_i18n") or {}
            entry = {
                "code": path.rsplit(".", 1)[-1],
                "title": titles.get(locale) or titles.get("en") or "",
                "type": tpl.get("type", ""),
                "parent": n["parent_path"],
                "order": n["order"],
                "children": [],
            }
            for b in sorted(n["blocks"], key=lambda x: x.get("order", 0)):
                code = b["code"]
                if code in RESERVED or code in entry:
                    raise ValueError(f"{locale}:{path}: block code {code!r} collides with a key")
                if b["kind"] == "content":
                    entry[code] = content_value(code, b.get("data"))
                elif b["kind"] == "children":
                    entry[code] = convert_children(b.get("children"), components, f"{locale}:{path}")
                else:
                    raise ValueError(f"{locale}:{path}: unknown block kind {b['kind']!r}")
            by_path[path] = entry

        for path, e in by_path.items():
            if e["parent"] in by_path:
                by_path[e["parent"]]["children"].append(path)
        for e in by_path.values():
            e["children"].sort(key=lambda p: (by_path[p]["order"], p))

        # emit in document (depth-first) order
        ordered = {}
        roots = sorted((p for p, e in by_path.items() if e["parent"] not in by_path),
                       key=lambda p: (by_path[p]["order"], p))

        def walk(p):
            ordered[p] = by_path[p]
            for c in by_path[p]["children"]:
                walk(c)

        for r in roots:
            walk(r)
        result[locale] = ordered
    return result


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("input", nargs="?", default="scripts/exported-data/content.json")
    ap.add_argument("output", nargs="?", default="scripts/exported-data/content.flat.json")
    ap.add_argument("--template", default="scripts/exported-data/template.json",
                    help='node titles; must exist, or pass --template "" to build without titles')
    args = ap.parse_args()

    if os.path.abspath(args.input) == os.path.abspath(args.output):
        sys.exit("Refusing to overwrite the input file; choose a different output path.")

    with open(args.input, encoding="utf-8") as f:
        src = json.load(f)
    out = flatten(src, load_titles(args.template))

    with open(args.output, "w", encoding="utf-8", newline="\n") as f:
        json.dump(out, f, ensure_ascii=False, indent=2)
        f.write("\n")
    counts = ", ".join(f"{loc}: {len(out[loc])} nodes" for loc in out["locales"])
    print(f"Wrote {args.output} ({counts})")


if __name__ == "__main__":
    main()
