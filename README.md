# Aperto Bible

**An openly licensed Bible translation for everyone.**

Aperto (Latin: "open") is a modern Bible translation project whose text is released under [CC BY-ND 4.0](LICENSE) — free to read, share, quote, and use, including commercially; attribution required; no modified versions. Our goal: make Scripture accessible, understandable, and alive — in every language, with cultural context built in.

## What Makes Aperto Different

- **Literary equivalence** — Aperto translates for literary impact, not word-by-word accuracy. The goal: a modern reader should feel what the original audience felt — the rhythm, the tension, the surprise.
- **Woven-in amplifications** — Ancient readers understood things modern readers miss: social codes, power dynamics, religious rituals, everyday assumptions. Aperto weaves brief contextual clues directly into the text (marked in *italics*), so you don't need a commentary to follow what's happening — you get it as you read.
- **Footnotes that explain, not just reference** — Every translation decision is documented inline. Cultural context, textual variants, apologetic notes, and reader helps are woven into the text via USFM footnotes.
- **Chapter-by-chapter structure** — Each chapter is its own file. Small diffs, easy reviews, accessible contributions.
- **Three languages, read side by side** — German, English, and Polish, with the same passages in each.
- **AI-assisted, human-governed** — AI tools draft the text and automated checks run on it. Human review of all three languages is still under way, so treat every chapter as a draft. Pull requests welcome.

## Current Coverage

This is an early selection, not a complete book yet. Six chapters exist, each in German, English, and Polish (18 USFM files):

| Book | Folder | Chapters | Languages |
|------|--------|----------|-----------|
| Luke (Lukas) | 42-LUK | 1, 15 | de, en, pl |
| Acts (Apostelgeschichte) | 44-ACT | 17 | de, en, pl |
| Psalms | 19-PSA | 23, 137, 139 | de, en, pl |

More chapters and languages are planned. They are not in this repository yet.

## Review Status

- AI tools produce the first draft.
- Automated checks run on the files (`scripts/validate.sh`, `scripts/check-docs.sh`).
- Human review of all three languages is still under way and not finished. Do not treat any chapter here as fully reviewed.

## Repository Structure

```
aperto-bible/
├── texts/
│   ├── de/                  ← German
│   │   ├── 19-PSA/          ← Psalms 23, 137, 139
│   │   ├── 42-LUK/          ← Luke 1, 15
│   │   └── 44-ACT/          ← Acts 17
│   ├── en/                  ← English (same layout)
│   └── pl/                  ← Polish (same layout)
├── scripts/
│   ├── merge-to-book.sh     ← Merge chapters into single-book USFM
│   ├── usfm2md.py           ← Generate Markdown from USFM
│   ├── validate.sh          ← USFM syntax validation
│   └── check-docs.sh        ← Check that these docs match the files
├── .github/workflows/       ← CI validation on PRs
└── metadata/                ← Book metadata and translation info
```

Each chapter has a `.usfm` file and a generated `.md` file next to it. The folders `context/`, `findings/`, and `versions/` hold supporting data per language.

## File Naming Convention

```
{BookCode}{Chapter}_{language-code}.usfm
```

Examples:
- `42LUK01_ab-de.usfm` — Luke chapter 1, German
- `42LUK15_ab-en.usfm` — Luke chapter 15, English
- `19PSA023_ab-de.usfm` — Psalm 23, German

## USFM Format

All texts are in [USFM 3.0](https://ubsicap.github.io/usfm/) (Unified Standard Format Markers) — the industry standard for Bible translation software.

Our footnotes use these categories:

| Marker | Category | Purpose |
|--------|----------|---------|
| `\fk TEXT` | Textual decision | Why we chose this wording |
| `\fk KULTUR` | Cultural context | Historical and social background |
| `\fk APOLOGETICS` | Apologetics | Evidence and reasoning for skeptical readers |
| `\fk UNGLAUBLICH` | "Hard to believe" | Accessible explanations for difficult passages |
| `\fk KONTEXT` | Cross-reference context | Connections to other Scripture |

## Contributing

We welcome contributions! See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

**Ways to contribute:**
- 🐛 **Fix a translation** — Spot an error? Open a PR.
- 📝 **Improve a footnote** — Add cultural context, clarify a decision.
- 🔍 **Review a chapter** — Native readers of German, English, or Polish are especially welcome.
- 🌍 **Other languages and more chapters** — Third-party translations are not permitted under the license, so please contact us first through [Issues](https://github.com/oratioandco/aperto-bible/issues) or [translate.aperto.bible](https://translate.aperto.bible).

## Quick Start

```bash
# Clone the repo
git clone https://github.com/oratioandco/aperto-bible.git
cd aperto-bible

# Read Luke 1 in German
cat texts/de/42-LUK/42LUK01_ab-de.usfm

# Merge all German Luke chapters into a single file
bash scripts/merge-to-book.sh de 42-LUK
```

## License

[Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0)](LICENSE) — the translation text. Commentary, audio, apparatus, and app: all rights reserved.

You are free to:
- **Share** — copy and redistribute the text in any medium or format, including commercially

Under the following terms:
- **Attribution** — Credit "Aperto Bible" and link to this repository
- **NoDerivatives** — You may not distribute modified versions of the text

Two explicit supplementary permissions: verbatim, unmodified audio recordings of the text are permitted; third-party translations into other languages are not — collaborate with us instead ([translate.aperto.bible](https://translate.aperto.bible))

See [LEGAL.md](LEGAL.md) for plain-language explanations in English, German, and Polish.

## Links

- 🌐 [aperto.bible](https://aperto.bible) — Project website
- 🐛 [Issues](https://github.com/oratioandco/aperto-bible/issues) — Questions, bug reports, suggestions, and license requests

---

*Aperto — because the Word should be open.*
