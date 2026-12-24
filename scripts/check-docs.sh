#!/usr/bin/env bash
# check-docs.sh — Keep the public docs honest.
# Fails when
#   - a chapter in the README coverage table has no USFM file,
#   - a USFM file under texts/ is missing from that table,
#   - a local link or path in the docs does not exist.
# Usage: bash scripts/check-docs.sh [repo_root]   (default: current directory)
set -euo pipefail
ROOT="${1:-.}"
cd "$ROOT"
exec python3 -I - <<'PY'
import os, re, sys

DOCS = ["README.md", "CONTRIBUTING.md", "LEGAL.md", "STYLE-GUIDE.md",
        "metadata/translation-info.md"]
errors = []

# 1. Coverage table: | Book | Folder | Chapters | Languages |
want = set()
table_rows = 0
if os.path.exists("README.md"):
    for line in open("README.md", encoding="utf-8"):
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if len(cells) == 4 and re.fullmatch(r"\d{2}-[A-Z]{3}", cells[1]):
            table_rows += 1
            folder = cells[1]
            code = folder.replace("-", "")
            chapters = [int(x) for x in re.findall(r"\d+", cells[2])]
            langs = re.findall(r"[a-z]{2,3}", cells[3])
            for lang in langs:
                for ch in chapters:
                    cand = [f"texts/{lang}/{folder}/{code}{ch:0{w}d}_ab-{lang}.usfm"
                            for w in (2, 3)]
                    hit = next((c for c in cand if os.path.exists(c)), None)
                    if hit:
                        want.add(hit)
                    else:
                        errors.append(f"README table lists {folder} ch. {ch} ({lang}) but no file exists")
if table_rows == 0:
    errors.append("README.md has no coverage table (rows: | Book | NN-XXX | chapters | languages |)")

have = set()
for d, _, files in os.walk("texts"):
    for f in files:
        if f.endswith(".usfm"):
            have.add(os.path.join(d, f).replace(os.sep, "/"))
for f in sorted(have - want):
    errors.append(f"{f} exists but is not in the README coverage table")

# 2. Local links and paths in the docs
def exists_anywhere(name):
    for d, _, files in os.walk("."):
        if ".git" in d.split(os.sep):
            continue
        if name in files:
            return True
    return False

for doc in DOCS:
    if not os.path.exists(doc):
        errors.append(f"{doc} is missing")
        continue
    text = open(doc, encoding="utf-8").read()
    in_fence = False
    for n, line in enumerate(text.splitlines(), 1):
        if line.strip().startswith("```"):
            in_fence = not in_fence
            continue
        if in_fence:
            continue  # tree diagrams are checked separately below
        for target in re.findall(r"\]\(([^)\s]+)\)", line):
            if re.match(r"^(https?:|mailto:|#)", target):
                continue
            path = target.split("#")[0]
            full = os.path.normpath(os.path.join(os.path.dirname(doc), path))
            if path and not os.path.exists(full):
                errors.append(f"{doc}:{n}: broken link {target}")
        for tok in re.findall(r"`([^`\n]+)`", line):
            if "{" in tok or "<" in tok or " " in tok or tok.startswith("\\"):
                continue
            if re.match(r"^(texts|scripts|metadata|versions|context|findings)/", tok) \
               or re.fullmatch(r"[\w.-]+\.(usfm|sh|py)", tok):
                if "/" in tok:
                    ok = os.path.exists(tok.rstrip("/"))
                else:
                    ok = exists_anywhere(tok)
                if not ok:
                    errors.append(f"{doc}:{n}: path `{tok}` does not exist")
        for m in re.findall(r"(?:bash|python3)\s+(scripts/\S+)", line):
            if not os.path.exists(m):
                errors.append(f"{doc}:{n}: command uses missing {m}")

# 3. Folder names in README tree diagrams must exist
if os.path.exists("README.md"):
    in_fence = False
    for n, line in enumerate(open("README.md", encoding="utf-8"), 1):
        if line.strip().startswith("```"):
            in_fence = not in_fence
            continue
        if in_fence:
            for m in re.findall(r"(texts/[\w./-]+|scripts/[\w.-]+|\.github/workflows|metadata)", line):
                if not os.path.exists(m.rstrip("/")):
                    errors.append(f"README.md:{n}: tree entry {m} does not exist")

if errors:
    print("check-docs: FAIL")
    for e in errors:
        print("  - " + e)
    sys.exit(1)
print(f"check-docs: OK ({len(have)} USFM files, {table_rows} table rows)")
PY
